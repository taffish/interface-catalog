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
  "taffish:entryBasis": "The tagged package owns Genrich and the packaged findNs.py helper. The forms cover alignment, auxiliary-only and saved-log peak APIs, the -L length option, FASTA-to-BED gap reporting, host controls and native queries. The wrapper accepts the -- separator.",
  "taffish:app": {
    "repository": "https://github.com/taffish/genrich",
    "name": "genrich",
    "version": "0.6.2-r1",
    "command": "taf-genrich"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a Genrich task",
      "doc": "Read the package guide, then choose the type of input and the desired result.",
      "baseCommand": [
        "taf-genrich",
        "--help"
      ],
      "inputs": [],
      "stdout": ".genrich.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the package usage on stdout.",
          "outputBinding": {
            "glob": ".genrich.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Diagnostic stream",
          "type": "File",
          "doc": "The host query uses no data inputs. Inspect stderr for wrapper errors.",
          "outputBinding": {
            "glob": ".genrich.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused for named files and queries."
        },
        "stdout": {
          "role": "data",
          "doc": "Read the package usage on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The host query uses no data inputs. Inspect stderr for wrapper errors."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Tagged launcher, fixed native source and local offline runs with named and streamed products.",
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
          "evidence": "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#package-version",
            "#preview",
            "#native-help",
            "#native-version",
            "#mask-usage",
            "#align",
            "#auxiliary",
            "#stdin-align",
            "#stdout-peaks",
            "#stdout-statistics",
            "#recall",
            "#stdin-recall",
            "#stdout-recall",
            "#mask",
            "#mask-stdin"
          ]
        },
        "aliases": [],
        "groups": [],
        "rules": [],
        "scenarios": [
          {
            "key": "read",
            "label": "Choose a Genrich task",
            "doc": "Read the package guide, then choose the type of input and the desired result.",
            "kind": "navigation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "The package and installed program can answer this query without input files."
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
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/wrapper-01/host---help/stdout"
            ],
            "examples": [
              {
                "key": "show",
                "doc": "Read the package usage on stdout. The host query uses no data inputs. Inspect stderr for wrapper errors.",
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
            "doc": "Read the package usage on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/wrapper-01/host---help/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The host query uses no data inputs. Inspect stderr for wrapper errors.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/wrapper-01/host---help/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Result names, output headers, empty peaks, compression and diagnostic streams were checked on the fixed image. File contents and actual query-name grouping are runtime conditions."
        }
      },
      "stderr": ".genrich.stderr"
    },
    {
      "id": "#package-version",
      "class": "CommandLineTool",
      "label": "Identify the Genrich package",
      "doc": "Read the exact installed TAFFISH packaging version.",
      "baseCommand": [
        "taf-genrich",
        "--version"
      ],
      "inputs": [],
      "stdout": ".genrich.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The wrapper prints 0.6.2-r1 on stdout.",
          "outputBinding": {
            "glob": ".genrich.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Diagnostic stream",
          "type": "File",
          "doc": "The host query uses no data inputs. Inspect stderr for wrapper errors.",
          "outputBinding": {
            "glob": ".genrich.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused for named files and queries."
        },
        "stdout": {
          "role": "data",
          "doc": "The wrapper prints 0.6.2-r1 on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The host query uses no data inputs. Inspect stderr for wrapper errors."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Tagged launcher, fixed native source and local offline runs with named and streamed products.",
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
          "evidence": "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf"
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
            "label": "Identify the Genrich package",
            "doc": "Read the exact installed TAFFISH packaging version.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "The package and installed program can answer this query without input files."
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
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/wrapper-01/host---version/stdout"
            ],
            "examples": [
              {
                "key": "show",
                "doc": "The wrapper prints 0.6.2-r1 on stdout. The host query uses no data inputs. Inspect stderr for wrapper errors.",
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
            "doc": "The wrapper prints 0.6.2-r1 on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/wrapper-01/host---version/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The host query uses no data inputs. Inspect stderr for wrapper errors.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/wrapper-01/host---version/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Result names, output headers, empty peaks, compression and diagnostic streams were checked on the fixed image. File contents and actual query-name grouping are runtime conditions."
        }
      },
      "stderr": ".genrich.stderr"
    },
    {
      "id": "#preview",
      "class": "CommandLineTool",
      "label": "Preview an alignment command",
      "doc": "Print the backend invocation for one named alignment without starting Genrich.",
      "baseCommand": [
        "taf-genrich",
        "--compile",
        "Genrich",
        "-t",
        "reads.sam",
        "-o",
        "peaks.narrowPeak"
      ],
      "inputs": [],
      "stdout": ".genrich.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Inspect the selected image, Genrich executable, input and peak filename.",
          "outputBinding": {
            "glob": ".genrich.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Diagnostic stream",
          "type": "File",
          "doc": "The host query uses no data inputs. Inspect stderr for wrapper errors.",
          "outputBinding": {
            "glob": ".genrich.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused for named files and queries."
        },
        "stdout": {
          "role": "data",
          "doc": "Inspect the selected image, Genrich executable, input and peak filename."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The host query uses no data inputs. Inspect stderr for wrapper errors."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Tagged launcher, fixed native source and local offline runs with named and streamed products.",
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
          "evidence": "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf"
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
            "label": "Preview an alignment command",
            "doc": "Print the backend invocation for one named alignment without starting Genrich.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "The package and installed program can answer this query without input files."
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
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/wrapper-01/result.json"
            ],
            "examples": [
              {
                "key": "show",
                "doc": "Inspect the selected image, Genrich executable, input and peak filename. The host query uses no data inputs. Inspect stderr for wrapper errors.",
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
            "doc": "Inspect the selected image, Genrich executable, input and peak filename.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/wrapper-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The host query uses no data inputs. Inspect stderr for wrapper errors.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/wrapper-01/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Result names, output headers, empty peaks, compression and diagnostic streams were checked on the fixed image. File contents and actual query-name grouping are runtime conditions."
        }
      },
      "stderr": ".genrich.stderr"
    },
    {
      "id": "#native-help",
      "class": "CommandLineTool",
      "label": "Read the native help",
      "doc": "Query the fixed Genrich executable directly.",
      "baseCommand": [
        "taf-genrich",
        "Genrich",
        "-h"
      ],
      "inputs": [],
      "stdout": ".genrich.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Native stdout is empty.",
          "outputBinding": {
            "glob": ".genrich.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Diagnostic stream",
          "type": "File",
          "doc": "Genrich writes its help text to stderr and exits 1 by design. A CWL runner reports this query as failed; read the diagnostic stream.",
          "outputBinding": {
            "glob": ".genrich.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused for named files and queries."
        },
        "stdout": {
          "role": "data",
          "doc": "Native stdout is empty."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Genrich writes its help text to stderr and exits 1 by design. A CWL runner reports this query as failed; read the diagnostic stream."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Tagged launcher, fixed native source and local offline runs with named and streamed products.",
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
          "evidence": "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf"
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
            "label": "Read the native help",
            "doc": "Query the fixed Genrich executable directly.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "The package and installed program can answer this query without input files."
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
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-help-01/help.stderr"
            ],
            "examples": [
              {
                "key": "show",
                "doc": "Native stdout is empty. Genrich writes its help text to stderr and exits 1 by design. A CWL runner reports this query as failed; read the diagnostic stream.",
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
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-help-01/help.stderr"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Genrich writes its help text to stderr and exits 1 by design. A CWL runner reports this query as failed; read the diagnostic stream.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-help-01/help.stderr"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Result names, output headers, empty peaks, compression and diagnostic streams were checked on the fixed image. File contents and actual query-name grouping are runtime conditions."
        }
      },
      "stderr": ".genrich.stderr"
    },
    {
      "id": "#native-version",
      "class": "CommandLineTool",
      "label": "Read the native version",
      "doc": "Query the fixed Genrich executable directly.",
      "baseCommand": [
        "taf-genrich",
        "Genrich",
        "-V"
      ],
      "inputs": [],
      "stdout": ".genrich.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Native stdout is empty.",
          "outputBinding": {
            "glob": ".genrich.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Diagnostic stream",
          "type": "File",
          "doc": "Genrich writes its version text to stderr and exits 1 by design. A CWL runner reports this query as failed; read the diagnostic stream.",
          "outputBinding": {
            "glob": ".genrich.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused for named files and queries."
        },
        "stdout": {
          "role": "data",
          "doc": "Native stdout is empty."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Genrich writes its version text to stderr and exits 1 by design. A CWL runner reports this query as failed; read the diagnostic stream."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Tagged launcher, fixed native source and local offline runs with named and streamed products.",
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
          "evidence": "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf"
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
            "label": "Read the native version",
            "doc": "Query the fixed Genrich executable directly.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "The package and installed program can answer this query without input files."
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
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-help-01/version.stderr"
            ],
            "examples": [
              {
                "key": "show",
                "doc": "Native stdout is empty. Genrich writes its version text to stderr and exits 1 by design. A CWL runner reports this query as failed; read the diagnostic stream.",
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
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-help-01/version.stderr"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Genrich writes its version text to stderr and exits 1 by design. A CWL runner reports this query as failed; read the diagnostic stream.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-help-01/version.stderr"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Result names, output headers, empty peaks, compression and diagnostic streams were checked on the fixed image. File contents and actual query-name grouping are runtime conditions."
        }
      },
      "stderr": ".genrich.stderr"
    },
    {
      "id": "#mask-usage",
      "class": "CommandLineTool",
      "label": "Read findNs.py usage",
      "doc": "Read the packaged helper's positional syntax and the default minimum run length.",
      "baseCommand": [
        "taf-genrich",
        "findNs.py"
      ],
      "inputs": [],
      "stdout": ".genrich.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Native stdout is empty.",
          "outputBinding": {
            "glob": ".genrich.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Diagnostic stream",
          "type": "File",
          "doc": "Without positional inputs findNs.py prints usage on stderr and exits 255. CWL reports this query as failed.",
          "outputBinding": {
            "glob": ".genrich.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused for named files and queries."
        },
        "stdout": {
          "role": "data",
          "doc": "Native stdout is empty."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Without positional inputs findNs.py prints usage on stderr and exits 255. CWL reports this query as failed."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Tagged launcher, fixed native source and local offline runs with named and streamed products.",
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
          "evidence": "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf"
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
            "label": "Read findNs.py usage",
            "doc": "Read the packaged helper's positional syntax and the default minimum run length.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "The package and installed program can answer this query without input files."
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
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/cases/mask-usage/stderr"
            ],
            "examples": [
              {
                "key": "show",
                "doc": "Native stdout is empty. Without positional inputs findNs.py prints usage on stderr and exits 255. CWL reports this query as failed.",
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
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/cases/mask-usage/stderr"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Without positional inputs findNs.py prints usage on stderr and exits 255. CWL reports this query as failed.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/cases/mask-usage/stderr"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Result names, output headers, empty peaks, compression and diagnostic streams were checked on the fixed image. File contents and actual query-name grouping are runtime conditions."
        }
      },
      "stderr": ".genrich.stderr"
    },
    {
      "id": "#align",
      "class": "CommandLineTool",
      "label": "Call peaks from named alignments",
      "doc": "Analyze one or more experiments. Pair an optional set of controls by order, choose how to treat fragments and inspect peaks or auxiliary products.",
      "baseCommand": [
        "taf-genrich",
        "Genrich"
      ],
      "inputs": [
        {
          "id": "experiments",
          "label": "Experimental alignments",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "-t",
            "itemSeparator": ","
          },
          "doc": "Purpose: Read one or more independent experimental replicates in the given order.\nValue: One named SAM, gzip SAM or BAM file per replicate. Group records by query name and include sequence names and lengths in the header.\nIf omitted: Alignment analysis needs at least one experiment.\nConditions: The native program checks the query-name sort declaration unless -S is set. Use simple staged path components (letters, digits, dot, slash, hyphen and underscore). Genrich splits the single list argument on comma and space, including inside a filename.\nExample: Select sample.sam, or sample.sam followed by replicate.sam.",
          "taffish:cli": {
            "origin": "local",
            "short": "-t"
          }
        },
        {
          "id": "controls",
          "label": "Matched controls",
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
            "prefix": "-c",
            "itemSeparator": ","
          },
          "doc": "Purpose: Estimate background using a matched control at the same replicate position.\nValue: SAM, gzip SAM or BAM files in experimental replicate order.\nIf omitted: The program uses a uniform background for each replicate lacking a control.\nConditions: Use simple staged path components (letters, digits, dot, slash, hyphen and underscore). Genrich splits the single list argument on comma and space, including inside a filename. Trailing missing controls use uniform background. An interior missing control requires the manual literal null in the native comma list. Extra controls are ignored.\nExample: Select control.sam for the first replicate.",
          "taffish:cli": {
            "origin": "local",
            "short": "-c"
          }
        },
        {
          "id": "peaks",
          "label": "Peak filename",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 3,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the selected intervals to a ten-column ENCODE narrowPeak file.\nValue: A relative output basename.\nIf omitted: Peak calling needs a destination. The stdout task supplies it as a stream.\nConditions: Choose a fresh, non-hidden relative basename in the working directory, distinct from all other outputs. Use a stdout task for a stream. With -z the program adds .gz unless the name already ends in .gz. A valid run can write an empty peak file.\nExample: Use peaks.narrowPeak.",
          "taffish:cli": {
            "origin": "local",
            "short": "-o"
          }
        },
        {
          "id": "statistics",
          "label": "Statistics log filename",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 4,
            "prefix": "-f",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write interval p-values and optionally q-values for later inspection or a new peak call.\nValue: A relative basename for the native tab-separated statistics log with its header.\nIf omitted: No statistics log is written.\nConditions: Choose a fresh, non-hidden relative basename in the working directory, distinct from all other outputs. Use a stdout task for a stream. With -z the program adds .gz unless the name already ends in .gz. Supply -q during this run if later calls need q-values.\nExample: Use stats.log.",
          "taffish:cli": {
            "origin": "local",
            "short": "-f"
          }
        },
        {
          "id": "pileups",
          "label": "Per-replicate pileups",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 5,
            "prefix": "-k",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Save a separate block of experimental and background pileups and significance for each replicate.\nValue: A relative output basename.\nIf omitted: No per-replicate pileup file is written.\nConditions: Choose a fresh, non-hidden relative basename in the working directory, distinct from all other outputs. Use a stdout task for a stream. With -z the program adds .gz unless the name already ends in .gz. Recall from a saved log uses -f output as input.\nExample: Use pile.log.",
          "taffish:cli": {
            "origin": "local",
            "short": "-k"
          }
        },
        {
          "id": "intervals",
          "label": "Analyzed intervals",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 6,
            "prefix": "-b",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Record the actual reads, fragments or cut-site intervals used in the pileup.\nValue: A relative basename for an unsorted BED4 file.\nIf omitted: No BED intervals are written.\nConditions: Choose a fresh, non-hidden relative basename in the working directory, distinct from all other outputs. Use a stdout task for a stream. With -z the program adds .gz unless the name already ends in .gz. The fourth field identifies the read, alignment count, experiment/control and zero-based sample number.\nExample: Use intervals.bed.",
          "taffish:cli": {
            "origin": "local",
            "short": "-b"
          }
        },
        {
          "id": "duplicates_file",
          "label": "PCR duplicate log",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 7,
            "prefix": "-R",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Record the reads and alignments classified as PCR duplicates.\nValue: A relative output basename.\nIf omitted: Duplicate removal can run without writing its log.\nConditions: Choose a fresh, non-hidden relative basename in the working directory, distinct from all other outputs. Use a stdout task for a stream. With -z the program adds .gz unless the name already ends in .gz. Enable -r to produce this file.\nExample: Use duplicates.txt with -r.",
          "taffish:cli": {
            "origin": "local",
            "short": "-R"
          }
        },
        {
          "id": "remove_duplicates",
          "label": "Remove PCR duplicates",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "-r"
          },
          "doc": "Purpose: Identify and discard PCR duplicates before computing pileups.\nValue: A switch.\nIf omitted: Alignments are kept regardless of duplicate classification.\nConditions: Use -R to inspect the records Genrich classified as duplicates.\nExample: Enable -r.",
          "taffish:cli": {
            "origin": "local",
            "short": "-r"
          }
        },
        {
          "id": "exclude_names",
          "label": "Excluded reference names",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "-e",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Exclude whole named reference sequences from peak calling and genome-length accounting.\nValue: Reference names in one comma-separated word.\nIf omitted: All reference sequences in the input headers are eligible.\nConditions: Use names exactly as written in the alignment header. Use -E for individual regions.\nExample: Use regionB.",
          "taffish:cli": {
            "origin": "local",
            "short": "-e"
          }
        },
        {
          "id": "exclude_regions",
          "label": "Excluded genomic intervals",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "-E",
            "itemSeparator": ","
          },
          "doc": "Purpose: Mask intervals when building the background and calling peaks.\nValue: One or more BED files in zero-based, half-open coordinates.\nIf omitted: No BED mask is applied.\nConditions: Use simple staged path components (letters, digits, dot, slash, hyphen and underscore). Genrich splits the single list argument on comma and space, including inside a filename. Masked fragments may still appear in the interval BED; a called peak cannot bridge an excluded region.\nExample: Select mask.bed and mask2.bed.",
          "taffish:cli": {
            "origin": "local",
            "short": "-E"
          }
        },
        {
          "id": "mapq",
          "label": "Minimum mapping quality",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "-m"
          },
          "doc": "Purpose: Discard alignments below the specified SAM mapping quality.\nValue: A SAM MAPQ integer from 0 through 255.\nIf omitted: The minimum is 0.\nConditions: For multimapped reads the upstream guide recommends selection by alignment score with -s.\nExample: Use 10.",
          "taffish:cli": {
            "origin": "local",
            "short": "-m"
          }
        },
        {
          "id": "as_delta",
          "label": "Secondary-alignment score tolerance",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "-s"
          },
          "doc": "Purpose: Keep secondary alignments whose AS is within this distance of the best score.\nValue: A nonnegative score difference.\nIf omitted: Only alignments at the best score are retained (tolerance 0).\nConditions: Without AS tags scores are treated as equal. Genrich analyzes at most ten retained alignments per read or fragment.\nExample: Use 2.",
          "taffish:cli": {
            "origin": "local",
            "short": "-s"
          }
        },
        {
          "id": "keep_unpaired",
          "label": "Keep unpaired alignments",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "-y"
          },
          "doc": "Purpose: Include unpaired reads at their aligned lengths.\nValue: A switch.\nIf omitted: Only properly paired fragments are used unless -w or -x also enables unpaired reads.\nConditions: For fixed or average-length extension use its own option. In ATAC mode lengths come from the cut-site window.\nExample: Enable -y.",
          "taffish:cli": {
            "origin": "local",
            "short": "-y"
          }
        },
        {
          "id": "extend_length",
          "label": "Fixed unpaired fragment length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "-w"
          },
          "doc": "Purpose: Include unpaired alignments and extend from their five-prime ends to this length.\nValue: A positive number of base pairs.\nIf omitted: No fixed unpaired extension is requested.\nConditions: Average-length extension takes precedence when -x is present. In ATAC mode the cut-site width sets the intervals.\nExample: Use 90.",
          "taffish:cli": {
            "origin": "local",
            "short": "-w"
          }
        },
        {
          "id": "extend_mean",
          "label": "Mean paired-fragment length",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "-x"
          },
          "doc": "Purpose: Extend unpaired alignments using the mean length of analyzed properly paired fragments.\nValue: A switch.\nIf omitted: No mean-length extension is requested.\nConditions: The dataset must contain usable properly paired fragments to estimate a length. ATAC uses cut-site intervals.\nExample: Enable -x on sample.sam.",
          "taffish:cli": {
            "origin": "local",
            "short": "-x"
          }
        },
        {
          "id": "atac",
          "label": "ATAC cut-site mode",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "-j"
          },
          "doc": "Purpose: Build pileups from intervals centered on the fragment ends.\nValue: A switch.\nIf omitted: Genrich analyzes fragment pileups.\nConditions: By default the five-prime site moves +5 bp on the forward strand and -5 bp on the reverse strand. -D disables this adjustment.\nExample: Enable -j.",
          "taffish:cli": {
            "origin": "local",
            "short": "-j"
          }
        },
        {
          "id": "cut_width",
          "label": "Cut-site interval width",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "-d"
          },
          "doc": "Purpose: Set the width of each analyzed ATAC interval around its cut site.\nValue: A positive number of base pairs.\nIf omitted: ATAC cut sites have a 100 bp interval.\nConditions: Select ATAC mode to use a cut-site width.\nExample: Use 31 bp with -j.",
          "taffish:cli": {
            "origin": "local",
            "short": "-d"
          }
        },
        {
          "id": "no_shift",
          "label": "Use unshifted cut sites",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "-D"
          },
          "doc": "Purpose: Disable the Tn5 cut-site adjustment.\nValue: A switch.\nIf omitted: ATAC applies the strand-specific five-base adjustment.\nConditions: Select ATAC mode for this switch.\nExample: Enable -D with -j.",
          "taffish:cli": {
            "origin": "local",
            "short": "-D"
          }
        },
        {
          "id": "pvalue",
          "label": "Maximum p-value",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "-p"
          },
          "doc": "Purpose: Select intervals by their unadjusted p-values when calling peaks.\nValue: A probability greater than zero and at most one.\nIf omitted: If neither cutoff is selected the program uses p=0.01.\nConditions: Choose one of -p and -q in this form. In the raw CLI either flag updates the same cutoff, and any -q selects q-based calling.\nExample: Use 0.01.",
          "taffish:cli": {
            "origin": "local",
            "short": "-p"
          }
        },
        {
          "id": "qvalue",
          "label": "Maximum q-value",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "-q"
          },
          "doc": "Purpose: Compute Benjamini-Hochberg adjusted values and apply the chosen FDR cutoff.\nValue: A probability greater than zero and at most one.\nIf omitted: No q-values are computed from alignments. Recall defaults to p-based calling.\nConditions: Saved-log recall needs a -log(q) column produced by the original run. Select one cutoff in this form.\nExample: Use 0.05.",
          "taffish:cli": {
            "origin": "local",
            "short": "-q"
          }
        },
        {
          "id": "area",
          "label": "Minimum peak AUC",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "-a"
          },
          "doc": "Purpose: Require a minimum integrated excess significance for each candidate peak.\nValue: A nonnegative area under the curve.\nIf omitted: The minimum AUC is 200.\nConditions: The threshold combines with the selected p/q cutoff and minimum length. An empty peak set is a valid result.\nExample: Use 5.",
          "taffish:cli": {
            "origin": "local",
            "short": "-a"
          }
        },
        {
          "id": "length",
          "label": "Minimum peak length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "-l"
          },
          "doc": "Purpose: Filter candidate peaks by span.\nValue: A nonnegative integer in base pairs.\nIf omitted: The minimum length is 0.\nConditions: Genrich reports an end-exclusive interval; its length is end minus start.\nExample: Use 10.",
          "taffish:cli": {
            "origin": "local",
            "short": "-l"
          }
        },
        {
          "id": "gap",
          "label": "Maximum gap",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "-g"
          },
          "doc": "Purpose: Join significant intervals separated by at most this many bases.\nValue: An integer distance in base pairs. Use a nonnegative distance for ordinary gap joining.\nIf omitted: The default distance is 100 bp.\nConditions: A larger gap can merge nearby significant regions. Mask boundaries remain effective.\nExample: Use 20.",
          "taffish:cli": {
            "origin": "local",
            "short": "-g"
          }
        },
        {
          "id": "genome_length",
          "label": "Effective genome length",
          "type": [
            "null",
            "long"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "-L"
          },
          "doc": "Purpose: Supply the effective number of bases for background and multiple-testing calculations.\nValue: A positive length in base pairs, or 0 for the native automatic calculation.\nIf omitted: Genrich estimates length from retained references and excluded intervals.\nConditions: Set the size for the data analyzed. Direct calls use it to scale statistics. Saved-log recall retains the p/q values in the input log. Read the length printed with -v. The unsigned native field can accept misleading negative input.\nExample: Use 5000 for the toy alignment example, or 0 to inspect automatic sizing.",
          "taffish:cli": {
            "origin": "local",
            "short": "-L"
          }
        },
        {
          "id": "gzip",
          "label": "Compress outputs",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "-z"
          },
          "doc": "Purpose: Write native file products, including a selected stdout product, as gzip data.\nValue: A switch.\nIf omitted: Output bytes are plain even when a requested name ends in .gz.\nConditions: Genrich adds .gz to each named product unless already present. Diagnostic stderr remains text.\nExample: Enable -z.",
          "taffish:cli": {
            "origin": "local",
            "short": "-z"
          }
        },
        {
          "id": "trust_order",
          "label": "Accept a different sort declaration",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "-S"
          },
          "doc": "Purpose: Skip the native sort-order header check on an already query-name-grouped alignment.\nValue: A switch.\nIf omitted: The query-name header declaration is checked.\nConditions: Verify actual grouping before selecting this. Genrich does not sort records.\nExample: Select -S for ordered.sam with a different header declaration.",
          "taffish:cli": {
            "origin": "local",
            "short": "-S"
          }
        },
        {
          "id": "verbose",
          "label": "Report counts and status",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "-v"
          },
          "doc": "Purpose: Send sample counts, filtering totals and calling diagnostics to stderr.\nValue: A switch; --verbose is an alias.\nIf omitted: Progress messages are suppressed; errors still go to stderr.\nConditions: Read stderr and the output files separately, including the peak count when applicable.\nExample: Enable -v.",
          "taffish:cli": {
            "origin": "local",
            "short": "-v",
            "long": "--verbose"
          }
        }
      ],
      "stdout": ".genrich.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the named products in the working directory. Ordinary successful file-output runs leave standard output empty.",
          "outputBinding": {
            "glob": ".genrich.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Diagnostic stream",
          "type": "File",
          "doc": "Read standard error for format errors and, with -v, per-sample alignment counts, thresholds and peak counts. A failure may leave an empty or partial product.",
          "outputBinding": {
            "glob": ".genrich.stderr"
          }
        },
        {
          "id": "native_files",
          "label": "Named Genrich products",
          "doc": "Files written under the distinct non-hidden output basenames. Gzip mode adds .gz when needed. Open each product according to its requested output option.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": "[!.]*"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused for named files and queries."
        },
        "stdout": {
          "role": "data",
          "doc": "Read the named products in the working directory. Ordinary successful file-output runs leave standard output empty."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read standard error for format errors and, with -v, per-sample alignment counts, thresholds and peak counts. A failure may leave an empty or partial product."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "Interior missing controls use the native literal null in the comma list. This File array accepts consecutive actual control files; missing trailing controls use uniform background."
        ],
        "missingOutputs": [],
        "basis": "Tagged launcher, fixed native source and local offline runs with named and streamed products."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf"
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
                "input": "experiments"
              },
              {
                "input": "controls"
              },
              {
                "input": "peaks"
              },
              {
                "input": "statistics"
              },
              {
                "input": "pileups"
              },
              {
                "input": "intervals"
              },
              {
                "input": "duplicates_file"
              },
              {
                "input": "remove_duplicates"
              },
              {
                "input": "exclude_names"
              },
              {
                "input": "exclude_regions"
              },
              {
                "input": "mapq"
              },
              {
                "input": "as_delta"
              },
              {
                "input": "keep_unpaired"
              },
              {
                "input": "extend_length"
              },
              {
                "input": "extend_mean"
              },
              {
                "input": "atac"
              },
              {
                "input": "cut_width"
              },
              {
                "input": "no_shift"
              },
              {
                "input": "pvalue"
              },
              {
                "input": "qvalue"
              },
              {
                "input": "area"
              },
              {
                "input": "length"
              },
              {
                "input": "gap"
              },
              {
                "input": "genome_length"
              },
              {
                "input": "gzip"
              },
              {
                "input": "trust_order"
              },
              {
                "input": "verbose"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "experimental-files",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "experiments"
              },
              "min": 1
            },
            "doc": "Select at least one experimental alignment file.",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ]
          },
          {
            "key": "nonnegative-as_delta",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "as_delta"
              },
              "value": 0
            },
            "doc": "Genrich requires a nonnegative value for -s.",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "as_delta"
              }
            }
          },
          {
            "key": "nonnegative-area",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "area"
              },
              "value": 0
            },
            "doc": "Genrich requires a nonnegative value for -a.",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "area"
              }
            }
          },
          {
            "key": "nonnegative-length",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "length"
              },
              "value": 0
            },
            "doc": "Genrich requires a nonnegative value for -l.",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "length"
              }
            }
          },
          {
            "key": "probability-pvalue",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "gt",
                  "ref": {
                    "input": "pvalue"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "pvalue"
                  },
                  "value": 1
                }
              ]
            },
            "doc": "The effective significance cutoff is in (0,1].",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "pvalue"
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "qvalue"
                    }
                  }
                }
              ]
            }
          },
          {
            "key": "probability-qvalue",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "gt",
                  "ref": {
                    "input": "qvalue"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "qvalue"
                  },
                  "value": 1
                }
              ]
            },
            "doc": "The effective significance cutoff is in (0,1].",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "qvalue"
              }
            }
          },
          {
            "key": "atac-width",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "cut_width"
              },
              "value": 0
            },
            "doc": "An active ATAC window must have a positive width.",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "cut_width"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "atac"
                  },
                  "value": true
                }
              ]
            }
          },
          {
            "key": "extension-length",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "extend_length"
              },
              "value": 0
            },
            "doc": "Fixed extension is positive unless average extension supersedes it.",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "extend_length"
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
                          "input": "extend_mean"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "extend_mean"
                        },
                        "value": true
                      }
                    ]
                  }
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "call",
            "label": "Call peaks",
            "doc": "Use a named query-name-sorted alignment and inspect a possibly empty peak file.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "experiments"
              },
              {
                "input": "peaks"
              },
              {
                "input": "controls"
              },
              {
                "input": "statistics"
              },
              {
                "input": "pileups"
              },
              {
                "input": "intervals"
              },
              {
                "input": "duplicates_file"
              },
              {
                "input": "remove_duplicates"
              },
              {
                "input": "exclude_names"
              },
              {
                "input": "exclude_regions"
              },
              {
                "input": "mapq"
              },
              {
                "input": "as_delta"
              },
              {
                "input": "keep_unpaired"
              },
              {
                "input": "extend_length"
              },
              {
                "input": "extend_mean"
              },
              {
                "input": "atac"
              },
              {
                "input": "cut_width"
              },
              {
                "input": "no_shift"
              },
              {
                "input": "pvalue"
              },
              {
                "input": "qvalue"
              },
              {
                "input": "area"
              },
              {
                "input": "length"
              },
              {
                "input": "gap"
              },
              {
                "input": "genome_length"
              },
              {
                "input": "gzip"
              },
              {
                "input": "trust_order"
              },
              {
                "input": "verbose"
              }
            ],
            "common": [
              {
                "input": "experiments"
              },
              {
                "input": "peaks"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a named query-name-sorted alignment and inspect a possibly empty peak file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "experiments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample.sam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "peaks"
                    },
                    "value": "peaks.narrowPeak"
                  }
                ]
              },
              {
                "key": "bam",
                "doc": "Read BGZF BAM as a named input.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "experiments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "peaks"
                    },
                    "value": "peaks.narrowPeak"
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "compressed-input",
                "doc": "Read a gzipped SAM and use an output name containing spaces.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "experiments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample.sam.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "peaks"
                    },
                    "value": "named peaks.narrowPeak"
                  }
                ]
              },
              {
                "key": "controls",
                "doc": "Use two biological replicates with matched controls. Save statistics, pileups and intervals.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "experiments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample.sam"
                      },
                      {
                        "class": "File",
                        "location": "replicate.sam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "peaks"
                    },
                    "value": "peaks.narrowPeak"
                  },
                  {
                    "ref": {
                      "input": "controls"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "control.sam"
                      },
                      {
                        "class": "File",
                        "location": "control.sam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "qvalue"
                    },
                    "value": 0.05
                  },
                  {
                    "ref": {
                      "input": "area"
                    },
                    "value": 5
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "statistics"
                    },
                    "value": "stats.log"
                  },
                  {
                    "ref": {
                      "input": "pileups"
                    },
                    "value": "pile.log"
                  },
                  {
                    "ref": {
                      "input": "intervals"
                    },
                    "value": "fragments.bed"
                  }
                ]
              },
              {
                "key": "trailing-control",
                "doc": "Supply only the first matched control. The second replicate uses uniform background.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "experiments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample.sam"
                      },
                      {
                        "class": "File",
                        "location": "replicate.sam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "peaks"
                    },
                    "value": "peaks.narrowPeak"
                  },
                  {
                    "ref": {
                      "input": "controls"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "control.sam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "qvalue"
                    },
                    "value": 0.05
                  },
                  {
                    "ref": {
                      "input": "area"
                    },
                    "value": 5
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-call",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "experiments"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "peaks"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products",
              "read-peaks",
              "read-statistics",
              "read-pileups",
              "read-intervals",
              "read-duplicates_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ]
          },
          {
            "key": "atac",
            "label": "Analyze cut-site enrichment",
            "doc": "Center intervals on shifted cut sites and inspect the resulting BED.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "experiments"
              },
              {
                "input": "peaks"
              },
              {
                "input": "atac"
              },
              {
                "input": "cut_width"
              },
              {
                "input": "keep_unpaired"
              },
              {
                "input": "area"
              },
              {
                "input": "intervals"
              },
              {
                "input": "controls"
              },
              {
                "input": "statistics"
              },
              {
                "input": "pileups"
              },
              {
                "input": "duplicates_file"
              },
              {
                "input": "remove_duplicates"
              },
              {
                "input": "exclude_names"
              },
              {
                "input": "exclude_regions"
              },
              {
                "input": "mapq"
              },
              {
                "input": "as_delta"
              },
              {
                "input": "extend_length"
              },
              {
                "input": "extend_mean"
              },
              {
                "input": "no_shift"
              },
              {
                "input": "pvalue"
              },
              {
                "input": "qvalue"
              },
              {
                "input": "length"
              },
              {
                "input": "gap"
              },
              {
                "input": "genome_length"
              },
              {
                "input": "gzip"
              },
              {
                "input": "trust_order"
              },
              {
                "input": "verbose"
              }
            ],
            "common": [
              {
                "input": "experiments"
              },
              {
                "input": "peaks"
              },
              {
                "input": "atac"
              },
              {
                "input": "cut_width"
              },
              {
                "input": "keep_unpaired"
              },
              {
                "input": "area"
              },
              {
                "input": "intervals"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Center intervals on shifted cut sites and inspect the resulting BED.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "experiments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample.sam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "peaks"
                    },
                    "value": "peaks.narrowPeak"
                  },
                  {
                    "ref": {
                      "input": "atac"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "cut_width"
                    },
                    "value": 31
                  },
                  {
                    "ref": {
                      "input": "keep_unpaired"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "area"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "intervals"
                    },
                    "value": "cuts.bed"
                  }
                ]
              },
              {
                "key": "unshifted",
                "doc": "Use unshifted cut sites and a 30 bp window.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "experiments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample.sam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "peaks"
                    },
                    "value": "peaks.narrowPeak"
                  },
                  {
                    "ref": {
                      "input": "atac"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "cut_width"
                    },
                    "value": 30
                  },
                  {
                    "ref": {
                      "input": "no_shift"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "intervals"
                    },
                    "value": "unshifted.bed"
                  },
                  {
                    "ref": {
                      "input": "area"
                    },
                    "value": 0
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-atac",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "experiments"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "peaks"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "atac"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products",
              "read-peaks",
              "read-statistics",
              "read-pileups",
              "read-intervals",
              "read-duplicates_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ]
          },
          {
            "key": "filters",
            "label": "Review alignment filtering",
            "doc": "Write selected interval and PCR duplicate records alongside peaks.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "experiments"
              },
              {
                "input": "peaks"
              },
              {
                "input": "remove_duplicates"
              },
              {
                "input": "duplicates_file"
              },
              {
                "input": "intervals"
              },
              {
                "input": "mapq"
              },
              {
                "input": "as_delta"
              },
              {
                "input": "exclude_names"
              },
              {
                "input": "exclude_regions"
              },
              {
                "input": "verbose"
              },
              {
                "input": "controls"
              },
              {
                "input": "statistics"
              },
              {
                "input": "pileups"
              },
              {
                "input": "keep_unpaired"
              },
              {
                "input": "extend_length"
              },
              {
                "input": "extend_mean"
              },
              {
                "input": "atac"
              },
              {
                "input": "cut_width"
              },
              {
                "input": "no_shift"
              },
              {
                "input": "pvalue"
              },
              {
                "input": "qvalue"
              },
              {
                "input": "area"
              },
              {
                "input": "length"
              },
              {
                "input": "gap"
              },
              {
                "input": "genome_length"
              },
              {
                "input": "gzip"
              },
              {
                "input": "trust_order"
              }
            ],
            "common": [
              {
                "input": "experiments"
              },
              {
                "input": "peaks"
              },
              {
                "input": "remove_duplicates"
              },
              {
                "input": "duplicates_file"
              },
              {
                "input": "intervals"
              },
              {
                "input": "mapq"
              },
              {
                "input": "as_delta"
              },
              {
                "input": "exclude_names"
              },
              {
                "input": "exclude_regions"
              },
              {
                "input": "verbose"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Write selected interval and PCR duplicate records alongside peaks.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "experiments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample.sam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "peaks"
                    },
                    "value": "peaks.narrowPeak"
                  },
                  {
                    "ref": {
                      "input": "remove_duplicates"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "duplicates_file"
                    },
                    "value": "duplicates.txt"
                  },
                  {
                    "ref": {
                      "input": "intervals"
                    },
                    "value": "retained.bed"
                  },
                  {
                    "ref": {
                      "input": "mapq"
                    },
                    "value": 10
                  },
                  {
                    "ref": {
                      "input": "as_delta"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "exclude_names"
                    },
                    "value": "regionB"
                  },
                  {
                    "ref": {
                      "input": "exclude_regions"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "mask.bed"
                      },
                      {
                        "class": "File",
                        "location": "mask2.bed"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-filters",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "experiments"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "peaks"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "remove_duplicates"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products",
              "read-peaks",
              "read-statistics",
              "read-pileups",
              "read-intervals",
              "read-duplicates_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ]
          },
          {
            "key": "unpaired",
            "label": "Include unpaired alignments",
            "doc": "Retain unpaired reads and compare fixed and estimated fragment lengths.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "experiments"
              },
              {
                "input": "peaks"
              },
              {
                "input": "keep_unpaired"
              },
              {
                "input": "intervals"
              },
              {
                "input": "controls"
              },
              {
                "input": "statistics"
              },
              {
                "input": "pileups"
              },
              {
                "input": "duplicates_file"
              },
              {
                "input": "remove_duplicates"
              },
              {
                "input": "exclude_names"
              },
              {
                "input": "exclude_regions"
              },
              {
                "input": "mapq"
              },
              {
                "input": "as_delta"
              },
              {
                "input": "extend_length"
              },
              {
                "input": "extend_mean"
              },
              {
                "input": "atac"
              },
              {
                "input": "cut_width"
              },
              {
                "input": "no_shift"
              },
              {
                "input": "pvalue"
              },
              {
                "input": "qvalue"
              },
              {
                "input": "area"
              },
              {
                "input": "length"
              },
              {
                "input": "gap"
              },
              {
                "input": "genome_length"
              },
              {
                "input": "gzip"
              },
              {
                "input": "trust_order"
              },
              {
                "input": "verbose"
              }
            ],
            "common": [
              {
                "input": "experiments"
              },
              {
                "input": "peaks"
              },
              {
                "input": "keep_unpaired"
              },
              {
                "input": "intervals"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Retain unpaired reads and compare fixed and estimated fragment lengths.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "experiments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "single.sam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "peaks"
                    },
                    "value": "peaks.narrowPeak"
                  },
                  {
                    "ref": {
                      "input": "keep_unpaired"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "intervals"
                    },
                    "value": "actual.bed"
                  }
                ]
              },
              {
                "key": "fixed",
                "doc": "Extend unpaired reads to 90 bp.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "experiments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample.sam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "peaks"
                    },
                    "value": "peaks.narrowPeak"
                  },
                  {
                    "ref": {
                      "input": "extend_length"
                    },
                    "value": 90
                  },
                  {
                    "ref": {
                      "input": "intervals"
                    },
                    "value": "fixed.bed"
                  }
                ]
              },
              {
                "key": "mean",
                "doc": "Use the average length of the properly paired fragments to extend unpaired reads.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "experiments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample.sam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "peaks"
                    },
                    "value": "peaks.narrowPeak"
                  },
                  {
                    "ref": {
                      "input": "extend_mean"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "intervals"
                    },
                    "value": "estimated.bed"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-unpaired",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "experiments"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "peaks"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products",
              "read-peaks",
              "read-statistics",
              "read-pileups",
              "read-intervals",
              "read-duplicates_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ]
          },
          {
            "key": "cutoffs",
            "label": "Set significance and peak geometry",
            "doc": "Apply a p-value cutoff, minimum area and length, and maximum gap; record all settings on stderr.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "experiments"
              },
              {
                "input": "peaks"
              },
              {
                "input": "pvalue"
              },
              {
                "input": "area"
              },
              {
                "input": "length"
              },
              {
                "input": "gap"
              },
              {
                "input": "verbose"
              },
              {
                "input": "controls"
              },
              {
                "input": "statistics"
              },
              {
                "input": "pileups"
              },
              {
                "input": "intervals"
              },
              {
                "input": "duplicates_file"
              },
              {
                "input": "remove_duplicates"
              },
              {
                "input": "exclude_names"
              },
              {
                "input": "exclude_regions"
              },
              {
                "input": "mapq"
              },
              {
                "input": "as_delta"
              },
              {
                "input": "keep_unpaired"
              },
              {
                "input": "extend_length"
              },
              {
                "input": "extend_mean"
              },
              {
                "input": "atac"
              },
              {
                "input": "cut_width"
              },
              {
                "input": "no_shift"
              },
              {
                "input": "qvalue"
              },
              {
                "input": "genome_length"
              },
              {
                "input": "gzip"
              },
              {
                "input": "trust_order"
              }
            ],
            "common": [
              {
                "input": "experiments"
              },
              {
                "input": "peaks"
              },
              {
                "input": "pvalue"
              },
              {
                "input": "area"
              },
              {
                "input": "length"
              },
              {
                "input": "gap"
              },
              {
                "input": "verbose"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Apply a p-value cutoff, minimum area and length, and maximum gap; record all settings on stderr.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "experiments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample.sam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "peaks"
                    },
                    "value": "peaks.narrowPeak"
                  },
                  {
                    "ref": {
                      "input": "pvalue"
                    },
                    "value": 0.1
                  },
                  {
                    "ref": {
                      "input": "area"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "length"
                    },
                    "value": 10
                  },
                  {
                    "ref": {
                      "input": "gap"
                    },
                    "value": 20
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "compressed-products",
                "doc": "Compress the named products while preserving an existing .gz suffix.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "experiments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample.sam"
                      },
                      {
                        "class": "File",
                        "location": "replicate.sam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "peaks"
                    },
                    "value": "peaks.narrowPeak"
                  },
                  {
                    "ref": {
                      "input": "controls"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "control.sam"
                      },
                      {
                        "class": "File",
                        "location": "control.sam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "qvalue"
                    },
                    "value": 0.05
                  },
                  {
                    "ref": {
                      "input": "area"
                    },
                    "value": 5
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "gzip"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "statistics"
                    },
                    "value": "stats.log.gz"
                  }
                ]
              },
              {
                "key": "header",
                "doc": "Use an independently query-name-grouped SAM whose header declares a different order.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "experiments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ordered.sam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "peaks"
                    },
                    "value": "peaks.narrowPeak"
                  },
                  {
                    "ref": {
                      "input": "trust_order"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-cutoffs",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "experiments"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "peaks"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products",
              "read-peaks",
              "read-statistics",
              "read-pileups",
              "read-intervals",
              "read-duplicates_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ]
          },
          {
            "key": "genome",
            "label": "Set the effective genome length",
            "doc": "Supply an effective length in bases when the retained headers and masks do not represent the desired background.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "experiments"
              },
              {
                "input": "peaks"
              },
              {
                "input": "genome_length"
              },
              {
                "input": "statistics"
              },
              {
                "input": "qvalue"
              },
              {
                "input": "verbose"
              },
              {
                "input": "controls"
              },
              {
                "input": "pileups"
              },
              {
                "input": "intervals"
              },
              {
                "input": "duplicates_file"
              },
              {
                "input": "remove_duplicates"
              },
              {
                "input": "exclude_names"
              },
              {
                "input": "exclude_regions"
              },
              {
                "input": "mapq"
              },
              {
                "input": "as_delta"
              },
              {
                "input": "keep_unpaired"
              },
              {
                "input": "extend_length"
              },
              {
                "input": "extend_mean"
              },
              {
                "input": "atac"
              },
              {
                "input": "cut_width"
              },
              {
                "input": "no_shift"
              },
              {
                "input": "pvalue"
              },
              {
                "input": "area"
              },
              {
                "input": "length"
              },
              {
                "input": "gap"
              },
              {
                "input": "gzip"
              },
              {
                "input": "trust_order"
              }
            ],
            "common": [
              {
                "input": "experiments"
              },
              {
                "input": "peaks"
              },
              {
                "input": "genome_length"
              },
              {
                "input": "statistics"
              },
              {
                "input": "qvalue"
              },
              {
                "input": "verbose"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply an effective length in bases when the retained headers and masks do not represent the desired background.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "experiments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample.sam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "peaks"
                    },
                    "value": "peaks.narrowPeak"
                  },
                  {
                    "ref": {
                      "input": "genome_length"
                    },
                    "value": 5000
                  },
                  {
                    "ref": {
                      "input": "statistics"
                    },
                    "value": "sized.log"
                  },
                  {
                    "ref": {
                      "input": "qvalue"
                    },
                    "value": 0.05
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "automatic",
                "doc": "Let Genrich calculate the effective length and inspect it on stderr.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "experiments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample.sam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "peaks"
                    },
                    "value": "peaks.narrowPeak"
                  },
                  {
                    "ref": {
                      "input": "genome_length"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "statistics"
                    },
                    "value": "auto.log"
                  },
                  {
                    "ref": {
                      "input": "qvalue"
                    },
                    "value": 0.05
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-genome",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "experiments"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "peaks"
                      }
                    },
                    {
                      "op": "ge",
                      "ref": {
                        "input": "genome_length"
                      },
                      "value": 0
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products",
              "read-peaks",
              "read-statistics",
              "read-pileups",
              "read-intervals",
              "read-duplicates_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the named products in the working directory. Ordinary successful file-output runs leave standard output empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read standard error for format errors and, with -v, per-sample alignment counts, thresholds and peak counts. A failure may leave an empty or partial product.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Named output files",
            "doc": "Files written under the distinct non-hidden output basenames. Gzip mode adds .gz when needed. Open each product according to its requested output option.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "output": "native_files"
          },
          {
            "key": "read-peaks",
            "label": "Peak intervals",
            "doc": "Ten-column narrowPeak: reference, zero-based start, exclusive end, peak identifier, capped score (1000 times AUC/width, rounded, maximum 1000), strand placeholder, AUC, summit -log10(p), summit -log10(q) or -1, and zero-based summit offset. Zero rows can be a successful result.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "peaks"
              }
            },
            "pathFrom": {
              "input": "peaks"
            }
          },
          {
            "key": "read-statistics",
            "label": "Interval statistics",
            "doc": "The -f header identifies each column. A single replicate has experimental and control pileups and -log(p); multiple replicates have separate -log(p) columns and a combined value. -q adds -log(q). Calls can add a significance field. -X omits that field. Keep the header for -P replay.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "statistics"
              }
            },
            "pathFrom": {
              "input": "statistics"
            }
          },
          {
            "key": "read-pileups",
            "label": "Per-replicate pileups",
            "doc": "Read the filename-marked blocks and tabulated experimental, control and p-value columns for each replicate.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "pileups"
              }
            },
            "pathFrom": {
              "input": "pileups"
            }
          },
          {
            "key": "read-intervals",
            "label": "Analyzed BED intervals",
            "doc": "Read BED4 with the reference, start, exclusive end and the read/alignment-count/sample label.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "intervals"
              }
            },
            "pathFrom": {
              "input": "intervals"
            }
          },
          {
            "key": "read-duplicates_file",
            "label": "PCR duplicate details",
            "doc": "With -r, inspect the log of paired and unpaired duplicate reads. It can be empty.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "duplicates_file"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "remove_duplicates"
                  },
                  "value": true
                }
              ]
            },
            "pathFrom": {
              "input": "duplicates_file"
            }
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "partial",
          "results": "complete",
          "basis": "Result names, output headers, empty peaks, compression and diagnostic streams were checked on the fixed image. File contents and actual query-name grouping are runtime conditions."
        }
      },
      "stderr": ".genrich.stderr",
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
      "id": "#auxiliary",
      "class": "CommandLineTool",
      "label": "Save statistics or analyzed fragments",
      "doc": "Skip peak calling and select intermediate products. Choose at least one named product to retain data.",
      "baseCommand": [
        "taf-genrich",
        "Genrich",
        "-X"
      ],
      "inputs": [
        {
          "id": "experiments",
          "label": "Experimental alignments",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "-t",
            "itemSeparator": ","
          },
          "doc": "Purpose: Read one or more independent experimental replicates in the given order.\nValue: One named SAM, gzip SAM or BAM file per replicate. Group records by query name and include sequence names and lengths in the header.\nIf omitted: Alignment analysis needs at least one experiment.\nConditions: The native program checks the query-name sort declaration unless -S is set. Use simple staged path components (letters, digits, dot, slash, hyphen and underscore). Genrich splits the single list argument on comma and space, including inside a filename.\nExample: Select sample.sam, or sample.sam followed by replicate.sam.",
          "taffish:cli": {
            "origin": "local",
            "short": "-t"
          }
        },
        {
          "id": "controls",
          "label": "Matched controls",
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
            "prefix": "-c",
            "itemSeparator": ","
          },
          "doc": "Purpose: Estimate background using a matched control at the same replicate position.\nValue: SAM, gzip SAM or BAM files in experimental replicate order.\nIf omitted: The program uses a uniform background for each replicate lacking a control.\nConditions: Use simple staged path components (letters, digits, dot, slash, hyphen and underscore). Genrich splits the single list argument on comma and space, including inside a filename. Trailing missing controls use uniform background. An interior missing control requires the manual literal null in the native comma list. Extra controls are ignored.\nExample: Select control.sam for the first replicate.",
          "taffish:cli": {
            "origin": "local",
            "short": "-c"
          }
        },
        {
          "id": "statistics",
          "label": "Statistics log filename",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 4,
            "prefix": "-f",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write interval p-values and optionally q-values for later inspection or a new peak call.\nValue: A relative basename for the native tab-separated statistics log with its header.\nIf omitted: No statistics log is written.\nConditions: Choose a fresh, non-hidden relative basename in the working directory, distinct from all other outputs. Use a stdout task for a stream. With -z the program adds .gz unless the name already ends in .gz. Supply -q during this run if later calls need q-values.\nExample: Use stats.log.",
          "taffish:cli": {
            "origin": "local",
            "short": "-f"
          }
        },
        {
          "id": "pileups",
          "label": "Per-replicate pileups",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 5,
            "prefix": "-k",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Save a separate block of experimental and background pileups and significance for each replicate.\nValue: A relative output basename.\nIf omitted: No per-replicate pileup file is written.\nConditions: Choose a fresh, non-hidden relative basename in the working directory, distinct from all other outputs. Use a stdout task for a stream. With -z the program adds .gz unless the name already ends in .gz. Recall from a saved log uses -f output as input.\nExample: Use pile.log.",
          "taffish:cli": {
            "origin": "local",
            "short": "-k"
          }
        },
        {
          "id": "intervals",
          "label": "Analyzed intervals",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 6,
            "prefix": "-b",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Record the actual reads, fragments or cut-site intervals used in the pileup.\nValue: A relative basename for an unsorted BED4 file.\nIf omitted: No BED intervals are written.\nConditions: Choose a fresh, non-hidden relative basename in the working directory, distinct from all other outputs. Use a stdout task for a stream. With -z the program adds .gz unless the name already ends in .gz. The fourth field identifies the read, alignment count, experiment/control and zero-based sample number.\nExample: Use intervals.bed.",
          "taffish:cli": {
            "origin": "local",
            "short": "-b"
          }
        },
        {
          "id": "duplicates_file",
          "label": "PCR duplicate log",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 7,
            "prefix": "-R",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Record the reads and alignments classified as PCR duplicates.\nValue: A relative output basename.\nIf omitted: Duplicate removal can run without writing its log.\nConditions: Choose a fresh, non-hidden relative basename in the working directory, distinct from all other outputs. Use a stdout task for a stream. With -z the program adds .gz unless the name already ends in .gz. Enable -r to produce this file.\nExample: Use duplicates.txt with -r.",
          "taffish:cli": {
            "origin": "local",
            "short": "-R"
          }
        },
        {
          "id": "remove_duplicates",
          "label": "Remove PCR duplicates",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "-r"
          },
          "doc": "Purpose: Identify and discard PCR duplicates before computing pileups.\nValue: A switch.\nIf omitted: Alignments are kept regardless of duplicate classification.\nConditions: Use -R to inspect the records Genrich classified as duplicates.\nExample: Enable -r.",
          "taffish:cli": {
            "origin": "local",
            "short": "-r"
          }
        },
        {
          "id": "exclude_names",
          "label": "Excluded reference names",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "-e",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Exclude whole named reference sequences from peak calling and genome-length accounting.\nValue: Reference names in one comma-separated word.\nIf omitted: All reference sequences in the input headers are eligible.\nConditions: Use names exactly as written in the alignment header. Use -E for individual regions.\nExample: Use regionB.",
          "taffish:cli": {
            "origin": "local",
            "short": "-e"
          }
        },
        {
          "id": "exclude_regions",
          "label": "Excluded genomic intervals",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "-E",
            "itemSeparator": ","
          },
          "doc": "Purpose: Mask intervals when building the background and calling peaks.\nValue: One or more BED files in zero-based, half-open coordinates.\nIf omitted: No BED mask is applied.\nConditions: Use simple staged path components (letters, digits, dot, slash, hyphen and underscore). Genrich splits the single list argument on comma and space, including inside a filename. Masked fragments may still appear in the interval BED; a called peak cannot bridge an excluded region.\nExample: Select mask.bed and mask2.bed.",
          "taffish:cli": {
            "origin": "local",
            "short": "-E"
          }
        },
        {
          "id": "mapq",
          "label": "Minimum mapping quality",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "-m"
          },
          "doc": "Purpose: Discard alignments below the specified SAM mapping quality.\nValue: A SAM MAPQ integer from 0 through 255.\nIf omitted: The minimum is 0.\nConditions: For multimapped reads the upstream guide recommends selection by alignment score with -s.\nExample: Use 10.",
          "taffish:cli": {
            "origin": "local",
            "short": "-m"
          }
        },
        {
          "id": "as_delta",
          "label": "Secondary-alignment score tolerance",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "-s"
          },
          "doc": "Purpose: Keep secondary alignments whose AS is within this distance of the best score.\nValue: A nonnegative score difference.\nIf omitted: Only alignments at the best score are retained (tolerance 0).\nConditions: Without AS tags scores are treated as equal. Genrich analyzes at most ten retained alignments per read or fragment.\nExample: Use 2.",
          "taffish:cli": {
            "origin": "local",
            "short": "-s"
          }
        },
        {
          "id": "keep_unpaired",
          "label": "Keep unpaired alignments",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "-y"
          },
          "doc": "Purpose: Include unpaired reads at their aligned lengths.\nValue: A switch.\nIf omitted: Only properly paired fragments are used unless -w or -x also enables unpaired reads.\nConditions: For fixed or average-length extension use its own option. In ATAC mode lengths come from the cut-site window.\nExample: Enable -y.",
          "taffish:cli": {
            "origin": "local",
            "short": "-y"
          }
        },
        {
          "id": "extend_length",
          "label": "Fixed unpaired fragment length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "-w"
          },
          "doc": "Purpose: Include unpaired alignments and extend from their five-prime ends to this length.\nValue: A positive number of base pairs.\nIf omitted: No fixed unpaired extension is requested.\nConditions: Average-length extension takes precedence when -x is present. In ATAC mode the cut-site width sets the intervals.\nExample: Use 90.",
          "taffish:cli": {
            "origin": "local",
            "short": "-w"
          }
        },
        {
          "id": "extend_mean",
          "label": "Mean paired-fragment length",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "-x"
          },
          "doc": "Purpose: Extend unpaired alignments using the mean length of analyzed properly paired fragments.\nValue: A switch.\nIf omitted: No mean-length extension is requested.\nConditions: The dataset must contain usable properly paired fragments to estimate a length. ATAC uses cut-site intervals.\nExample: Enable -x on sample.sam.",
          "taffish:cli": {
            "origin": "local",
            "short": "-x"
          }
        },
        {
          "id": "atac",
          "label": "ATAC cut-site mode",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "-j"
          },
          "doc": "Purpose: Build pileups from intervals centered on the fragment ends.\nValue: A switch.\nIf omitted: Genrich analyzes fragment pileups.\nConditions: By default the five-prime site moves +5 bp on the forward strand and -5 bp on the reverse strand. -D disables this adjustment.\nExample: Enable -j.",
          "taffish:cli": {
            "origin": "local",
            "short": "-j"
          }
        },
        {
          "id": "cut_width",
          "label": "Cut-site interval width",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "-d"
          },
          "doc": "Purpose: Set the width of each analyzed ATAC interval around its cut site.\nValue: A positive number of base pairs.\nIf omitted: ATAC cut sites have a 100 bp interval.\nConditions: Select ATAC mode to use a cut-site width.\nExample: Use 31 bp with -j.",
          "taffish:cli": {
            "origin": "local",
            "short": "-d"
          }
        },
        {
          "id": "no_shift",
          "label": "Use unshifted cut sites",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "-D"
          },
          "doc": "Purpose: Disable the Tn5 cut-site adjustment.\nValue: A switch.\nIf omitted: ATAC applies the strand-specific five-base adjustment.\nConditions: Select ATAC mode for this switch.\nExample: Enable -D with -j.",
          "taffish:cli": {
            "origin": "local",
            "short": "-D"
          }
        },
        {
          "id": "qvalue",
          "label": "Maximum q-value",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "-q"
          },
          "doc": "Purpose: Compute Benjamini-Hochberg adjusted values and apply the chosen FDR cutoff.\nValue: A probability greater than zero and at most one.\nIf omitted: No q-values are computed from alignments. Recall defaults to p-based calling.\nConditions: Saved-log recall needs a -log(q) column produced by the original run. Select one cutoff in this form.\nExample: Use 0.05.",
          "taffish:cli": {
            "origin": "local",
            "short": "-q"
          }
        },
        {
          "id": "genome_length",
          "label": "Effective genome length",
          "type": [
            "null",
            "long"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "-L"
          },
          "doc": "Purpose: Supply the effective number of bases for background and multiple-testing calculations.\nValue: A positive length in base pairs, or 0 for the native automatic calculation.\nIf omitted: Genrich estimates length from retained references and excluded intervals.\nConditions: Set the size for the data analyzed. Direct calls use it to scale statistics. Saved-log recall retains the p/q values in the input log. Read the length printed with -v. The unsigned native field can accept misleading negative input.\nExample: Use 5000 for the toy alignment example, or 0 to inspect automatic sizing.",
          "taffish:cli": {
            "origin": "local",
            "short": "-L"
          }
        },
        {
          "id": "gzip",
          "label": "Compress outputs",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "-z"
          },
          "doc": "Purpose: Write native file products, including a selected stdout product, as gzip data.\nValue: A switch.\nIf omitted: Output bytes are plain even when a requested name ends in .gz.\nConditions: Genrich adds .gz to each named product unless already present. Diagnostic stderr remains text.\nExample: Enable -z.",
          "taffish:cli": {
            "origin": "local",
            "short": "-z"
          }
        },
        {
          "id": "trust_order",
          "label": "Accept a different sort declaration",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "-S"
          },
          "doc": "Purpose: Skip the native sort-order header check on an already query-name-grouped alignment.\nValue: A switch.\nIf omitted: The query-name header declaration is checked.\nConditions: Verify actual grouping before selecting this. Genrich does not sort records.\nExample: Select -S for ordered.sam with a different header declaration.",
          "taffish:cli": {
            "origin": "local",
            "short": "-S"
          }
        },
        {
          "id": "verbose",
          "label": "Report counts and status",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "-v"
          },
          "doc": "Purpose: Send sample counts, filtering totals and calling diagnostics to stderr.\nValue: A switch; --verbose is an alias.\nIf omitted: Progress messages are suppressed; errors still go to stderr.\nConditions: Read stderr and the output files separately, including the peak count when applicable.\nExample: Enable -v.",
          "taffish:cli": {
            "origin": "local",
            "short": "-v",
            "long": "--verbose"
          }
        }
      ],
      "stdout": ".genrich.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the named products in the working directory. Ordinary successful file-output runs leave standard output empty.",
          "outputBinding": {
            "glob": ".genrich.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Diagnostic stream",
          "type": "File",
          "doc": "Read standard error for format errors and, with -v, per-sample alignment counts, thresholds and peak counts. A failure may leave an empty or partial product.",
          "outputBinding": {
            "glob": ".genrich.stderr"
          }
        },
        {
          "id": "native_files",
          "label": "Named Genrich products",
          "doc": "Files written under the distinct non-hidden output basenames. Gzip mode adds .gz when needed. Open each product according to its requested output option.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": "[!.]*"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused for named files and queries."
        },
        "stdout": {
          "role": "data",
          "doc": "Read the named products in the working directory. Ordinary successful file-output runs leave standard output empty."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read standard error for format errors and, with -v, per-sample alignment counts, thresholds and peak counts. A failure may leave an empty or partial product."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "Interior missing controls use the native literal null in the comma list. This File array accepts consecutive actual control files; missing trailing controls use uniform background."
        ],
        "missingOutputs": [],
        "basis": "Tagged launcher, fixed native source and local offline runs with named and streamed products."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf"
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
                "input": "experiments"
              },
              {
                "input": "controls"
              },
              {
                "input": "statistics"
              },
              {
                "input": "pileups"
              },
              {
                "input": "intervals"
              },
              {
                "input": "duplicates_file"
              },
              {
                "input": "remove_duplicates"
              },
              {
                "input": "exclude_names"
              },
              {
                "input": "exclude_regions"
              },
              {
                "input": "mapq"
              },
              {
                "input": "as_delta"
              },
              {
                "input": "keep_unpaired"
              },
              {
                "input": "extend_length"
              },
              {
                "input": "extend_mean"
              },
              {
                "input": "atac"
              },
              {
                "input": "cut_width"
              },
              {
                "input": "no_shift"
              },
              {
                "input": "qvalue"
              },
              {
                "input": "genome_length"
              },
              {
                "input": "gzip"
              },
              {
                "input": "trust_order"
              },
              {
                "input": "verbose"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "experimental-files",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "experiments"
              },
              "min": 1
            },
            "doc": "Select at least one experimental alignment file.",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ]
          },
          {
            "key": "nonnegative-as_delta",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "as_delta"
              },
              "value": 0
            },
            "doc": "Genrich requires a nonnegative value for -s.",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "as_delta"
              }
            }
          },
          {
            "key": "probability-qvalue",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "gt",
                  "ref": {
                    "input": "qvalue"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "qvalue"
                  },
                  "value": 1
                }
              ]
            },
            "doc": "The effective significance cutoff is in (0,1].",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "qvalue"
              }
            }
          },
          {
            "key": "atac-width",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "cut_width"
              },
              "value": 0
            },
            "doc": "An active ATAC window must have a positive width.",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "cut_width"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "atac"
                  },
                  "value": true
                }
              ]
            }
          },
          {
            "key": "extension-length",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "extend_length"
              },
              "value": 0
            },
            "doc": "Fixed extension is positive unless average extension supersedes it.",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "extend_length"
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
                          "input": "extend_mean"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "extend_mean"
                        },
                        "value": true
                      }
                    ]
                  }
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "save",
            "label": "Write intermediate products",
            "doc": "Preserve interval statistics and optional fragment diagnostics before deciding on peak cutoffs.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "experiments"
              },
              {
                "input": "controls"
              },
              {
                "input": "qvalue"
              },
              {
                "input": "verbose"
              },
              {
                "input": "statistics"
              },
              {
                "input": "pileups"
              },
              {
                "input": "intervals"
              },
              {
                "input": "duplicates_file"
              },
              {
                "input": "remove_duplicates"
              },
              {
                "input": "exclude_names"
              },
              {
                "input": "exclude_regions"
              },
              {
                "input": "mapq"
              },
              {
                "input": "as_delta"
              },
              {
                "input": "keep_unpaired"
              },
              {
                "input": "extend_length"
              },
              {
                "input": "extend_mean"
              },
              {
                "input": "atac"
              },
              {
                "input": "cut_width"
              },
              {
                "input": "no_shift"
              },
              {
                "input": "genome_length"
              },
              {
                "input": "gzip"
              },
              {
                "input": "trust_order"
              }
            ],
            "common": [
              {
                "input": "experiments"
              },
              {
                "input": "controls"
              },
              {
                "input": "qvalue"
              },
              {
                "input": "verbose"
              },
              {
                "input": "statistics"
              },
              {
                "input": "pileups"
              },
              {
                "input": "intervals"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Preserve interval statistics and optional fragment diagnostics before deciding on peak cutoffs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "experiments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample.sam"
                      },
                      {
                        "class": "File",
                        "location": "replicate.sam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "controls"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "control.sam"
                      },
                      {
                        "class": "File",
                        "location": "control.sam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "qvalue"
                    },
                    "value": 0.05
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "statistics"
                    },
                    "value": "saved.log"
                  },
                  {
                    "ref": {
                      "input": "pileups"
                    },
                    "value": "pile.log"
                  },
                  {
                    "ref": {
                      "input": "intervals"
                    },
                    "value": "fragments.bed"
                  }
                ]
              },
              {
                "key": "duplicates",
                "doc": "Retain just the duplicate removal record.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "experiments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample.sam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "remove_duplicates"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "duplicates_file"
                    },
                    "value": "duplicates.txt"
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
                        "input": "experiments"
                      }
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "statistics"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "pileups"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "intervals"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "duplicates_file"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "remove_duplicates"
                              },
                              "value": true
                            }
                          ]
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products",
              "read-statistics",
              "read-pileups",
              "read-intervals",
              "read-duplicates_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the named products in the working directory. Ordinary successful file-output runs leave standard output empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read standard error for format errors and, with -v, per-sample alignment counts, thresholds and peak counts. A failure may leave an empty or partial product.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Named output files",
            "doc": "Files written under the distinct non-hidden output basenames. Gzip mode adds .gz when needed. Open each product according to its requested output option.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "output": "native_files"
          },
          {
            "key": "read-statistics",
            "label": "Interval statistics",
            "doc": "The -f header identifies each column. A single replicate has experimental and control pileups and -log(p); multiple replicates have separate -log(p) columns and a combined value. -q adds -log(q). Calls can add a significance field. -X omits that field. Keep the header for -P replay.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "statistics"
              }
            },
            "pathFrom": {
              "input": "statistics"
            }
          },
          {
            "key": "read-pileups",
            "label": "Per-replicate pileups",
            "doc": "Read the filename-marked blocks and tabulated experimental, control and p-value columns for each replicate.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "pileups"
              }
            },
            "pathFrom": {
              "input": "pileups"
            }
          },
          {
            "key": "read-intervals",
            "label": "Analyzed BED intervals",
            "doc": "Read BED4 with the reference, start, exclusive end and the read/alignment-count/sample label.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "intervals"
              }
            },
            "pathFrom": {
              "input": "intervals"
            }
          },
          {
            "key": "read-duplicates_file",
            "label": "PCR duplicate details",
            "doc": "With -r, inspect the log of paired and unpaired duplicate reads. It can be empty.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "duplicates_file"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "remove_duplicates"
                  },
                  "value": true
                }
              ]
            },
            "pathFrom": {
              "input": "duplicates_file"
            }
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "partial",
          "results": "complete",
          "basis": "Result names, output headers, empty peaks, compression and diagnostic streams were checked on the fixed image. File contents and actual query-name grouping are runtime conditions."
        }
      },
      "stderr": ".genrich.stderr",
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
      "id": "#stdin-align",
      "class": "CommandLineTool",
      "label": "Call peaks from a SAM stream",
      "doc": "Read exactly one finite, uncompressed SAM stream; controls, if used, are named.",
      "baseCommand": [
        "taf-genrich",
        "Genrich",
        "-t",
        "-"
      ],
      "inputs": [
        {
          "id": "controls",
          "label": "Matched controls",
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
            "prefix": "-c",
            "itemSeparator": ","
          },
          "doc": "Purpose: Estimate background using a matched control at the same replicate position.\nValue: SAM, gzip SAM or BAM files in experimental replicate order.\nIf omitted: The program uses a uniform background for each replicate lacking a control.\nConditions: Use simple staged path components (letters, digits, dot, slash, hyphen and underscore). Genrich splits the single list argument on comma and space, including inside a filename. Trailing missing controls use uniform background. An interior missing control requires the manual literal null in the native comma list. Extra controls are ignored.\nExample: Select control.sam for the first replicate.",
          "taffish:cli": {
            "origin": "local",
            "short": "-c"
          }
        },
        {
          "id": "peaks",
          "label": "Peak filename",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 3,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the selected intervals to a ten-column ENCODE narrowPeak file.\nValue: A relative output basename.\nIf omitted: Peak calling needs a destination. The stdout task supplies it as a stream.\nConditions: Choose a fresh, non-hidden relative basename in the working directory, distinct from all other outputs. Use a stdout task for a stream. With -z the program adds .gz unless the name already ends in .gz. A valid run can write an empty peak file.\nExample: Use peaks.narrowPeak.",
          "taffish:cli": {
            "origin": "local",
            "short": "-o"
          }
        },
        {
          "id": "statistics",
          "label": "Statistics log filename",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 4,
            "prefix": "-f",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write interval p-values and optionally q-values for later inspection or a new peak call.\nValue: A relative basename for the native tab-separated statistics log with its header.\nIf omitted: No statistics log is written.\nConditions: Choose a fresh, non-hidden relative basename in the working directory, distinct from all other outputs. Use a stdout task for a stream. With -z the program adds .gz unless the name already ends in .gz. Supply -q during this run if later calls need q-values.\nExample: Use stats.log.",
          "taffish:cli": {
            "origin": "local",
            "short": "-f"
          }
        },
        {
          "id": "pileups",
          "label": "Per-replicate pileups",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 5,
            "prefix": "-k",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Save a separate block of experimental and background pileups and significance for each replicate.\nValue: A relative output basename.\nIf omitted: No per-replicate pileup file is written.\nConditions: Choose a fresh, non-hidden relative basename in the working directory, distinct from all other outputs. Use a stdout task for a stream. With -z the program adds .gz unless the name already ends in .gz. Recall from a saved log uses -f output as input.\nExample: Use pile.log.",
          "taffish:cli": {
            "origin": "local",
            "short": "-k"
          }
        },
        {
          "id": "intervals",
          "label": "Analyzed intervals",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 6,
            "prefix": "-b",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Record the actual reads, fragments or cut-site intervals used in the pileup.\nValue: A relative basename for an unsorted BED4 file.\nIf omitted: No BED intervals are written.\nConditions: Choose a fresh, non-hidden relative basename in the working directory, distinct from all other outputs. Use a stdout task for a stream. With -z the program adds .gz unless the name already ends in .gz. The fourth field identifies the read, alignment count, experiment/control and zero-based sample number.\nExample: Use intervals.bed.",
          "taffish:cli": {
            "origin": "local",
            "short": "-b"
          }
        },
        {
          "id": "duplicates_file",
          "label": "PCR duplicate log",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 7,
            "prefix": "-R",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Record the reads and alignments classified as PCR duplicates.\nValue: A relative output basename.\nIf omitted: Duplicate removal can run without writing its log.\nConditions: Choose a fresh, non-hidden relative basename in the working directory, distinct from all other outputs. Use a stdout task for a stream. With -z the program adds .gz unless the name already ends in .gz. Enable -r to produce this file.\nExample: Use duplicates.txt with -r.",
          "taffish:cli": {
            "origin": "local",
            "short": "-R"
          }
        },
        {
          "id": "remove_duplicates",
          "label": "Remove PCR duplicates",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "-r"
          },
          "doc": "Purpose: Identify and discard PCR duplicates before computing pileups.\nValue: A switch.\nIf omitted: Alignments are kept regardless of duplicate classification.\nConditions: Use -R to inspect the records Genrich classified as duplicates.\nExample: Enable -r.",
          "taffish:cli": {
            "origin": "local",
            "short": "-r"
          }
        },
        {
          "id": "exclude_names",
          "label": "Excluded reference names",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "-e",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Exclude whole named reference sequences from peak calling and genome-length accounting.\nValue: Reference names in one comma-separated word.\nIf omitted: All reference sequences in the input headers are eligible.\nConditions: Use names exactly as written in the alignment header. Use -E for individual regions.\nExample: Use regionB.",
          "taffish:cli": {
            "origin": "local",
            "short": "-e"
          }
        },
        {
          "id": "exclude_regions",
          "label": "Excluded genomic intervals",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "-E",
            "itemSeparator": ","
          },
          "doc": "Purpose: Mask intervals when building the background and calling peaks.\nValue: One or more BED files in zero-based, half-open coordinates.\nIf omitted: No BED mask is applied.\nConditions: Use simple staged path components (letters, digits, dot, slash, hyphen and underscore). Genrich splits the single list argument on comma and space, including inside a filename. Masked fragments may still appear in the interval BED; a called peak cannot bridge an excluded region.\nExample: Select mask.bed and mask2.bed.",
          "taffish:cli": {
            "origin": "local",
            "short": "-E"
          }
        },
        {
          "id": "mapq",
          "label": "Minimum mapping quality",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "-m"
          },
          "doc": "Purpose: Discard alignments below the specified SAM mapping quality.\nValue: A SAM MAPQ integer from 0 through 255.\nIf omitted: The minimum is 0.\nConditions: For multimapped reads the upstream guide recommends selection by alignment score with -s.\nExample: Use 10.",
          "taffish:cli": {
            "origin": "local",
            "short": "-m"
          }
        },
        {
          "id": "as_delta",
          "label": "Secondary-alignment score tolerance",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "-s"
          },
          "doc": "Purpose: Keep secondary alignments whose AS is within this distance of the best score.\nValue: A nonnegative score difference.\nIf omitted: Only alignments at the best score are retained (tolerance 0).\nConditions: Without AS tags scores are treated as equal. Genrich analyzes at most ten retained alignments per read or fragment.\nExample: Use 2.",
          "taffish:cli": {
            "origin": "local",
            "short": "-s"
          }
        },
        {
          "id": "keep_unpaired",
          "label": "Keep unpaired alignments",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "-y"
          },
          "doc": "Purpose: Include unpaired reads at their aligned lengths.\nValue: A switch.\nIf omitted: Only properly paired fragments are used unless -w or -x also enables unpaired reads.\nConditions: For fixed or average-length extension use its own option. In ATAC mode lengths come from the cut-site window.\nExample: Enable -y.",
          "taffish:cli": {
            "origin": "local",
            "short": "-y"
          }
        },
        {
          "id": "extend_length",
          "label": "Fixed unpaired fragment length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "-w"
          },
          "doc": "Purpose: Include unpaired alignments and extend from their five-prime ends to this length.\nValue: A positive number of base pairs.\nIf omitted: No fixed unpaired extension is requested.\nConditions: Average-length extension takes precedence when -x is present. In ATAC mode the cut-site width sets the intervals.\nExample: Use 90.",
          "taffish:cli": {
            "origin": "local",
            "short": "-w"
          }
        },
        {
          "id": "extend_mean",
          "label": "Mean paired-fragment length",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "-x"
          },
          "doc": "Purpose: Extend unpaired alignments using the mean length of analyzed properly paired fragments.\nValue: A switch.\nIf omitted: No mean-length extension is requested.\nConditions: The dataset must contain usable properly paired fragments to estimate a length. ATAC uses cut-site intervals.\nExample: Enable -x on sample.sam.",
          "taffish:cli": {
            "origin": "local",
            "short": "-x"
          }
        },
        {
          "id": "atac",
          "label": "ATAC cut-site mode",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "-j"
          },
          "doc": "Purpose: Build pileups from intervals centered on the fragment ends.\nValue: A switch.\nIf omitted: Genrich analyzes fragment pileups.\nConditions: By default the five-prime site moves +5 bp on the forward strand and -5 bp on the reverse strand. -D disables this adjustment.\nExample: Enable -j.",
          "taffish:cli": {
            "origin": "local",
            "short": "-j"
          }
        },
        {
          "id": "cut_width",
          "label": "Cut-site interval width",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "-d"
          },
          "doc": "Purpose: Set the width of each analyzed ATAC interval around its cut site.\nValue: A positive number of base pairs.\nIf omitted: ATAC cut sites have a 100 bp interval.\nConditions: Select ATAC mode to use a cut-site width.\nExample: Use 31 bp with -j.",
          "taffish:cli": {
            "origin": "local",
            "short": "-d"
          }
        },
        {
          "id": "no_shift",
          "label": "Use unshifted cut sites",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "-D"
          },
          "doc": "Purpose: Disable the Tn5 cut-site adjustment.\nValue: A switch.\nIf omitted: ATAC applies the strand-specific five-base adjustment.\nConditions: Select ATAC mode for this switch.\nExample: Enable -D with -j.",
          "taffish:cli": {
            "origin": "local",
            "short": "-D"
          }
        },
        {
          "id": "pvalue",
          "label": "Maximum p-value",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "-p"
          },
          "doc": "Purpose: Select intervals by their unadjusted p-values when calling peaks.\nValue: A probability greater than zero and at most one.\nIf omitted: If neither cutoff is selected the program uses p=0.01.\nConditions: Choose one of -p and -q in this form. In the raw CLI either flag updates the same cutoff, and any -q selects q-based calling.\nExample: Use 0.01.",
          "taffish:cli": {
            "origin": "local",
            "short": "-p"
          }
        },
        {
          "id": "qvalue",
          "label": "Maximum q-value",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "-q"
          },
          "doc": "Purpose: Compute Benjamini-Hochberg adjusted values and apply the chosen FDR cutoff.\nValue: A probability greater than zero and at most one.\nIf omitted: No q-values are computed from alignments. Recall defaults to p-based calling.\nConditions: Saved-log recall needs a -log(q) column produced by the original run. Select one cutoff in this form.\nExample: Use 0.05.",
          "taffish:cli": {
            "origin": "local",
            "short": "-q"
          }
        },
        {
          "id": "area",
          "label": "Minimum peak AUC",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "-a"
          },
          "doc": "Purpose: Require a minimum integrated excess significance for each candidate peak.\nValue: A nonnegative area under the curve.\nIf omitted: The minimum AUC is 200.\nConditions: The threshold combines with the selected p/q cutoff and minimum length. An empty peak set is a valid result.\nExample: Use 5.",
          "taffish:cli": {
            "origin": "local",
            "short": "-a"
          }
        },
        {
          "id": "length",
          "label": "Minimum peak length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "-l"
          },
          "doc": "Purpose: Filter candidate peaks by span.\nValue: A nonnegative integer in base pairs.\nIf omitted: The minimum length is 0.\nConditions: Genrich reports an end-exclusive interval; its length is end minus start.\nExample: Use 10.",
          "taffish:cli": {
            "origin": "local",
            "short": "-l"
          }
        },
        {
          "id": "gap",
          "label": "Maximum gap",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "-g"
          },
          "doc": "Purpose: Join significant intervals separated by at most this many bases.\nValue: An integer distance in base pairs. Use a nonnegative distance for ordinary gap joining.\nIf omitted: The default distance is 100 bp.\nConditions: A larger gap can merge nearby significant regions. Mask boundaries remain effective.\nExample: Use 20.",
          "taffish:cli": {
            "origin": "local",
            "short": "-g"
          }
        },
        {
          "id": "genome_length",
          "label": "Effective genome length",
          "type": [
            "null",
            "long"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "-L"
          },
          "doc": "Purpose: Supply the effective number of bases for background and multiple-testing calculations.\nValue: A positive length in base pairs, or 0 for the native automatic calculation.\nIf omitted: Genrich estimates length from retained references and excluded intervals.\nConditions: Set the size for the data analyzed. Direct calls use it to scale statistics. Saved-log recall retains the p/q values in the input log. Read the length printed with -v. The unsigned native field can accept misleading negative input.\nExample: Use 5000 for the toy alignment example, or 0 to inspect automatic sizing.",
          "taffish:cli": {
            "origin": "local",
            "short": "-L"
          }
        },
        {
          "id": "gzip",
          "label": "Compress outputs",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "-z"
          },
          "doc": "Purpose: Write native file products, including a selected stdout product, as gzip data.\nValue: A switch.\nIf omitted: Output bytes are plain even when a requested name ends in .gz.\nConditions: Genrich adds .gz to each named product unless already present. Diagnostic stderr remains text.\nExample: Enable -z.",
          "taffish:cli": {
            "origin": "local",
            "short": "-z"
          }
        },
        {
          "id": "trust_order",
          "label": "Accept a different sort declaration",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "-S"
          },
          "doc": "Purpose: Skip the native sort-order header check on an already query-name-grouped alignment.\nValue: A switch.\nIf omitted: The query-name header declaration is checked.\nConditions: Verify actual grouping before selecting this. Genrich does not sort records.\nExample: Select -S for ordered.sam with a different header declaration.",
          "taffish:cli": {
            "origin": "local",
            "short": "-S"
          }
        },
        {
          "id": "verbose",
          "label": "Report counts and status",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "-v"
          },
          "doc": "Purpose: Send sample counts, filtering totals and calling diagnostics to stderr.\nValue: A switch; --verbose is an alias.\nIf omitted: Progress messages are suppressed; errors still go to stderr.\nConditions: Read stderr and the output files separately, including the peak count when applicable.\nExample: Enable -v.",
          "taffish:cli": {
            "origin": "local",
            "short": "-v",
            "long": "--verbose"
          }
        },
        {
          "id": "stream",
          "label": "Finite standard input",
          "type": "File",
          "taffish:inputRole": "input-path-or-stdin",
          "doc": "Purpose: Send input bytes to the native standard-input selector.\nValue: An uncompressed query-name-grouped SAM file with sequence lengths in its header.\nIf omitted: This task requires one finite stream.\nConditions: Use a named input form for compressed data.\nExample: Use sample.sam."
        }
      ],
      "stdout": ".genrich.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the named products in the working directory. Ordinary successful file-output runs leave standard output empty.",
          "outputBinding": {
            "glob": ".genrich.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Diagnostic stream",
          "type": "File",
          "doc": "Read standard error for format errors and, with -v, per-sample alignment counts, thresholds and peak counts. A failure may leave an empty or partial product.",
          "outputBinding": {
            "glob": ".genrich.stderr"
          }
        },
        {
          "id": "native_files",
          "label": "Named Genrich products",
          "doc": "Files written under the distinct non-hidden output basenames. Gzip mode adds .gz when needed. Open each product according to its requested output option.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": "[!.]*"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Redirect the complete bytes of one uncompressed query-name-grouped SAM file with sequence lengths in its header."
        },
        "stdout": {
          "role": "data",
          "doc": "Read the named products in the working directory. Ordinary successful file-output runs leave standard output empty."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read standard error for format errors and, with -v, per-sample alignment counts, thresholds and peak counts. A failure may leave an empty or partial product."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "Interior missing controls use the native literal null in the comma list. This File array accepts consecutive actual control files; missing trailing controls use uniform background."
        ],
        "missingOutputs": [],
        "basis": "Tagged launcher, fixed native source and local offline runs with named and streamed products."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf"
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
                "input": "controls"
              },
              {
                "input": "peaks"
              },
              {
                "input": "statistics"
              },
              {
                "input": "pileups"
              },
              {
                "input": "intervals"
              },
              {
                "input": "duplicates_file"
              },
              {
                "input": "remove_duplicates"
              },
              {
                "input": "exclude_names"
              },
              {
                "input": "exclude_regions"
              },
              {
                "input": "mapq"
              },
              {
                "input": "as_delta"
              },
              {
                "input": "keep_unpaired"
              },
              {
                "input": "extend_length"
              },
              {
                "input": "extend_mean"
              },
              {
                "input": "atac"
              },
              {
                "input": "cut_width"
              },
              {
                "input": "no_shift"
              },
              {
                "input": "pvalue"
              },
              {
                "input": "qvalue"
              },
              {
                "input": "area"
              },
              {
                "input": "length"
              },
              {
                "input": "gap"
              },
              {
                "input": "genome_length"
              },
              {
                "input": "gzip"
              },
              {
                "input": "trust_order"
              },
              {
                "input": "verbose"
              },
              {
                "input": "stream"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "nonnegative-as_delta",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "as_delta"
              },
              "value": 0
            },
            "doc": "Genrich requires a nonnegative value for -s.",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "as_delta"
              }
            }
          },
          {
            "key": "nonnegative-area",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "area"
              },
              "value": 0
            },
            "doc": "Genrich requires a nonnegative value for -a.",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "area"
              }
            }
          },
          {
            "key": "nonnegative-length",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "length"
              },
              "value": 0
            },
            "doc": "Genrich requires a nonnegative value for -l.",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "length"
              }
            }
          },
          {
            "key": "probability-pvalue",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "gt",
                  "ref": {
                    "input": "pvalue"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "pvalue"
                  },
                  "value": 1
                }
              ]
            },
            "doc": "The effective significance cutoff is in (0,1].",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "pvalue"
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "qvalue"
                    }
                  }
                }
              ]
            }
          },
          {
            "key": "probability-qvalue",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "gt",
                  "ref": {
                    "input": "qvalue"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "qvalue"
                  },
                  "value": 1
                }
              ]
            },
            "doc": "The effective significance cutoff is in (0,1].",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "qvalue"
              }
            }
          },
          {
            "key": "atac-width",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "cut_width"
              },
              "value": 0
            },
            "doc": "An active ATAC window must have a positive width.",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "cut_width"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "atac"
                  },
                  "value": true
                }
              ]
            }
          },
          {
            "key": "extension-length",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "extend_length"
              },
              "value": 0
            },
            "doc": "Fixed extension is positive unless average extension supersedes it.",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "extend_length"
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
                          "input": "extend_mean"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "extend_mean"
                        },
                        "value": true
                      }
                    ]
                  }
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "stream",
            "label": "Analyze streamed alignments",
            "doc": "Redirect the complete SAM and write peaks to a named file.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Redirect the selected finite, uncompressed query-name-grouped SAM file."
            },
            "inputs": [
              {
                "input": "stream"
              },
              {
                "input": "peaks"
              },
              {
                "input": "controls"
              },
              {
                "input": "pvalue"
              },
              {
                "input": "area"
              },
              {
                "input": "verbose"
              },
              {
                "input": "statistics"
              },
              {
                "input": "pileups"
              },
              {
                "input": "intervals"
              },
              {
                "input": "duplicates_file"
              },
              {
                "input": "remove_duplicates"
              },
              {
                "input": "exclude_names"
              },
              {
                "input": "exclude_regions"
              },
              {
                "input": "mapq"
              },
              {
                "input": "as_delta"
              },
              {
                "input": "keep_unpaired"
              },
              {
                "input": "extend_length"
              },
              {
                "input": "extend_mean"
              },
              {
                "input": "atac"
              },
              {
                "input": "cut_width"
              },
              {
                "input": "no_shift"
              },
              {
                "input": "qvalue"
              },
              {
                "input": "length"
              },
              {
                "input": "gap"
              },
              {
                "input": "genome_length"
              },
              {
                "input": "gzip"
              },
              {
                "input": "trust_order"
              }
            ],
            "common": [
              {
                "input": "stream"
              },
              {
                "input": "peaks"
              },
              {
                "input": "controls"
              },
              {
                "input": "pvalue"
              },
              {
                "input": "area"
              },
              {
                "input": "verbose"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Redirect the complete SAM and write peaks to a named file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "sample.sam"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream"
                    },
                    "value": {
                      "class": "File",
                      "location": "sample.sam"
                    }
                  },
                  {
                    "ref": {
                      "input": "peaks"
                    },
                    "value": "stream.narrowPeak"
                  },
                  {
                    "ref": {
                      "input": "controls"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "control.sam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "pvalue"
                    },
                    "value": 0.1
                  },
                  {
                    "ref": {
                      "input": "area"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": true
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
                        "input": "peaks"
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
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products",
              "read-peaks",
              "read-statistics",
              "read-pileups",
              "read-intervals",
              "read-duplicates_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the named products in the working directory. Ordinary successful file-output runs leave standard output empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read standard error for format errors and, with -v, per-sample alignment counts, thresholds and peak counts. A failure may leave an empty or partial product.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Named output files",
            "doc": "Files written under the distinct non-hidden output basenames. Gzip mode adds .gz when needed. Open each product according to its requested output option.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "output": "native_files"
          },
          {
            "key": "read-peaks",
            "label": "Peak intervals",
            "doc": "Ten-column narrowPeak: reference, zero-based start, exclusive end, peak identifier, capped score (1000 times AUC/width, rounded, maximum 1000), strand placeholder, AUC, summit -log10(p), summit -log10(q) or -1, and zero-based summit offset. Zero rows can be a successful result.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "peaks"
              }
            },
            "pathFrom": {
              "input": "peaks"
            }
          },
          {
            "key": "read-statistics",
            "label": "Interval statistics",
            "doc": "The -f header identifies each column. A single replicate has experimental and control pileups and -log(p); multiple replicates have separate -log(p) columns and a combined value. -q adds -log(q). Calls can add a significance field. -X omits that field. Keep the header for -P replay.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "statistics"
              }
            },
            "pathFrom": {
              "input": "statistics"
            }
          },
          {
            "key": "read-pileups",
            "label": "Per-replicate pileups",
            "doc": "Read the filename-marked blocks and tabulated experimental, control and p-value columns for each replicate.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "pileups"
              }
            },
            "pathFrom": {
              "input": "pileups"
            }
          },
          {
            "key": "read-intervals",
            "label": "Analyzed BED intervals",
            "doc": "Read BED4 with the reference, start, exclusive end and the read/alignment-count/sample label.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "intervals"
              }
            },
            "pathFrom": {
              "input": "intervals"
            }
          },
          {
            "key": "read-duplicates_file",
            "label": "PCR duplicate details",
            "doc": "With -r, inspect the log of paired and unpaired duplicate reads. It can be empty.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "duplicates_file"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "remove_duplicates"
                  },
                  "value": true
                }
              ]
            },
            "pathFrom": {
              "input": "duplicates_file"
            }
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "partial",
          "results": "complete",
          "basis": "Result names, output headers, empty peaks, compression and diagnostic streams were checked on the fixed image. File contents and actual query-name grouping are runtime conditions."
        }
      },
      "stderr": ".genrich.stderr",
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
      "id": "#stdout-peaks",
      "class": "CommandLineTool",
      "label": "Stream peaks from named alignments",
      "doc": "Collect narrowPeak bytes on stdout and optional diagnostics or named auxiliary files.",
      "baseCommand": [
        "taf-genrich",
        "Genrich",
        "-o",
        "-"
      ],
      "inputs": [
        {
          "id": "experiments",
          "label": "Experimental alignments",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "-t",
            "itemSeparator": ","
          },
          "doc": "Purpose: Read one or more independent experimental replicates in the given order.\nValue: One named SAM, gzip SAM or BAM file per replicate. Group records by query name and include sequence names and lengths in the header.\nIf omitted: Alignment analysis needs at least one experiment.\nConditions: The native program checks the query-name sort declaration unless -S is set. Use simple staged path components (letters, digits, dot, slash, hyphen and underscore). Genrich splits the single list argument on comma and space, including inside a filename.\nExample: Select sample.sam, or sample.sam followed by replicate.sam.",
          "taffish:cli": {
            "origin": "local",
            "short": "-t"
          }
        },
        {
          "id": "controls",
          "label": "Matched controls",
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
            "prefix": "-c",
            "itemSeparator": ","
          },
          "doc": "Purpose: Estimate background using a matched control at the same replicate position.\nValue: SAM, gzip SAM or BAM files in experimental replicate order.\nIf omitted: The program uses a uniform background for each replicate lacking a control.\nConditions: Use simple staged path components (letters, digits, dot, slash, hyphen and underscore). Genrich splits the single list argument on comma and space, including inside a filename. Trailing missing controls use uniform background. An interior missing control requires the manual literal null in the native comma list. Extra controls are ignored.\nExample: Select control.sam for the first replicate.",
          "taffish:cli": {
            "origin": "local",
            "short": "-c"
          }
        },
        {
          "id": "statistics",
          "label": "Statistics log filename",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 4,
            "prefix": "-f",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write interval p-values and optionally q-values for later inspection or a new peak call.\nValue: A relative basename for the native tab-separated statistics log with its header.\nIf omitted: No statistics log is written.\nConditions: Choose a fresh, non-hidden relative basename in the working directory, distinct from all other outputs. Use a stdout task for a stream. With -z the program adds .gz unless the name already ends in .gz. Supply -q during this run if later calls need q-values.\nExample: Use stats.log.",
          "taffish:cli": {
            "origin": "local",
            "short": "-f"
          }
        },
        {
          "id": "pileups",
          "label": "Per-replicate pileups",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 5,
            "prefix": "-k",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Save a separate block of experimental and background pileups and significance for each replicate.\nValue: A relative output basename.\nIf omitted: No per-replicate pileup file is written.\nConditions: Choose a fresh, non-hidden relative basename in the working directory, distinct from all other outputs. Use a stdout task for a stream. With -z the program adds .gz unless the name already ends in .gz. Recall from a saved log uses -f output as input.\nExample: Use pile.log.",
          "taffish:cli": {
            "origin": "local",
            "short": "-k"
          }
        },
        {
          "id": "intervals",
          "label": "Analyzed intervals",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 6,
            "prefix": "-b",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Record the actual reads, fragments or cut-site intervals used in the pileup.\nValue: A relative basename for an unsorted BED4 file.\nIf omitted: No BED intervals are written.\nConditions: Choose a fresh, non-hidden relative basename in the working directory, distinct from all other outputs. Use a stdout task for a stream. With -z the program adds .gz unless the name already ends in .gz. The fourth field identifies the read, alignment count, experiment/control and zero-based sample number.\nExample: Use intervals.bed.",
          "taffish:cli": {
            "origin": "local",
            "short": "-b"
          }
        },
        {
          "id": "duplicates_file",
          "label": "PCR duplicate log",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 7,
            "prefix": "-R",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Record the reads and alignments classified as PCR duplicates.\nValue: A relative output basename.\nIf omitted: Duplicate removal can run without writing its log.\nConditions: Choose a fresh, non-hidden relative basename in the working directory, distinct from all other outputs. Use a stdout task for a stream. With -z the program adds .gz unless the name already ends in .gz. Enable -r to produce this file.\nExample: Use duplicates.txt with -r.",
          "taffish:cli": {
            "origin": "local",
            "short": "-R"
          }
        },
        {
          "id": "remove_duplicates",
          "label": "Remove PCR duplicates",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "-r"
          },
          "doc": "Purpose: Identify and discard PCR duplicates before computing pileups.\nValue: A switch.\nIf omitted: Alignments are kept regardless of duplicate classification.\nConditions: Use -R to inspect the records Genrich classified as duplicates.\nExample: Enable -r.",
          "taffish:cli": {
            "origin": "local",
            "short": "-r"
          }
        },
        {
          "id": "exclude_names",
          "label": "Excluded reference names",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "-e",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Exclude whole named reference sequences from peak calling and genome-length accounting.\nValue: Reference names in one comma-separated word.\nIf omitted: All reference sequences in the input headers are eligible.\nConditions: Use names exactly as written in the alignment header. Use -E for individual regions.\nExample: Use regionB.",
          "taffish:cli": {
            "origin": "local",
            "short": "-e"
          }
        },
        {
          "id": "exclude_regions",
          "label": "Excluded genomic intervals",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "-E",
            "itemSeparator": ","
          },
          "doc": "Purpose: Mask intervals when building the background and calling peaks.\nValue: One or more BED files in zero-based, half-open coordinates.\nIf omitted: No BED mask is applied.\nConditions: Use simple staged path components (letters, digits, dot, slash, hyphen and underscore). Genrich splits the single list argument on comma and space, including inside a filename. Masked fragments may still appear in the interval BED; a called peak cannot bridge an excluded region.\nExample: Select mask.bed and mask2.bed.",
          "taffish:cli": {
            "origin": "local",
            "short": "-E"
          }
        },
        {
          "id": "mapq",
          "label": "Minimum mapping quality",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "-m"
          },
          "doc": "Purpose: Discard alignments below the specified SAM mapping quality.\nValue: A SAM MAPQ integer from 0 through 255.\nIf omitted: The minimum is 0.\nConditions: For multimapped reads the upstream guide recommends selection by alignment score with -s.\nExample: Use 10.",
          "taffish:cli": {
            "origin": "local",
            "short": "-m"
          }
        },
        {
          "id": "as_delta",
          "label": "Secondary-alignment score tolerance",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "-s"
          },
          "doc": "Purpose: Keep secondary alignments whose AS is within this distance of the best score.\nValue: A nonnegative score difference.\nIf omitted: Only alignments at the best score are retained (tolerance 0).\nConditions: Without AS tags scores are treated as equal. Genrich analyzes at most ten retained alignments per read or fragment.\nExample: Use 2.",
          "taffish:cli": {
            "origin": "local",
            "short": "-s"
          }
        },
        {
          "id": "keep_unpaired",
          "label": "Keep unpaired alignments",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "-y"
          },
          "doc": "Purpose: Include unpaired reads at their aligned lengths.\nValue: A switch.\nIf omitted: Only properly paired fragments are used unless -w or -x also enables unpaired reads.\nConditions: For fixed or average-length extension use its own option. In ATAC mode lengths come from the cut-site window.\nExample: Enable -y.",
          "taffish:cli": {
            "origin": "local",
            "short": "-y"
          }
        },
        {
          "id": "extend_length",
          "label": "Fixed unpaired fragment length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "-w"
          },
          "doc": "Purpose: Include unpaired alignments and extend from their five-prime ends to this length.\nValue: A positive number of base pairs.\nIf omitted: No fixed unpaired extension is requested.\nConditions: Average-length extension takes precedence when -x is present. In ATAC mode the cut-site width sets the intervals.\nExample: Use 90.",
          "taffish:cli": {
            "origin": "local",
            "short": "-w"
          }
        },
        {
          "id": "extend_mean",
          "label": "Mean paired-fragment length",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "-x"
          },
          "doc": "Purpose: Extend unpaired alignments using the mean length of analyzed properly paired fragments.\nValue: A switch.\nIf omitted: No mean-length extension is requested.\nConditions: The dataset must contain usable properly paired fragments to estimate a length. ATAC uses cut-site intervals.\nExample: Enable -x on sample.sam.",
          "taffish:cli": {
            "origin": "local",
            "short": "-x"
          }
        },
        {
          "id": "atac",
          "label": "ATAC cut-site mode",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "-j"
          },
          "doc": "Purpose: Build pileups from intervals centered on the fragment ends.\nValue: A switch.\nIf omitted: Genrich analyzes fragment pileups.\nConditions: By default the five-prime site moves +5 bp on the forward strand and -5 bp on the reverse strand. -D disables this adjustment.\nExample: Enable -j.",
          "taffish:cli": {
            "origin": "local",
            "short": "-j"
          }
        },
        {
          "id": "cut_width",
          "label": "Cut-site interval width",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "-d"
          },
          "doc": "Purpose: Set the width of each analyzed ATAC interval around its cut site.\nValue: A positive number of base pairs.\nIf omitted: ATAC cut sites have a 100 bp interval.\nConditions: Select ATAC mode to use a cut-site width.\nExample: Use 31 bp with -j.",
          "taffish:cli": {
            "origin": "local",
            "short": "-d"
          }
        },
        {
          "id": "no_shift",
          "label": "Use unshifted cut sites",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "-D"
          },
          "doc": "Purpose: Disable the Tn5 cut-site adjustment.\nValue: A switch.\nIf omitted: ATAC applies the strand-specific five-base adjustment.\nConditions: Select ATAC mode for this switch.\nExample: Enable -D with -j.",
          "taffish:cli": {
            "origin": "local",
            "short": "-D"
          }
        },
        {
          "id": "pvalue",
          "label": "Maximum p-value",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "-p"
          },
          "doc": "Purpose: Select intervals by their unadjusted p-values when calling peaks.\nValue: A probability greater than zero and at most one.\nIf omitted: If neither cutoff is selected the program uses p=0.01.\nConditions: Choose one of -p and -q in this form. In the raw CLI either flag updates the same cutoff, and any -q selects q-based calling.\nExample: Use 0.01.",
          "taffish:cli": {
            "origin": "local",
            "short": "-p"
          }
        },
        {
          "id": "qvalue",
          "label": "Maximum q-value",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "-q"
          },
          "doc": "Purpose: Compute Benjamini-Hochberg adjusted values and apply the chosen FDR cutoff.\nValue: A probability greater than zero and at most one.\nIf omitted: No q-values are computed from alignments. Recall defaults to p-based calling.\nConditions: Saved-log recall needs a -log(q) column produced by the original run. Select one cutoff in this form.\nExample: Use 0.05.",
          "taffish:cli": {
            "origin": "local",
            "short": "-q"
          }
        },
        {
          "id": "area",
          "label": "Minimum peak AUC",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "-a"
          },
          "doc": "Purpose: Require a minimum integrated excess significance for each candidate peak.\nValue: A nonnegative area under the curve.\nIf omitted: The minimum AUC is 200.\nConditions: The threshold combines with the selected p/q cutoff and minimum length. An empty peak set is a valid result.\nExample: Use 5.",
          "taffish:cli": {
            "origin": "local",
            "short": "-a"
          }
        },
        {
          "id": "length",
          "label": "Minimum peak length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "-l"
          },
          "doc": "Purpose: Filter candidate peaks by span.\nValue: A nonnegative integer in base pairs.\nIf omitted: The minimum length is 0.\nConditions: Genrich reports an end-exclusive interval; its length is end minus start.\nExample: Use 10.",
          "taffish:cli": {
            "origin": "local",
            "short": "-l"
          }
        },
        {
          "id": "gap",
          "label": "Maximum gap",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "-g"
          },
          "doc": "Purpose: Join significant intervals separated by at most this many bases.\nValue: An integer distance in base pairs. Use a nonnegative distance for ordinary gap joining.\nIf omitted: The default distance is 100 bp.\nConditions: A larger gap can merge nearby significant regions. Mask boundaries remain effective.\nExample: Use 20.",
          "taffish:cli": {
            "origin": "local",
            "short": "-g"
          }
        },
        {
          "id": "genome_length",
          "label": "Effective genome length",
          "type": [
            "null",
            "long"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "-L"
          },
          "doc": "Purpose: Supply the effective number of bases for background and multiple-testing calculations.\nValue: A positive length in base pairs, or 0 for the native automatic calculation.\nIf omitted: Genrich estimates length from retained references and excluded intervals.\nConditions: Set the size for the data analyzed. Direct calls use it to scale statistics. Saved-log recall retains the p/q values in the input log. Read the length printed with -v. The unsigned native field can accept misleading negative input.\nExample: Use 5000 for the toy alignment example, or 0 to inspect automatic sizing.",
          "taffish:cli": {
            "origin": "local",
            "short": "-L"
          }
        },
        {
          "id": "gzip",
          "label": "Compress outputs",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "-z"
          },
          "doc": "Purpose: Write native file products, including a selected stdout product, as gzip data.\nValue: A switch.\nIf omitted: Output bytes are plain even when a requested name ends in .gz.\nConditions: Genrich adds .gz to each named product unless already present. Diagnostic stderr remains text.\nExample: Enable -z.",
          "taffish:cli": {
            "origin": "local",
            "short": "-z"
          }
        },
        {
          "id": "trust_order",
          "label": "Accept a different sort declaration",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "-S"
          },
          "doc": "Purpose: Skip the native sort-order header check on an already query-name-grouped alignment.\nValue: A switch.\nIf omitted: The query-name header declaration is checked.\nConditions: Verify actual grouping before selecting this. Genrich does not sort records.\nExample: Select -S for ordered.sam with a different header declaration.",
          "taffish:cli": {
            "origin": "local",
            "short": "-S"
          }
        },
        {
          "id": "verbose",
          "label": "Report counts and status",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "-v"
          },
          "doc": "Purpose: Send sample counts, filtering totals and calling diagnostics to stderr.\nValue: A switch; --verbose is an alias.\nIf omitted: Progress messages are suppressed; errors still go to stderr.\nConditions: Read stderr and the output files separately, including the peak count when applicable.\nExample: Enable -v.",
          "taffish:cli": {
            "origin": "local",
            "short": "-v",
            "long": "--verbose"
          }
        }
      ],
      "stdout": ".genrich.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Inspect gzip or plain narrowPeak on standard output. Ten-column narrowPeak: reference, zero-based start, exclusive end, peak identifier, capped score (1000 times AUC/width, rounded, maximum 1000), strand placeholder, AUC, summit -log10(p), summit -log10(q) or -1, and zero-based summit offset. Zero rows can be a successful result.",
          "outputBinding": {
            "glob": ".genrich.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Diagnostic stream",
          "type": "File",
          "doc": "Read standard error for format errors and, with -v, per-sample alignment counts, thresholds and peak counts. A failure may leave an empty or partial product.",
          "outputBinding": {
            "glob": ".genrich.stderr"
          }
        },
        {
          "id": "native_files",
          "label": "Named Genrich products",
          "doc": "Files written under the distinct non-hidden output basenames. Gzip mode adds .gz when needed. Open each product according to its requested output option.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": "[!.]*"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused for named files and queries."
        },
        "stdout": {
          "role": "data",
          "doc": "Inspect gzip or plain narrowPeak on standard output. Ten-column narrowPeak: reference, zero-based start, exclusive end, peak identifier, capped score (1000 times AUC/width, rounded, maximum 1000), strand placeholder, AUC, summit -log10(p), summit -log10(q) or -1, and zero-based summit offset. Zero rows can be a successful result."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read standard error for format errors and, with -v, per-sample alignment counts, thresholds and peak counts. A failure may leave an empty or partial product."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "Interior missing controls use the native literal null in the comma list. This File array accepts consecutive actual control files; missing trailing controls use uniform background."
        ],
        "missingOutputs": [],
        "basis": "Tagged launcher, fixed native source and local offline runs with named and streamed products."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf"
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
                "input": "experiments"
              },
              {
                "input": "controls"
              },
              {
                "input": "statistics"
              },
              {
                "input": "pileups"
              },
              {
                "input": "intervals"
              },
              {
                "input": "duplicates_file"
              },
              {
                "input": "remove_duplicates"
              },
              {
                "input": "exclude_names"
              },
              {
                "input": "exclude_regions"
              },
              {
                "input": "mapq"
              },
              {
                "input": "as_delta"
              },
              {
                "input": "keep_unpaired"
              },
              {
                "input": "extend_length"
              },
              {
                "input": "extend_mean"
              },
              {
                "input": "atac"
              },
              {
                "input": "cut_width"
              },
              {
                "input": "no_shift"
              },
              {
                "input": "pvalue"
              },
              {
                "input": "qvalue"
              },
              {
                "input": "area"
              },
              {
                "input": "length"
              },
              {
                "input": "gap"
              },
              {
                "input": "genome_length"
              },
              {
                "input": "gzip"
              },
              {
                "input": "trust_order"
              },
              {
                "input": "verbose"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "experimental-files",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "experiments"
              },
              "min": 1
            },
            "doc": "Select at least one experimental alignment file.",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ]
          },
          {
            "key": "nonnegative-as_delta",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "as_delta"
              },
              "value": 0
            },
            "doc": "Genrich requires a nonnegative value for -s.",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "as_delta"
              }
            }
          },
          {
            "key": "nonnegative-area",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "area"
              },
              "value": 0
            },
            "doc": "Genrich requires a nonnegative value for -a.",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "area"
              }
            }
          },
          {
            "key": "nonnegative-length",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "length"
              },
              "value": 0
            },
            "doc": "Genrich requires a nonnegative value for -l.",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "length"
              }
            }
          },
          {
            "key": "probability-pvalue",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "gt",
                  "ref": {
                    "input": "pvalue"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "pvalue"
                  },
                  "value": 1
                }
              ]
            },
            "doc": "The effective significance cutoff is in (0,1].",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "pvalue"
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "qvalue"
                    }
                  }
                }
              ]
            }
          },
          {
            "key": "probability-qvalue",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "gt",
                  "ref": {
                    "input": "qvalue"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "qvalue"
                  },
                  "value": 1
                }
              ]
            },
            "doc": "The effective significance cutoff is in (0,1].",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "qvalue"
              }
            }
          },
          {
            "key": "atac-width",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "cut_width"
              },
              "value": 0
            },
            "doc": "An active ATAC window must have a positive width.",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "cut_width"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "atac"
                  },
                  "value": true
                }
              ]
            }
          },
          {
            "key": "extension-length",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "extend_length"
              },
              "value": 0
            },
            "doc": "Fixed extension is positive unless average extension supersedes it.",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "extend_length"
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
                          "input": "extend_mean"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "extend_mean"
                        },
                        "value": true
                      }
                    ]
                  }
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "capture",
            "label": "Capture narrowPeak on stdout",
            "doc": "Use matched controls and read the ten-column peak stream.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "experiments"
              },
              {
                "input": "controls"
              },
              {
                "input": "qvalue"
              },
              {
                "input": "area"
              },
              {
                "input": "verbose"
              },
              {
                "input": "statistics"
              },
              {
                "input": "pileups"
              },
              {
                "input": "intervals"
              },
              {
                "input": "duplicates_file"
              },
              {
                "input": "remove_duplicates"
              },
              {
                "input": "exclude_names"
              },
              {
                "input": "exclude_regions"
              },
              {
                "input": "mapq"
              },
              {
                "input": "as_delta"
              },
              {
                "input": "keep_unpaired"
              },
              {
                "input": "extend_length"
              },
              {
                "input": "extend_mean"
              },
              {
                "input": "atac"
              },
              {
                "input": "cut_width"
              },
              {
                "input": "no_shift"
              },
              {
                "input": "pvalue"
              },
              {
                "input": "length"
              },
              {
                "input": "gap"
              },
              {
                "input": "genome_length"
              },
              {
                "input": "gzip"
              },
              {
                "input": "trust_order"
              }
            ],
            "common": [
              {
                "input": "experiments"
              },
              {
                "input": "controls"
              },
              {
                "input": "qvalue"
              },
              {
                "input": "area"
              },
              {
                "input": "verbose"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use matched controls and read the ten-column peak stream.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "experiments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample.sam"
                      },
                      {
                        "class": "File",
                        "location": "replicate.sam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "controls"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "control.sam"
                      },
                      {
                        "class": "File",
                        "location": "control.sam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "qvalue"
                    },
                    "value": 0.05
                  },
                  {
                    "ref": {
                      "input": "area"
                    },
                    "value": 5
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "gzip",
                "doc": "Read the gzip-compressed peak stream.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "experiments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample.sam"
                      },
                      {
                        "class": "File",
                        "location": "replicate.sam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "controls"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "control.sam"
                      },
                      {
                        "class": "File",
                        "location": "control.sam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "qvalue"
                    },
                    "value": 0.05
                  },
                  {
                    "ref": {
                      "input": "area"
                    },
                    "value": 5
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "gzip"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-capture",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "experiments"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products",
              "read-statistics",
              "read-pileups",
              "read-intervals",
              "read-duplicates_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Ten-column narrowPeak: reference, zero-based start, exclusive end, peak identifier, capped score (1000 times AUC/width, rounded, maximum 1000), strand placeholder, AUC, summit -log10(p), summit -log10(q) or -1, and zero-based summit offset. Zero rows can be a successful result.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read standard error for format errors and, with -v, per-sample alignment counts, thresholds and peak counts. A failure may leave an empty or partial product.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Named output files",
            "doc": "Files written under the distinct non-hidden output basenames. Gzip mode adds .gz when needed. Open each product according to its requested output option.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "output": "native_files"
          },
          {
            "key": "read-statistics",
            "label": "Interval statistics",
            "doc": "The -f header identifies each column. A single replicate has experimental and control pileups and -log(p); multiple replicates have separate -log(p) columns and a combined value. -q adds -log(q). Calls can add a significance field. -X omits that field. Keep the header for -P replay.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "statistics"
              }
            },
            "pathFrom": {
              "input": "statistics"
            }
          },
          {
            "key": "read-pileups",
            "label": "Per-replicate pileups",
            "doc": "Read the filename-marked blocks and tabulated experimental, control and p-value columns for each replicate.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "pileups"
              }
            },
            "pathFrom": {
              "input": "pileups"
            }
          },
          {
            "key": "read-intervals",
            "label": "Analyzed BED intervals",
            "doc": "Read BED4 with the reference, start, exclusive end and the read/alignment-count/sample label.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "intervals"
              }
            },
            "pathFrom": {
              "input": "intervals"
            }
          },
          {
            "key": "read-duplicates_file",
            "label": "PCR duplicate details",
            "doc": "With -r, inspect the log of paired and unpaired duplicate reads. It can be empty.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "duplicates_file"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "remove_duplicates"
                  },
                  "value": true
                }
              ]
            },
            "pathFrom": {
              "input": "duplicates_file"
            }
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "partial",
          "results": "complete",
          "basis": "Result names, output headers, empty peaks, compression and diagnostic streams were checked on the fixed image. File contents and actual query-name grouping are runtime conditions."
        }
      },
      "stderr": ".genrich.stderr",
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
      "id": "#stdout-statistics",
      "class": "CommandLineTool",
      "label": "Stream interval statistics",
      "doc": "Skip peak calling and collect a reusable interval statistics log on stdout.",
      "baseCommand": [
        "taf-genrich",
        "Genrich",
        "-X",
        "-f",
        "-"
      ],
      "inputs": [
        {
          "id": "experiments",
          "label": "Experimental alignments",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "-t",
            "itemSeparator": ","
          },
          "doc": "Purpose: Read one or more independent experimental replicates in the given order.\nValue: One named SAM, gzip SAM or BAM file per replicate. Group records by query name and include sequence names and lengths in the header.\nIf omitted: Alignment analysis needs at least one experiment.\nConditions: The native program checks the query-name sort declaration unless -S is set. Use simple staged path components (letters, digits, dot, slash, hyphen and underscore). Genrich splits the single list argument on comma and space, including inside a filename.\nExample: Select sample.sam, or sample.sam followed by replicate.sam.",
          "taffish:cli": {
            "origin": "local",
            "short": "-t"
          }
        },
        {
          "id": "controls",
          "label": "Matched controls",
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
            "prefix": "-c",
            "itemSeparator": ","
          },
          "doc": "Purpose: Estimate background using a matched control at the same replicate position.\nValue: SAM, gzip SAM or BAM files in experimental replicate order.\nIf omitted: The program uses a uniform background for each replicate lacking a control.\nConditions: Use simple staged path components (letters, digits, dot, slash, hyphen and underscore). Genrich splits the single list argument on comma and space, including inside a filename. Trailing missing controls use uniform background. An interior missing control requires the manual literal null in the native comma list. Extra controls are ignored.\nExample: Select control.sam for the first replicate.",
          "taffish:cli": {
            "origin": "local",
            "short": "-c"
          }
        },
        {
          "id": "pileups",
          "label": "Per-replicate pileups",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 5,
            "prefix": "-k",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Save a separate block of experimental and background pileups and significance for each replicate.\nValue: A relative output basename.\nIf omitted: No per-replicate pileup file is written.\nConditions: Choose a fresh, non-hidden relative basename in the working directory, distinct from all other outputs. Use a stdout task for a stream. With -z the program adds .gz unless the name already ends in .gz. Recall from a saved log uses -f output as input.\nExample: Use pile.log.",
          "taffish:cli": {
            "origin": "local",
            "short": "-k"
          }
        },
        {
          "id": "intervals",
          "label": "Analyzed intervals",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 6,
            "prefix": "-b",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Record the actual reads, fragments or cut-site intervals used in the pileup.\nValue: A relative basename for an unsorted BED4 file.\nIf omitted: No BED intervals are written.\nConditions: Choose a fresh, non-hidden relative basename in the working directory, distinct from all other outputs. Use a stdout task for a stream. With -z the program adds .gz unless the name already ends in .gz. The fourth field identifies the read, alignment count, experiment/control and zero-based sample number.\nExample: Use intervals.bed.",
          "taffish:cli": {
            "origin": "local",
            "short": "-b"
          }
        },
        {
          "id": "duplicates_file",
          "label": "PCR duplicate log",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 7,
            "prefix": "-R",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Record the reads and alignments classified as PCR duplicates.\nValue: A relative output basename.\nIf omitted: Duplicate removal can run without writing its log.\nConditions: Choose a fresh, non-hidden relative basename in the working directory, distinct from all other outputs. Use a stdout task for a stream. With -z the program adds .gz unless the name already ends in .gz. Enable -r to produce this file.\nExample: Use duplicates.txt with -r.",
          "taffish:cli": {
            "origin": "local",
            "short": "-R"
          }
        },
        {
          "id": "remove_duplicates",
          "label": "Remove PCR duplicates",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "-r"
          },
          "doc": "Purpose: Identify and discard PCR duplicates before computing pileups.\nValue: A switch.\nIf omitted: Alignments are kept regardless of duplicate classification.\nConditions: Use -R to inspect the records Genrich classified as duplicates.\nExample: Enable -r.",
          "taffish:cli": {
            "origin": "local",
            "short": "-r"
          }
        },
        {
          "id": "exclude_names",
          "label": "Excluded reference names",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "-e",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Exclude whole named reference sequences from peak calling and genome-length accounting.\nValue: Reference names in one comma-separated word.\nIf omitted: All reference sequences in the input headers are eligible.\nConditions: Use names exactly as written in the alignment header. Use -E for individual regions.\nExample: Use regionB.",
          "taffish:cli": {
            "origin": "local",
            "short": "-e"
          }
        },
        {
          "id": "exclude_regions",
          "label": "Excluded genomic intervals",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "-E",
            "itemSeparator": ","
          },
          "doc": "Purpose: Mask intervals when building the background and calling peaks.\nValue: One or more BED files in zero-based, half-open coordinates.\nIf omitted: No BED mask is applied.\nConditions: Use simple staged path components (letters, digits, dot, slash, hyphen and underscore). Genrich splits the single list argument on comma and space, including inside a filename. Masked fragments may still appear in the interval BED; a called peak cannot bridge an excluded region.\nExample: Select mask.bed and mask2.bed.",
          "taffish:cli": {
            "origin": "local",
            "short": "-E"
          }
        },
        {
          "id": "mapq",
          "label": "Minimum mapping quality",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "-m"
          },
          "doc": "Purpose: Discard alignments below the specified SAM mapping quality.\nValue: A SAM MAPQ integer from 0 through 255.\nIf omitted: The minimum is 0.\nConditions: For multimapped reads the upstream guide recommends selection by alignment score with -s.\nExample: Use 10.",
          "taffish:cli": {
            "origin": "local",
            "short": "-m"
          }
        },
        {
          "id": "as_delta",
          "label": "Secondary-alignment score tolerance",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "-s"
          },
          "doc": "Purpose: Keep secondary alignments whose AS is within this distance of the best score.\nValue: A nonnegative score difference.\nIf omitted: Only alignments at the best score are retained (tolerance 0).\nConditions: Without AS tags scores are treated as equal. Genrich analyzes at most ten retained alignments per read or fragment.\nExample: Use 2.",
          "taffish:cli": {
            "origin": "local",
            "short": "-s"
          }
        },
        {
          "id": "keep_unpaired",
          "label": "Keep unpaired alignments",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "-y"
          },
          "doc": "Purpose: Include unpaired reads at their aligned lengths.\nValue: A switch.\nIf omitted: Only properly paired fragments are used unless -w or -x also enables unpaired reads.\nConditions: For fixed or average-length extension use its own option. In ATAC mode lengths come from the cut-site window.\nExample: Enable -y.",
          "taffish:cli": {
            "origin": "local",
            "short": "-y"
          }
        },
        {
          "id": "extend_length",
          "label": "Fixed unpaired fragment length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "-w"
          },
          "doc": "Purpose: Include unpaired alignments and extend from their five-prime ends to this length.\nValue: A positive number of base pairs.\nIf omitted: No fixed unpaired extension is requested.\nConditions: Average-length extension takes precedence when -x is present. In ATAC mode the cut-site width sets the intervals.\nExample: Use 90.",
          "taffish:cli": {
            "origin": "local",
            "short": "-w"
          }
        },
        {
          "id": "extend_mean",
          "label": "Mean paired-fragment length",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "-x"
          },
          "doc": "Purpose: Extend unpaired alignments using the mean length of analyzed properly paired fragments.\nValue: A switch.\nIf omitted: No mean-length extension is requested.\nConditions: The dataset must contain usable properly paired fragments to estimate a length. ATAC uses cut-site intervals.\nExample: Enable -x on sample.sam.",
          "taffish:cli": {
            "origin": "local",
            "short": "-x"
          }
        },
        {
          "id": "atac",
          "label": "ATAC cut-site mode",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "-j"
          },
          "doc": "Purpose: Build pileups from intervals centered on the fragment ends.\nValue: A switch.\nIf omitted: Genrich analyzes fragment pileups.\nConditions: By default the five-prime site moves +5 bp on the forward strand and -5 bp on the reverse strand. -D disables this adjustment.\nExample: Enable -j.",
          "taffish:cli": {
            "origin": "local",
            "short": "-j"
          }
        },
        {
          "id": "cut_width",
          "label": "Cut-site interval width",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "-d"
          },
          "doc": "Purpose: Set the width of each analyzed ATAC interval around its cut site.\nValue: A positive number of base pairs.\nIf omitted: ATAC cut sites have a 100 bp interval.\nConditions: Select ATAC mode to use a cut-site width.\nExample: Use 31 bp with -j.",
          "taffish:cli": {
            "origin": "local",
            "short": "-d"
          }
        },
        {
          "id": "no_shift",
          "label": "Use unshifted cut sites",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "-D"
          },
          "doc": "Purpose: Disable the Tn5 cut-site adjustment.\nValue: A switch.\nIf omitted: ATAC applies the strand-specific five-base adjustment.\nConditions: Select ATAC mode for this switch.\nExample: Enable -D with -j.",
          "taffish:cli": {
            "origin": "local",
            "short": "-D"
          }
        },
        {
          "id": "qvalue",
          "label": "Maximum q-value",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "-q"
          },
          "doc": "Purpose: Compute Benjamini-Hochberg adjusted values and apply the chosen FDR cutoff.\nValue: A probability greater than zero and at most one.\nIf omitted: No q-values are computed from alignments. Recall defaults to p-based calling.\nConditions: Saved-log recall needs a -log(q) column produced by the original run. Select one cutoff in this form.\nExample: Use 0.05.",
          "taffish:cli": {
            "origin": "local",
            "short": "-q"
          }
        },
        {
          "id": "genome_length",
          "label": "Effective genome length",
          "type": [
            "null",
            "long"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "-L"
          },
          "doc": "Purpose: Supply the effective number of bases for background and multiple-testing calculations.\nValue: A positive length in base pairs, or 0 for the native automatic calculation.\nIf omitted: Genrich estimates length from retained references and excluded intervals.\nConditions: Set the size for the data analyzed. Direct calls use it to scale statistics. Saved-log recall retains the p/q values in the input log. Read the length printed with -v. The unsigned native field can accept misleading negative input.\nExample: Use 5000 for the toy alignment example, or 0 to inspect automatic sizing.",
          "taffish:cli": {
            "origin": "local",
            "short": "-L"
          }
        },
        {
          "id": "gzip",
          "label": "Compress outputs",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "-z"
          },
          "doc": "Purpose: Write native file products, including a selected stdout product, as gzip data.\nValue: A switch.\nIf omitted: Output bytes are plain even when a requested name ends in .gz.\nConditions: Genrich adds .gz to each named product unless already present. Diagnostic stderr remains text.\nExample: Enable -z.",
          "taffish:cli": {
            "origin": "local",
            "short": "-z"
          }
        },
        {
          "id": "trust_order",
          "label": "Accept a different sort declaration",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "-S"
          },
          "doc": "Purpose: Skip the native sort-order header check on an already query-name-grouped alignment.\nValue: A switch.\nIf omitted: The query-name header declaration is checked.\nConditions: Verify actual grouping before selecting this. Genrich does not sort records.\nExample: Select -S for ordered.sam with a different header declaration.",
          "taffish:cli": {
            "origin": "local",
            "short": "-S"
          }
        },
        {
          "id": "verbose",
          "label": "Report counts and status",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "-v"
          },
          "doc": "Purpose: Send sample counts, filtering totals and calling diagnostics to stderr.\nValue: A switch; --verbose is an alias.\nIf omitted: Progress messages are suppressed; errors still go to stderr.\nConditions: Read stderr and the output files separately, including the peak count when applicable.\nExample: Enable -v.",
          "taffish:cli": {
            "origin": "local",
            "short": "-v",
            "long": "--verbose"
          }
        }
      ],
      "stdout": ".genrich.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Inspect the plain or gzip statistics log on standard output. The -f header identifies each column. A single replicate has experimental and control pileups and -log(p); multiple replicates have separate -log(p) columns and a combined value. -q adds -log(q). Calls can add a significance field. -X omits that field. Keep the header for -P replay.",
          "outputBinding": {
            "glob": ".genrich.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Diagnostic stream",
          "type": "File",
          "doc": "Read standard error for format errors and, with -v, per-sample alignment counts, thresholds and peak counts. A failure may leave an empty or partial product.",
          "outputBinding": {
            "glob": ".genrich.stderr"
          }
        },
        {
          "id": "native_files",
          "label": "Named Genrich products",
          "doc": "Files written under the distinct non-hidden output basenames. Gzip mode adds .gz when needed. Open each product according to its requested output option.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": "[!.]*"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused for named files and queries."
        },
        "stdout": {
          "role": "data",
          "doc": "Inspect the plain or gzip statistics log on standard output. The -f header identifies each column. A single replicate has experimental and control pileups and -log(p); multiple replicates have separate -log(p) columns and a combined value. -q adds -log(q). Calls can add a significance field. -X omits that field. Keep the header for -P replay."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read standard error for format errors and, with -v, per-sample alignment counts, thresholds and peak counts. A failure may leave an empty or partial product."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "Interior missing controls use the native literal null in the comma list. This File array accepts consecutive actual control files; missing trailing controls use uniform background."
        ],
        "missingOutputs": [],
        "basis": "Tagged launcher, fixed native source and local offline runs with named and streamed products."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf"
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
                "input": "experiments"
              },
              {
                "input": "controls"
              },
              {
                "input": "pileups"
              },
              {
                "input": "intervals"
              },
              {
                "input": "duplicates_file"
              },
              {
                "input": "remove_duplicates"
              },
              {
                "input": "exclude_names"
              },
              {
                "input": "exclude_regions"
              },
              {
                "input": "mapq"
              },
              {
                "input": "as_delta"
              },
              {
                "input": "keep_unpaired"
              },
              {
                "input": "extend_length"
              },
              {
                "input": "extend_mean"
              },
              {
                "input": "atac"
              },
              {
                "input": "cut_width"
              },
              {
                "input": "no_shift"
              },
              {
                "input": "qvalue"
              },
              {
                "input": "genome_length"
              },
              {
                "input": "gzip"
              },
              {
                "input": "trust_order"
              },
              {
                "input": "verbose"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "experimental-files",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "experiments"
              },
              "min": 1
            },
            "doc": "Select at least one experimental alignment file.",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ]
          },
          {
            "key": "nonnegative-as_delta",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "as_delta"
              },
              "value": 0
            },
            "doc": "Genrich requires a nonnegative value for -s.",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "as_delta"
              }
            }
          },
          {
            "key": "probability-qvalue",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "gt",
                  "ref": {
                    "input": "qvalue"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "qvalue"
                  },
                  "value": 1
                }
              ]
            },
            "doc": "The effective significance cutoff is in (0,1].",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "qvalue"
              }
            }
          },
          {
            "key": "atac-width",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "cut_width"
              },
              "value": 0
            },
            "doc": "An active ATAC window must have a positive width.",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "cut_width"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "atac"
                  },
                  "value": true
                }
              ]
            }
          },
          {
            "key": "extension-length",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "extend_length"
              },
              "value": 0
            },
            "doc": "Fixed extension is positive unless average extension supersedes it.",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "extend_length"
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
                          "input": "extend_mean"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "extend_mean"
                        },
                        "value": true
                      }
                    ]
                  }
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "capture",
            "label": "Capture the interval statistics",
            "doc": "Save the log with adjusted values for later -P recall.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "experiments"
              },
              {
                "input": "controls"
              },
              {
                "input": "qvalue"
              },
              {
                "input": "verbose"
              },
              {
                "input": "pileups"
              },
              {
                "input": "intervals"
              },
              {
                "input": "duplicates_file"
              },
              {
                "input": "remove_duplicates"
              },
              {
                "input": "exclude_names"
              },
              {
                "input": "exclude_regions"
              },
              {
                "input": "mapq"
              },
              {
                "input": "as_delta"
              },
              {
                "input": "keep_unpaired"
              },
              {
                "input": "extend_length"
              },
              {
                "input": "extend_mean"
              },
              {
                "input": "atac"
              },
              {
                "input": "cut_width"
              },
              {
                "input": "no_shift"
              },
              {
                "input": "genome_length"
              },
              {
                "input": "gzip"
              },
              {
                "input": "trust_order"
              }
            ],
            "common": [
              {
                "input": "experiments"
              },
              {
                "input": "controls"
              },
              {
                "input": "qvalue"
              },
              {
                "input": "verbose"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Save the log with adjusted values for later -P recall.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "experiments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample.sam"
                      },
                      {
                        "class": "File",
                        "location": "replicate.sam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "controls"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "control.sam"
                      },
                      {
                        "class": "File",
                        "location": "control.sam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "qvalue"
                    },
                    "value": 0.05
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-capture",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "experiments"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products",
              "read-pileups",
              "read-intervals",
              "read-duplicates_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The -f header identifies each column. A single replicate has experimental and control pileups and -log(p); multiple replicates have separate -log(p) columns and a combined value. -q adds -log(q). Calls can add a significance field. -X omits that field. Keep the header for -P replay.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read standard error for format errors and, with -v, per-sample alignment counts, thresholds and peak counts. A failure may leave an empty or partial product.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Named output files",
            "doc": "Files written under the distinct non-hidden output basenames. Gzip mode adds .gz when needed. Open each product according to its requested output option.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "output": "native_files"
          },
          {
            "key": "read-pileups",
            "label": "Per-replicate pileups",
            "doc": "Read the filename-marked blocks and tabulated experimental, control and p-value columns for each replicate.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "pileups"
              }
            },
            "pathFrom": {
              "input": "pileups"
            }
          },
          {
            "key": "read-intervals",
            "label": "Analyzed BED intervals",
            "doc": "Read BED4 with the reference, start, exclusive end and the read/alignment-count/sample label.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "intervals"
              }
            },
            "pathFrom": {
              "input": "intervals"
            }
          },
          {
            "key": "read-duplicates_file",
            "label": "PCR duplicate details",
            "doc": "With -r, inspect the log of paired and unpaired duplicate reads. It can be empty.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "duplicates_file"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "remove_duplicates"
                  },
                  "value": true
                }
              ]
            },
            "pathFrom": {
              "input": "duplicates_file"
            }
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "partial",
          "results": "complete",
          "basis": "Result names, output headers, empty peaks, compression and diagnostic streams were checked on the fixed image. File contents and actual query-name grouping are runtime conditions."
        }
      },
      "stderr": ".genrich.stderr",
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
      "id": "#recall",
      "class": "CommandLineTool",
      "label": "Recall peaks from a named statistics log",
      "doc": "Call again from stored interval statistics. Change the threshold, geometry or excluded intervals without rereading alignments.",
      "baseCommand": [
        "taf-genrich",
        "Genrich",
        "-P"
      ],
      "inputs": [
        {
          "id": "peaks",
          "label": "Peak filename",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 3,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the selected intervals to a ten-column ENCODE narrowPeak file.\nValue: A relative output basename.\nIf omitted: Peak calling needs a destination. The stdout task supplies it as a stream.\nConditions: Choose a fresh, non-hidden relative basename in the working directory, distinct from all other outputs. Use a stdout task for a stream. With -z the program adds .gz unless the name already ends in .gz. A valid run can write an empty peak file.\nExample: Use peaks.narrowPeak.",
          "taffish:cli": {
            "origin": "local",
            "short": "-o"
          }
        },
        {
          "id": "exclude_names",
          "label": "Excluded reference names",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "-e",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Exclude whole named reference sequences from peak calling and genome-length accounting.\nValue: Reference names in one comma-separated word.\nIf omitted: All reference sequences in the input headers are eligible.\nConditions: Use names exactly as written in the alignment header. Use -E for individual regions.\nExample: Use regionB.",
          "taffish:cli": {
            "origin": "local",
            "short": "-e"
          }
        },
        {
          "id": "exclude_regions",
          "label": "Excluded genomic intervals",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "-E",
            "itemSeparator": ","
          },
          "doc": "Purpose: Mask intervals when building the background and calling peaks.\nValue: One or more BED files in zero-based, half-open coordinates.\nIf omitted: No BED mask is applied.\nConditions: Use simple staged path components (letters, digits, dot, slash, hyphen and underscore). Genrich splits the single list argument on comma and space, including inside a filename. Masked fragments may still appear in the interval BED; a called peak cannot bridge an excluded region.\nExample: Select mask.bed and mask2.bed.",
          "taffish:cli": {
            "origin": "local",
            "short": "-E"
          }
        },
        {
          "id": "pvalue",
          "label": "Maximum p-value",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "-p"
          },
          "doc": "Purpose: Select intervals by their unadjusted p-values when calling peaks.\nValue: A probability greater than zero and at most one.\nIf omitted: If neither cutoff is selected the program uses p=0.01.\nConditions: Choose one of -p and -q in this form. In the raw CLI either flag updates the same cutoff, and any -q selects q-based calling.\nExample: Use 0.01.",
          "taffish:cli": {
            "origin": "local",
            "short": "-p"
          }
        },
        {
          "id": "qvalue",
          "label": "Maximum q-value",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "-q"
          },
          "doc": "Purpose: Compute Benjamini-Hochberg adjusted values and apply the chosen FDR cutoff.\nValue: A probability greater than zero and at most one.\nIf omitted: No q-values are computed from alignments. Recall defaults to p-based calling.\nConditions: Saved-log recall needs a -log(q) column produced by the original run. Select one cutoff in this form.\nExample: Use 0.05.",
          "taffish:cli": {
            "origin": "local",
            "short": "-q"
          }
        },
        {
          "id": "area",
          "label": "Minimum peak AUC",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "-a"
          },
          "doc": "Purpose: Require a minimum integrated excess significance for each candidate peak.\nValue: A nonnegative area under the curve.\nIf omitted: The minimum AUC is 200.\nConditions: The threshold combines with the selected p/q cutoff and minimum length. An empty peak set is a valid result.\nExample: Use 5.",
          "taffish:cli": {
            "origin": "local",
            "short": "-a"
          }
        },
        {
          "id": "length",
          "label": "Minimum peak length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "-l"
          },
          "doc": "Purpose: Filter candidate peaks by span.\nValue: A nonnegative integer in base pairs.\nIf omitted: The minimum length is 0.\nConditions: Genrich reports an end-exclusive interval; its length is end minus start.\nExample: Use 10.",
          "taffish:cli": {
            "origin": "local",
            "short": "-l"
          }
        },
        {
          "id": "gap",
          "label": "Maximum gap",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "-g"
          },
          "doc": "Purpose: Join significant intervals separated by at most this many bases.\nValue: An integer distance in base pairs. Use a nonnegative distance for ordinary gap joining.\nIf omitted: The default distance is 100 bp.\nConditions: A larger gap can merge nearby significant regions. Mask boundaries remain effective.\nExample: Use 20.",
          "taffish:cli": {
            "origin": "local",
            "short": "-g"
          }
        },
        {
          "id": "genome_length",
          "label": "Effective genome length",
          "type": [
            "null",
            "long"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "-L"
          },
          "doc": "Purpose: Supply the effective number of bases for background and multiple-testing calculations.\nValue: A positive length in base pairs, or 0 for the native automatic calculation.\nIf omitted: Genrich estimates length from retained references and excluded intervals.\nConditions: Set the size for the data analyzed. Direct calls use it to scale statistics. Saved-log recall retains the p/q values in the input log. Read the length printed with -v. The unsigned native field can accept misleading negative input.\nExample: Use 5000 for the toy alignment example, or 0 to inspect automatic sizing.",
          "taffish:cli": {
            "origin": "local",
            "short": "-L"
          }
        },
        {
          "id": "gzip",
          "label": "Compress outputs",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "-z"
          },
          "doc": "Purpose: Write native file products, including a selected stdout product, as gzip data.\nValue: A switch.\nIf omitted: Output bytes are plain even when a requested name ends in .gz.\nConditions: Genrich adds .gz to each named product unless already present. Diagnostic stderr remains text.\nExample: Enable -z.",
          "taffish:cli": {
            "origin": "local",
            "short": "-z"
          }
        },
        {
          "id": "verbose",
          "label": "Report counts and status",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "-v"
          },
          "doc": "Purpose: Send sample counts, filtering totals and calling diagnostics to stderr.\nValue: A switch; --verbose is an alias.\nIf omitted: Progress messages are suppressed; errors still go to stderr.\nConditions: Read stderr and the output files separately, including the peak count when applicable.\nExample: Enable -v.",
          "taffish:cli": {
            "origin": "local",
            "short": "-v",
            "long": "--verbose"
          }
        },
        {
          "id": "saved",
          "label": "Previously saved Genrich statistics",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 28,
            "prefix": "-f",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read interval statistics from an earlier Genrich -f output to call peaks again.\nValue: A Genrich bedgraph-ish tab-separated file with its header, optionally gzipped when named.\nIf omitted: Recall requires a log file.\nConditions: The per-replicate -k table and generic bedGraph lack the required header. A q-based recall needs retained q-values.\nExample: Select saved.log.",
          "taffish:cli": {
            "origin": "local",
            "short": "-f"
          }
        }
      ],
      "stdout": ".genrich.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the named products in the working directory. Ordinary successful file-output runs leave standard output empty.",
          "outputBinding": {
            "glob": ".genrich.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Diagnostic stream",
          "type": "File",
          "doc": "Read standard error for format errors and, with -v, per-sample alignment counts, thresholds and peak counts. A failure may leave an empty or partial product.",
          "outputBinding": {
            "glob": ".genrich.stderr"
          }
        },
        {
          "id": "native_files",
          "label": "Named Genrich products",
          "doc": "Files written under the distinct non-hidden output basenames. Gzip mode adds .gz when needed. Open each product according to its requested output option.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": "[!.]*"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused for named files and queries."
        },
        "stdout": {
          "role": "data",
          "doc": "Read the named products in the working directory. Ordinary successful file-output runs leave standard output empty."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read standard error for format errors and, with -v, per-sample alignment counts, thresholds and peak counts. A failure may leave an empty or partial product."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Tagged launcher, fixed native source and local offline runs with named and streamed products."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf"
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
                "input": "peaks"
              },
              {
                "input": "exclude_names"
              },
              {
                "input": "exclude_regions"
              },
              {
                "input": "pvalue"
              },
              {
                "input": "qvalue"
              },
              {
                "input": "area"
              },
              {
                "input": "length"
              },
              {
                "input": "gap"
              },
              {
                "input": "genome_length"
              },
              {
                "input": "gzip"
              },
              {
                "input": "verbose"
              },
              {
                "input": "saved"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "nonnegative-area",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "area"
              },
              "value": 0
            },
            "doc": "Genrich requires a nonnegative value for -a.",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "area"
              }
            }
          },
          {
            "key": "nonnegative-length",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "length"
              },
              "value": 0
            },
            "doc": "Genrich requires a nonnegative value for -l.",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "length"
              }
            }
          },
          {
            "key": "probability-pvalue",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "gt",
                  "ref": {
                    "input": "pvalue"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "pvalue"
                  },
                  "value": 1
                }
              ]
            },
            "doc": "The effective significance cutoff is in (0,1].",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "pvalue"
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "qvalue"
                    }
                  }
                }
              ]
            }
          },
          {
            "key": "probability-qvalue",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "gt",
                  "ref": {
                    "input": "qvalue"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "qvalue"
                  },
                  "value": 1
                }
              ]
            },
            "doc": "The effective significance cutoff is in (0,1].",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "qvalue"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "call",
            "label": "Call peaks from retained statistics",
            "doc": "Read a log containing -log(q) and compare the new calls with the original peak coordinates.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "saved"
              },
              {
                "input": "peaks"
              },
              {
                "input": "qvalue"
              },
              {
                "input": "area"
              },
              {
                "input": "verbose"
              },
              {
                "input": "exclude_names"
              },
              {
                "input": "exclude_regions"
              },
              {
                "input": "pvalue"
              },
              {
                "input": "length"
              },
              {
                "input": "gap"
              },
              {
                "input": "genome_length"
              },
              {
                "input": "gzip"
              }
            ],
            "common": [
              {
                "input": "saved"
              },
              {
                "input": "peaks"
              },
              {
                "input": "qvalue"
              },
              {
                "input": "area"
              },
              {
                "input": "verbose"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read a log containing -log(q) and compare the new calls with the original peak coordinates.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "saved"
                    },
                    "value": {
                      "class": "File",
                      "location": "saved.log"
                    }
                  },
                  {
                    "ref": {
                      "input": "peaks"
                    },
                    "value": "recalled.narrowPeak"
                  },
                  {
                    "ref": {
                      "input": "qvalue"
                    },
                    "value": 0.05
                  },
                  {
                    "ref": {
                      "input": "area"
                    },
                    "value": 5
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "masked",
                "doc": "Recall using the stored p-values and an additional region mask.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "saved"
                    },
                    "value": {
                      "class": "File",
                      "location": "saved.log"
                    }
                  },
                  {
                    "ref": {
                      "input": "peaks"
                    },
                    "value": "recalled.narrowPeak"
                  },
                  {
                    "ref": {
                      "input": "pvalue"
                    },
                    "value": 0.1
                  },
                  {
                    "ref": {
                      "input": "exclude_names"
                    },
                    "value": "regionB"
                  },
                  {
                    "ref": {
                      "input": "exclude_regions"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "mask.bed"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "gap"
                    },
                    "value": 20
                  },
                  {
                    "ref": {
                      "input": "length"
                    },
                    "value": 10
                  },
                  {
                    "ref": {
                      "input": "area"
                    },
                    "value": 0
                  }
                ]
              },
              {
                "key": "gz-log",
                "doc": "Read a gzip-compressed saved log and apply the original q cutoff.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "saved"
                    },
                    "value": {
                      "class": "File",
                      "location": "saved.log.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "peaks"
                    },
                    "value": "recalled.narrowPeak"
                  },
                  {
                    "ref": {
                      "input": "qvalue"
                    },
                    "value": 0.05
                  },
                  {
                    "ref": {
                      "input": "area"
                    },
                    "value": 5
                  }
                ]
              },
              {
                "key": "length-report",
                "doc": "Recall the same stored q-values and inspect the supplied genome length printed with -v.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "saved"
                    },
                    "value": {
                      "class": "File",
                      "location": "saved.log"
                    }
                  },
                  {
                    "ref": {
                      "input": "peaks"
                    },
                    "value": "recalled.narrowPeak"
                  },
                  {
                    "ref": {
                      "input": "genome_length"
                    },
                    "value": 9000
                  },
                  {
                    "ref": {
                      "input": "qvalue"
                    },
                    "value": 0.05
                  },
                  {
                    "ref": {
                      "input": "area"
                    },
                    "value": 5
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-call",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "peaks"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "saved"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products",
              "read-peaks"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the named products in the working directory. Ordinary successful file-output runs leave standard output empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read standard error for format errors and, with -v, per-sample alignment counts, thresholds and peak counts. A failure may leave an empty or partial product.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Named output files",
            "doc": "Files written under the distinct non-hidden output basenames. Gzip mode adds .gz when needed. Open each product according to its requested output option.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "output": "native_files"
          },
          {
            "key": "read-peaks",
            "label": "Peak intervals",
            "doc": "Ten-column narrowPeak: reference, zero-based start, exclusive end, peak identifier, capped score (1000 times AUC/width, rounded, maximum 1000), strand placeholder, AUC, summit -log10(p), summit -log10(q) or -1, and zero-based summit offset. Zero rows can be a successful result.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "peaks"
              }
            },
            "pathFrom": {
              "input": "peaks"
            }
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Result names, output headers, empty peaks, compression and diagnostic streams were checked on the fixed image. File contents and actual query-name grouping are runtime conditions."
        }
      },
      "stderr": ".genrich.stderr",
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
      "id": "#stdin-recall",
      "class": "CommandLineTool",
      "label": "Recall peaks from a statistics stream",
      "doc": "Call again from stored interval statistics. Change the threshold, geometry or excluded intervals without rereading alignments.",
      "baseCommand": [
        "taf-genrich",
        "Genrich",
        "-P",
        "-f",
        "-"
      ],
      "inputs": [
        {
          "id": "peaks",
          "label": "Peak filename",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 3,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the selected intervals to a ten-column ENCODE narrowPeak file.\nValue: A relative output basename.\nIf omitted: Peak calling needs a destination. The stdout task supplies it as a stream.\nConditions: Choose a fresh, non-hidden relative basename in the working directory, distinct from all other outputs. Use a stdout task for a stream. With -z the program adds .gz unless the name already ends in .gz. A valid run can write an empty peak file.\nExample: Use peaks.narrowPeak.",
          "taffish:cli": {
            "origin": "local",
            "short": "-o"
          }
        },
        {
          "id": "exclude_names",
          "label": "Excluded reference names",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "-e",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Exclude whole named reference sequences from peak calling and genome-length accounting.\nValue: Reference names in one comma-separated word.\nIf omitted: All reference sequences in the input headers are eligible.\nConditions: Use names exactly as written in the alignment header. Use -E for individual regions.\nExample: Use regionB.",
          "taffish:cli": {
            "origin": "local",
            "short": "-e"
          }
        },
        {
          "id": "exclude_regions",
          "label": "Excluded genomic intervals",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "-E",
            "itemSeparator": ","
          },
          "doc": "Purpose: Mask intervals when building the background and calling peaks.\nValue: One or more BED files in zero-based, half-open coordinates.\nIf omitted: No BED mask is applied.\nConditions: Use simple staged path components (letters, digits, dot, slash, hyphen and underscore). Genrich splits the single list argument on comma and space, including inside a filename. Masked fragments may still appear in the interval BED; a called peak cannot bridge an excluded region.\nExample: Select mask.bed and mask2.bed.",
          "taffish:cli": {
            "origin": "local",
            "short": "-E"
          }
        },
        {
          "id": "pvalue",
          "label": "Maximum p-value",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "-p"
          },
          "doc": "Purpose: Select intervals by their unadjusted p-values when calling peaks.\nValue: A probability greater than zero and at most one.\nIf omitted: If neither cutoff is selected the program uses p=0.01.\nConditions: Choose one of -p and -q in this form. In the raw CLI either flag updates the same cutoff, and any -q selects q-based calling.\nExample: Use 0.01.",
          "taffish:cli": {
            "origin": "local",
            "short": "-p"
          }
        },
        {
          "id": "qvalue",
          "label": "Maximum q-value",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "-q"
          },
          "doc": "Purpose: Compute Benjamini-Hochberg adjusted values and apply the chosen FDR cutoff.\nValue: A probability greater than zero and at most one.\nIf omitted: No q-values are computed from alignments. Recall defaults to p-based calling.\nConditions: Saved-log recall needs a -log(q) column produced by the original run. Select one cutoff in this form.\nExample: Use 0.05.",
          "taffish:cli": {
            "origin": "local",
            "short": "-q"
          }
        },
        {
          "id": "area",
          "label": "Minimum peak AUC",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "-a"
          },
          "doc": "Purpose: Require a minimum integrated excess significance for each candidate peak.\nValue: A nonnegative area under the curve.\nIf omitted: The minimum AUC is 200.\nConditions: The threshold combines with the selected p/q cutoff and minimum length. An empty peak set is a valid result.\nExample: Use 5.",
          "taffish:cli": {
            "origin": "local",
            "short": "-a"
          }
        },
        {
          "id": "length",
          "label": "Minimum peak length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "-l"
          },
          "doc": "Purpose: Filter candidate peaks by span.\nValue: A nonnegative integer in base pairs.\nIf omitted: The minimum length is 0.\nConditions: Genrich reports an end-exclusive interval; its length is end minus start.\nExample: Use 10.",
          "taffish:cli": {
            "origin": "local",
            "short": "-l"
          }
        },
        {
          "id": "gap",
          "label": "Maximum gap",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "-g"
          },
          "doc": "Purpose: Join significant intervals separated by at most this many bases.\nValue: An integer distance in base pairs. Use a nonnegative distance for ordinary gap joining.\nIf omitted: The default distance is 100 bp.\nConditions: A larger gap can merge nearby significant regions. Mask boundaries remain effective.\nExample: Use 20.",
          "taffish:cli": {
            "origin": "local",
            "short": "-g"
          }
        },
        {
          "id": "genome_length",
          "label": "Effective genome length",
          "type": [
            "null",
            "long"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "-L"
          },
          "doc": "Purpose: Supply the effective number of bases for background and multiple-testing calculations.\nValue: A positive length in base pairs, or 0 for the native automatic calculation.\nIf omitted: Genrich estimates length from retained references and excluded intervals.\nConditions: Set the size for the data analyzed. Direct calls use it to scale statistics. Saved-log recall retains the p/q values in the input log. Read the length printed with -v. The unsigned native field can accept misleading negative input.\nExample: Use 5000 for the toy alignment example, or 0 to inspect automatic sizing.",
          "taffish:cli": {
            "origin": "local",
            "short": "-L"
          }
        },
        {
          "id": "gzip",
          "label": "Compress outputs",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "-z"
          },
          "doc": "Purpose: Write native file products, including a selected stdout product, as gzip data.\nValue: A switch.\nIf omitted: Output bytes are plain even when a requested name ends in .gz.\nConditions: Genrich adds .gz to each named product unless already present. Diagnostic stderr remains text.\nExample: Enable -z.",
          "taffish:cli": {
            "origin": "local",
            "short": "-z"
          }
        },
        {
          "id": "verbose",
          "label": "Report counts and status",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "-v"
          },
          "doc": "Purpose: Send sample counts, filtering totals and calling diagnostics to stderr.\nValue: A switch; --verbose is an alias.\nIf omitted: Progress messages are suppressed; errors still go to stderr.\nConditions: Read stderr and the output files separately, including the peak count when applicable.\nExample: Enable -v.",
          "taffish:cli": {
            "origin": "local",
            "short": "-v",
            "long": "--verbose"
          }
        },
        {
          "id": "stream",
          "label": "Finite standard input",
          "type": "File",
          "taffish:inputRole": "input-path-or-stdin",
          "doc": "Purpose: Send input bytes to the native standard-input selector.\nValue: An uncompressed Genrich statistics log.\nIf omitted: This task requires one finite stream.\nConditions: Use a named input form for compressed data.\nExample: Use saved.log."
        }
      ],
      "stdout": ".genrich.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the named products in the working directory. Ordinary successful file-output runs leave standard output empty.",
          "outputBinding": {
            "glob": ".genrich.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Diagnostic stream",
          "type": "File",
          "doc": "Read standard error for format errors and, with -v, per-sample alignment counts, thresholds and peak counts. A failure may leave an empty or partial product.",
          "outputBinding": {
            "glob": ".genrich.stderr"
          }
        },
        {
          "id": "native_files",
          "label": "Named Genrich products",
          "doc": "Files written under the distinct non-hidden output basenames. Gzip mode adds .gz when needed. Open each product according to its requested output option.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": "[!.]*"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Redirect the complete bytes of one uncompressed Genrich statistics log."
        },
        "stdout": {
          "role": "data",
          "doc": "Read the named products in the working directory. Ordinary successful file-output runs leave standard output empty."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read standard error for format errors and, with -v, per-sample alignment counts, thresholds and peak counts. A failure may leave an empty or partial product."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Tagged launcher, fixed native source and local offline runs with named and streamed products."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf"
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
                "input": "peaks"
              },
              {
                "input": "exclude_names"
              },
              {
                "input": "exclude_regions"
              },
              {
                "input": "pvalue"
              },
              {
                "input": "qvalue"
              },
              {
                "input": "area"
              },
              {
                "input": "length"
              },
              {
                "input": "gap"
              },
              {
                "input": "genome_length"
              },
              {
                "input": "gzip"
              },
              {
                "input": "verbose"
              },
              {
                "input": "stream"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "nonnegative-area",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "area"
              },
              "value": 0
            },
            "doc": "Genrich requires a nonnegative value for -a.",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "area"
              }
            }
          },
          {
            "key": "nonnegative-length",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "length"
              },
              "value": 0
            },
            "doc": "Genrich requires a nonnegative value for -l.",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "length"
              }
            }
          },
          {
            "key": "probability-pvalue",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "gt",
                  "ref": {
                    "input": "pvalue"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "pvalue"
                  },
                  "value": 1
                }
              ]
            },
            "doc": "The effective significance cutoff is in (0,1].",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "pvalue"
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "qvalue"
                    }
                  }
                }
              ]
            }
          },
          {
            "key": "probability-qvalue",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "gt",
                  "ref": {
                    "input": "qvalue"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "qvalue"
                  },
                  "value": 1
                }
              ]
            },
            "doc": "The effective significance cutoff is in (0,1].",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "qvalue"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "call",
            "label": "Call peaks from retained statistics",
            "doc": "Read a log containing -log(q) and compare the new calls with the original peak coordinates.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Redirect the selected finite, uncompressed Genrich statistics log."
            },
            "inputs": [
              {
                "input": "stream"
              },
              {
                "input": "peaks"
              },
              {
                "input": "qvalue"
              },
              {
                "input": "area"
              },
              {
                "input": "verbose"
              },
              {
                "input": "exclude_names"
              },
              {
                "input": "exclude_regions"
              },
              {
                "input": "pvalue"
              },
              {
                "input": "length"
              },
              {
                "input": "gap"
              },
              {
                "input": "genome_length"
              },
              {
                "input": "gzip"
              }
            ],
            "common": [
              {
                "input": "stream"
              },
              {
                "input": "peaks"
              },
              {
                "input": "qvalue"
              },
              {
                "input": "area"
              },
              {
                "input": "verbose"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read a log containing -log(q) and compare the new calls with the original peak coordinates.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "saved.log"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream"
                    },
                    "value": {
                      "class": "File",
                      "location": "saved.log"
                    }
                  },
                  {
                    "ref": {
                      "input": "peaks"
                    },
                    "value": "from-stream.narrowPeak"
                  },
                  {
                    "ref": {
                      "input": "qvalue"
                    },
                    "value": 0.05
                  },
                  {
                    "ref": {
                      "input": "area"
                    },
                    "value": 5
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-call",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "peaks"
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
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products",
              "read-peaks"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the named products in the working directory. Ordinary successful file-output runs leave standard output empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read standard error for format errors and, with -v, per-sample alignment counts, thresholds and peak counts. A failure may leave an empty or partial product.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Named output files",
            "doc": "Files written under the distinct non-hidden output basenames. Gzip mode adds .gz when needed. Open each product according to its requested output option.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "output": "native_files"
          },
          {
            "key": "read-peaks",
            "label": "Peak intervals",
            "doc": "Ten-column narrowPeak: reference, zero-based start, exclusive end, peak identifier, capped score (1000 times AUC/width, rounded, maximum 1000), strand placeholder, AUC, summit -log10(p), summit -log10(q) or -1, and zero-based summit offset. Zero rows can be a successful result.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "peaks"
              }
            },
            "pathFrom": {
              "input": "peaks"
            }
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Result names, output headers, empty peaks, compression and diagnostic streams were checked on the fixed image. File contents and actual query-name grouping are runtime conditions."
        }
      },
      "stderr": ".genrich.stderr",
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
      "id": "#stdout-recall",
      "class": "CommandLineTool",
      "label": "Recall peaks to standard output",
      "doc": "Call again from stored interval statistics. Change the threshold, geometry or excluded intervals without rereading alignments.",
      "baseCommand": [
        "taf-genrich",
        "Genrich",
        "-P",
        "-o",
        "-"
      ],
      "inputs": [
        {
          "id": "exclude_names",
          "label": "Excluded reference names",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "-e",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Exclude whole named reference sequences from peak calling and genome-length accounting.\nValue: Reference names in one comma-separated word.\nIf omitted: All reference sequences in the input headers are eligible.\nConditions: Use names exactly as written in the alignment header. Use -E for individual regions.\nExample: Use regionB.",
          "taffish:cli": {
            "origin": "local",
            "short": "-e"
          }
        },
        {
          "id": "exclude_regions",
          "label": "Excluded genomic intervals",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "-E",
            "itemSeparator": ","
          },
          "doc": "Purpose: Mask intervals when building the background and calling peaks.\nValue: One or more BED files in zero-based, half-open coordinates.\nIf omitted: No BED mask is applied.\nConditions: Use simple staged path components (letters, digits, dot, slash, hyphen and underscore). Genrich splits the single list argument on comma and space, including inside a filename. Masked fragments may still appear in the interval BED; a called peak cannot bridge an excluded region.\nExample: Select mask.bed and mask2.bed.",
          "taffish:cli": {
            "origin": "local",
            "short": "-E"
          }
        },
        {
          "id": "pvalue",
          "label": "Maximum p-value",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "-p"
          },
          "doc": "Purpose: Select intervals by their unadjusted p-values when calling peaks.\nValue: A probability greater than zero and at most one.\nIf omitted: If neither cutoff is selected the program uses p=0.01.\nConditions: Choose one of -p and -q in this form. In the raw CLI either flag updates the same cutoff, and any -q selects q-based calling.\nExample: Use 0.01.",
          "taffish:cli": {
            "origin": "local",
            "short": "-p"
          }
        },
        {
          "id": "qvalue",
          "label": "Maximum q-value",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "-q"
          },
          "doc": "Purpose: Compute Benjamini-Hochberg adjusted values and apply the chosen FDR cutoff.\nValue: A probability greater than zero and at most one.\nIf omitted: No q-values are computed from alignments. Recall defaults to p-based calling.\nConditions: Saved-log recall needs a -log(q) column produced by the original run. Select one cutoff in this form.\nExample: Use 0.05.",
          "taffish:cli": {
            "origin": "local",
            "short": "-q"
          }
        },
        {
          "id": "area",
          "label": "Minimum peak AUC",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "-a"
          },
          "doc": "Purpose: Require a minimum integrated excess significance for each candidate peak.\nValue: A nonnegative area under the curve.\nIf omitted: The minimum AUC is 200.\nConditions: The threshold combines with the selected p/q cutoff and minimum length. An empty peak set is a valid result.\nExample: Use 5.",
          "taffish:cli": {
            "origin": "local",
            "short": "-a"
          }
        },
        {
          "id": "length",
          "label": "Minimum peak length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "-l"
          },
          "doc": "Purpose: Filter candidate peaks by span.\nValue: A nonnegative integer in base pairs.\nIf omitted: The minimum length is 0.\nConditions: Genrich reports an end-exclusive interval; its length is end minus start.\nExample: Use 10.",
          "taffish:cli": {
            "origin": "local",
            "short": "-l"
          }
        },
        {
          "id": "gap",
          "label": "Maximum gap",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "-g"
          },
          "doc": "Purpose: Join significant intervals separated by at most this many bases.\nValue: An integer distance in base pairs. Use a nonnegative distance for ordinary gap joining.\nIf omitted: The default distance is 100 bp.\nConditions: A larger gap can merge nearby significant regions. Mask boundaries remain effective.\nExample: Use 20.",
          "taffish:cli": {
            "origin": "local",
            "short": "-g"
          }
        },
        {
          "id": "genome_length",
          "label": "Effective genome length",
          "type": [
            "null",
            "long"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "-L"
          },
          "doc": "Purpose: Supply the effective number of bases for background and multiple-testing calculations.\nValue: A positive length in base pairs, or 0 for the native automatic calculation.\nIf omitted: Genrich estimates length from retained references and excluded intervals.\nConditions: Set the size for the data analyzed. Direct calls use it to scale statistics. Saved-log recall retains the p/q values in the input log. Read the length printed with -v. The unsigned native field can accept misleading negative input.\nExample: Use 5000 for the toy alignment example, or 0 to inspect automatic sizing.",
          "taffish:cli": {
            "origin": "local",
            "short": "-L"
          }
        },
        {
          "id": "gzip",
          "label": "Compress outputs",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "-z"
          },
          "doc": "Purpose: Write native file products, including a selected stdout product, as gzip data.\nValue: A switch.\nIf omitted: Output bytes are plain even when a requested name ends in .gz.\nConditions: Genrich adds .gz to each named product unless already present. Diagnostic stderr remains text.\nExample: Enable -z.",
          "taffish:cli": {
            "origin": "local",
            "short": "-z"
          }
        },
        {
          "id": "verbose",
          "label": "Report counts and status",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "-v"
          },
          "doc": "Purpose: Send sample counts, filtering totals and calling diagnostics to stderr.\nValue: A switch; --verbose is an alias.\nIf omitted: Progress messages are suppressed; errors still go to stderr.\nConditions: Read stderr and the output files separately, including the peak count when applicable.\nExample: Enable -v.",
          "taffish:cli": {
            "origin": "local",
            "short": "-v",
            "long": "--verbose"
          }
        },
        {
          "id": "saved",
          "label": "Previously saved Genrich statistics",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 28,
            "prefix": "-f",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read interval statistics from an earlier Genrich -f output to call peaks again.\nValue: A Genrich bedgraph-ish tab-separated file with its header, optionally gzipped when named.\nIf omitted: Recall requires a log file.\nConditions: The per-replicate -k table and generic bedGraph lack the required header. A q-based recall needs retained q-values.\nExample: Select saved.log.",
          "taffish:cli": {
            "origin": "local",
            "short": "-f"
          }
        }
      ],
      "stdout": ".genrich.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Inspect gzip or plain narrowPeak on standard output. Ten-column narrowPeak: reference, zero-based start, exclusive end, peak identifier, capped score (1000 times AUC/width, rounded, maximum 1000), strand placeholder, AUC, summit -log10(p), summit -log10(q) or -1, and zero-based summit offset. Zero rows can be a successful result.",
          "outputBinding": {
            "glob": ".genrich.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Diagnostic stream",
          "type": "File",
          "doc": "Read standard error for format errors and, with -v, per-sample alignment counts, thresholds and peak counts. A failure may leave an empty or partial product.",
          "outputBinding": {
            "glob": ".genrich.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused for named files and queries."
        },
        "stdout": {
          "role": "data",
          "doc": "Inspect gzip or plain narrowPeak on standard output. Ten-column narrowPeak: reference, zero-based start, exclusive end, peak identifier, capped score (1000 times AUC/width, rounded, maximum 1000), strand placeholder, AUC, summit -log10(p), summit -log10(q) or -1, and zero-based summit offset. Zero rows can be a successful result."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read standard error for format errors and, with -v, per-sample alignment counts, thresholds and peak counts. A failure may leave an empty or partial product."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Tagged launcher, fixed native source and local offline runs with named and streamed products."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf"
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
                "input": "exclude_names"
              },
              {
                "input": "exclude_regions"
              },
              {
                "input": "pvalue"
              },
              {
                "input": "qvalue"
              },
              {
                "input": "area"
              },
              {
                "input": "length"
              },
              {
                "input": "gap"
              },
              {
                "input": "genome_length"
              },
              {
                "input": "gzip"
              },
              {
                "input": "verbose"
              },
              {
                "input": "saved"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "nonnegative-area",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "area"
              },
              "value": 0
            },
            "doc": "Genrich requires a nonnegative value for -a.",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "area"
              }
            }
          },
          {
            "key": "nonnegative-length",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "length"
              },
              "value": 0
            },
            "doc": "Genrich requires a nonnegative value for -l.",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "length"
              }
            }
          },
          {
            "key": "probability-pvalue",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "gt",
                  "ref": {
                    "input": "pvalue"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "pvalue"
                  },
                  "value": 1
                }
              ]
            },
            "doc": "The effective significance cutoff is in (0,1].",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "pvalue"
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "qvalue"
                    }
                  }
                }
              ]
            }
          },
          {
            "key": "probability-qvalue",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "gt",
                  "ref": {
                    "input": "qvalue"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "qvalue"
                  },
                  "value": 1
                }
              ]
            },
            "doc": "The effective significance cutoff is in (0,1].",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "qvalue"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "call",
            "label": "Call peaks from retained statistics",
            "doc": "Read a log containing -log(q) and compare the new calls with the original peak coordinates.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "saved"
              },
              {
                "input": "qvalue"
              },
              {
                "input": "area"
              },
              {
                "input": "verbose"
              },
              {
                "input": "exclude_names"
              },
              {
                "input": "exclude_regions"
              },
              {
                "input": "pvalue"
              },
              {
                "input": "length"
              },
              {
                "input": "gap"
              },
              {
                "input": "genome_length"
              },
              {
                "input": "gzip"
              }
            ],
            "common": [
              {
                "input": "saved"
              },
              {
                "input": "qvalue"
              },
              {
                "input": "area"
              },
              {
                "input": "verbose"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read a log containing -log(q) and compare the new calls with the original peak coordinates.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "saved"
                    },
                    "value": {
                      "class": "File",
                      "location": "saved.log"
                    }
                  },
                  {
                    "ref": {
                      "input": "qvalue"
                    },
                    "value": 0.05
                  },
                  {
                    "ref": {
                      "input": "area"
                    },
                    "value": 5
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-call",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "saved"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Ten-column narrowPeak: reference, zero-based start, exclusive end, peak identifier, capped score (1000 times AUC/width, rounded, maximum 1000), strand placeholder, AUC, summit -log10(p), summit -log10(q) or -1, and zero-based summit offset. Zero rows can be a successful result.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read standard error for format errors and, with -v, per-sample alignment counts, thresholds and peak counts. A failure may leave an empty or partial product.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.c",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/Genrich.h",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/chain-01/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Result names, output headers, empty peaks, compression and diagnostic streams were checked on the fixed image. File contents and actual query-name grouping are runtime conditions."
        }
      },
      "stderr": ".genrich.stderr",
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
      "id": "#mask",
      "class": "CommandLineTool",
      "label": "Find reference gaps in named FASTA",
      "doc": "Locate reference intervals made of consecutive N characters. Use the resulting BED as a Genrich -E mask after reviewing its coordinates.",
      "baseCommand": [
        "taf-genrich",
        "findNs.py"
      ],
      "inputs": [
        {
          "id": "fasta",
          "label": "Reference FASTA",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the sequence identifiers and runs of ambiguous bases.\nValue: One FASTA file, optionally gzip-compressed with a .gz suffix.\nIf omitted: This task requires reference content.\nConditions: The identifier is the text before the first space in each header. Multiline records and lowercase n are supported.\nExample: Use toy.fa."
        },
        {
          "id": "bed_name",
          "label": "BED destination",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 2,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the reference gap intervals.\nValue: A fresh non-hidden relative basename, or a literal dash for plain stdout.\nIf omitted: The helper requires an output argument, even when streaming.\nConditions: A named .gz suffix selects gzip text output. An empty file can mean no qualifying intervals.\nExample: Use gaps.bed, gaps.bed.gz, or -."
        },
        {
          "id": "minimum_run",
          "label": "Minimum consecutive Ns",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3
          },
          "doc": "Purpose: Select long enough ambiguous runs for the BED report.\nValue: An integer count of bases. Choose a positive count for a meaningful minimum.\nIf omitted: The release uses 100 bp.\nConditions: Internal runs of upper- or lowercase N have zero-based, end-exclusive BED coordinates. At the sequence end this version uses the final base index as the end and counts the run one base short. A terminal run exactly at the cutoff can be omitted.\nExample: Use 3 to inspect a short toy reference."
        }
      ],
      "stdout": ".genrich.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "A dash in the output field sends BED3 text to stdout. Otherwise read the named output. Internal runs of upper- or lowercase N have zero-based, end-exclusive BED coordinates. At the sequence end this version uses the final base index as the end and counts the run one base short. A terminal run exactly at the cutoff can be omitted.",
          "outputBinding": {
            "glob": ".genrich.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Diagnostic stream",
          "type": "File",
          "doc": "Read stderr for the number of FASTA records, minimum run length and count of intervals. A zero count can be successful.",
          "outputBinding": {
            "glob": ".genrich.stderr"
          }
        },
        {
          "id": "beds",
          "label": "Named gap BED",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "A dash in the output field sends BED3 text to stdout. Otherwise read the named output. Internal runs of upper- or lowercase N have zero-based, end-exclusive BED coordinates. At the sequence end this version uses the final base index as the end and counts the run one base short. A terminal run exactly at the cutoff can be omitted.",
          "outputBinding": {
            "glob": "[!.]*"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused for named files and queries."
        },
        "stdout": {
          "role": "data",
          "doc": "A dash in the output field sends BED3 text to stdout. Otherwise read the named output. Internal runs of upper- or lowercase N have zero-based, end-exclusive BED coordinates. At the sequence end this version uses the final base index as the end and counts the run one base short. A terminal run exactly at the cutoff can be omitted."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for the number of FASTA records, minimum run length and count of intervals. A zero count can be successful."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Tagged launcher, fixed native source and local offline runs with named and streamed products."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/docs/help.md"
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
                "input": "bed_name"
              },
              {
                "input": "minimum_run"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "named",
            "label": "Write a named BED",
            "doc": "Identify reference gaps using the default 100-base minimum.",
            "kind": "generation",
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
                "input": "bed_name"
              },
              {
                "input": "minimum_run"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "bed_name"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Identify reference gaps using the default 100-base minimum.",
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
                      "location": "toy.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "bed_name"
                    },
                    "value": "gaps.bed"
                  }
                ]
              },
              {
                "key": "short-runs",
                "doc": "Collect the short internal run and inspect the terminal-coordinate convention.",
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
                      "location": "toy.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "bed_name"
                    },
                    "value": "gaps.bed"
                  },
                  {
                    "ref": {
                      "input": "minimum_run"
                    },
                    "value": 3
                  }
                ]
              },
              {
                "key": "no-intervals",
                "doc": "Count the input record and produce an empty file when it contains no Ns.",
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
                      "location": "plain.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "bed_name"
                    },
                    "value": "gaps.bed"
                  },
                  {
                    "ref": {
                      "input": "minimum_run"
                    },
                    "value": 1
                  }
                ]
              },
              {
                "key": "compressed",
                "doc": "Read a named gzip FASTA and decompress the resulting BED for inspection.",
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
                      "location": "toy.fa.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "bed_name"
                    },
                    "value": "gaps.bed.gz"
                  },
                  {
                    "ref": {
                      "input": "minimum_run"
                    },
                    "value": 3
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
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "bed_name"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "bed_name"
                      },
                      "value": "-"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/findNs.py",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-help-01/findNs-package.json",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "bed-file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/findNs.py",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-help-01/findNs-package.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "stdout",
            "label": "Write BED to standard output",
            "doc": "Read the gap intervals from stdout and the sequence and interval counts from stderr.",
            "kind": "generation",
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
                "input": "bed_name"
              },
              {
                "input": "minimum_run"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "bed_name"
              },
              {
                "input": "minimum_run"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the gap intervals from stdout and the sequence and interval counts from stderr.",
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
                      "location": "toy.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "bed_name"
                    },
                    "value": "-"
                  },
                  {
                    "ref": {
                      "input": "minimum_run"
                    },
                    "value": 3
                  }
                ]
              },
              {
                "key": "terminal",
                "doc": "Inspect the release's terminal-run convention on a four-N suffix.",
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
                      "location": "terminal.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "bed_name"
                    },
                    "value": "-"
                  },
                  {
                    "ref": {
                      "input": "minimum_run"
                    },
                    "value": 3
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
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "bed_name"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "bed_name"
                      },
                      "value": "-"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/findNs.py",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-help-01/findNs-package.json",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "bed-file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/findNs.py",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-help-01/findNs-package.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "A dash in the output field sends BED3 text to stdout. Otherwise read the named output. Internal runs of upper- or lowercase N have zero-based, end-exclusive BED coordinates. At the sequence end this version uses the final base index as the end and counts the run one base short. A terminal run exactly at the cutoff can be omitted.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/findNs.py",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-help-01/findNs-package.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for the number of FASTA records, minimum run length and count of intervals. A zero count can be successful.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/findNs.py",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-help-01/findNs-package.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "bed-file",
            "label": "Reference-gap BED",
            "doc": "Internal runs of upper- or lowercase N have zero-based, end-exclusive BED coordinates. At the sequence end this version uses the final base index as the end and counts the run one base short. A terminal run exactly at the cutoff can be omitted. Named .gz files are compressed.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/findNs.py",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-help-01/findNs-package.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json"
            ],
            "when": {
              "op": "ne",
              "ref": {
                "input": "bed_name"
              },
              "value": "-"
            },
            "output": "beds"
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Result names, output headers, empty peaks, compression and diagnostic streams were checked on the fixed image. File contents and actual query-name grouping are runtime conditions."
        }
      },
      "stderr": ".genrich.stderr",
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
      "id": "#mask-stdin",
      "class": "CommandLineTool",
      "label": "Find reference gaps in a FASTA stream",
      "doc": "Locate reference intervals made of consecutive N characters. Use the resulting BED as a Genrich -E mask after reviewing its coordinates.",
      "baseCommand": [
        "taf-genrich",
        "findNs.py",
        "-"
      ],
      "inputs": [
        {
          "id": "stream",
          "label": "Reference FASTA",
          "type": "File",
          "taffish:inputRole": "input-path-or-stdin",
          "doc": "Purpose: Read the sequence identifiers and runs of ambiguous bases.\nValue: One finite uncompressed FASTA stream.\nIf omitted: This task requires reference content.\nConditions: The identifier is the text before the first space in each header. Multiline records and lowercase n are supported.\nExample: Use toy.fa."
        },
        {
          "id": "bed_name",
          "label": "BED destination",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 2,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the reference gap intervals.\nValue: A fresh non-hidden relative basename, or a literal dash for plain stdout.\nIf omitted: The helper requires an output argument, even when streaming.\nConditions: A named .gz suffix selects gzip text output. An empty file can mean no qualifying intervals.\nExample: Use gaps.bed, gaps.bed.gz, or -."
        },
        {
          "id": "minimum_run",
          "label": "Minimum consecutive Ns",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3
          },
          "doc": "Purpose: Select long enough ambiguous runs for the BED report.\nValue: An integer count of bases. Choose a positive count for a meaningful minimum.\nIf omitted: The release uses 100 bp.\nConditions: Internal runs of upper- or lowercase N have zero-based, end-exclusive BED coordinates. At the sequence end this version uses the final base index as the end and counts the run one base short. A terminal run exactly at the cutoff can be omitted.\nExample: Use 3 to inspect a short toy reference."
        }
      ],
      "stdout": ".genrich.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "A dash in the output field sends BED3 text to stdout. Otherwise read the named output. Internal runs of upper- or lowercase N have zero-based, end-exclusive BED coordinates. At the sequence end this version uses the final base index as the end and counts the run one base short. A terminal run exactly at the cutoff can be omitted.",
          "outputBinding": {
            "glob": ".genrich.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Diagnostic stream",
          "type": "File",
          "doc": "Read stderr for the number of FASTA records, minimum run length and count of intervals. A zero count can be successful.",
          "outputBinding": {
            "glob": ".genrich.stderr"
          }
        },
        {
          "id": "beds",
          "label": "Named gap BED",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "A dash in the output field sends BED3 text to stdout. Otherwise read the named output. Internal runs of upper- or lowercase N have zero-based, end-exclusive BED coordinates. At the sequence end this version uses the final base index as the end and counts the run one base short. A terminal run exactly at the cutoff can be omitted.",
          "outputBinding": {
            "glob": "[!.]*"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Send finite, uncompressed FASTA text. Compressed bytes on stdin can be silently read as zero records."
        },
        "stdout": {
          "role": "data",
          "doc": "A dash in the output field sends BED3 text to stdout. Otherwise read the named output. Internal runs of upper- or lowercase N have zero-based, end-exclusive BED coordinates. At the sequence end this version uses the final base index as the end and counts the run one base short. A terminal run exactly at the cutoff can be omitted."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for the number of FASTA records, minimum run length and count of intervals. A zero count can be successful."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Tagged launcher, fixed native source and local offline runs with named and streamed products."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/docs/help.md"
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
              },
              {
                "input": "bed_name"
              },
              {
                "input": "minimum_run"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "named",
            "label": "Write a named BED",
            "doc": "Identify reference gaps using the default 100-base minimum.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Redirect the selected finite, uncompressed FASTA file."
            },
            "inputs": [
              {
                "input": "stream"
              },
              {
                "input": "bed_name"
              },
              {
                "input": "minimum_run"
              }
            ],
            "common": [
              {
                "input": "stream"
              },
              {
                "input": "bed_name"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Identify reference gaps using the default 100-base minimum.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "toy.fa"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "bed_name"
                    },
                    "value": "gaps.bed"
                  }
                ]
              },
              {
                "key": "short-runs",
                "doc": "Collect the short internal run and inspect the terminal-coordinate convention.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "toy.fa"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "bed_name"
                    },
                    "value": "gaps.bed"
                  },
                  {
                    "ref": {
                      "input": "minimum_run"
                    },
                    "value": 3
                  }
                ]
              },
              {
                "key": "no-intervals",
                "doc": "Count the input record and produce an empty file when it contains no Ns.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "plain.fa"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream"
                    },
                    "value": {
                      "class": "File",
                      "location": "plain.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "bed_name"
                    },
                    "value": "gaps.bed"
                  },
                  {
                    "ref": {
                      "input": "minimum_run"
                    },
                    "value": 1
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
                        "input": "stream"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "bed_name"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "bed_name"
                      },
                      "value": "-"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/findNs.py",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-help-01/findNs-package.json",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "bed-file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/findNs.py",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-help-01/findNs-package.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "stdout",
            "label": "Write BED to standard output",
            "doc": "Read the gap intervals from stdout and the sequence and interval counts from stderr.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Redirect the selected finite, uncompressed FASTA file."
            },
            "inputs": [
              {
                "input": "stream"
              },
              {
                "input": "bed_name"
              },
              {
                "input": "minimum_run"
              }
            ],
            "common": [
              {
                "input": "stream"
              },
              {
                "input": "bed_name"
              },
              {
                "input": "minimum_run"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the gap intervals from stdout and the sequence and interval counts from stderr.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "toy.fa"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream"
                    },
                    "value": {
                      "class": "File",
                      "location": "toy.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "bed_name"
                    },
                    "value": "-"
                  },
                  {
                    "ref": {
                      "input": "minimum_run"
                    },
                    "value": 3
                  }
                ]
              },
              {
                "key": "terminal",
                "doc": "Inspect the release's terminal-run convention on a four-N suffix.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "terminal.fa"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream"
                    },
                    "value": {
                      "class": "File",
                      "location": "terminal.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "bed_name"
                    },
                    "value": "-"
                  },
                  {
                    "ref": {
                      "input": "minimum_run"
                    },
                    "value": 3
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
                      "op": "defined",
                      "ref": {
                        "input": "stream"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "bed_name"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "bed_name"
                      },
                      "value": "-"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/findNs.py",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-help-01/findNs-package.json",
                  "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "bed-file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/findNs.py",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-help-01/findNs-package.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "A dash in the output field sends BED3 text to stdout. Otherwise read the named output. Internal runs of upper- or lowercase N have zero-based, end-exclusive BED coordinates. At the sequence end this version uses the final base index as the end and counts the run one base short. A terminal run exactly at the cutoff can be omitted.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/findNs.py",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-help-01/findNs-package.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for the number of FASTA records, minimum run length and count of intervals. A zero count can be successful.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/findNs.py",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-help-01/findNs-package.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "bed-file",
            "label": "Reference-gap BED",
            "doc": "Internal runs of upper- or lowercase N have zero-based, end-exclusive BED coordinates. At the sequence end this version uses the final base index as the end and counts the run one base short. A terminal run exactly at the cutoff can be omitted. Named .gz files are compressed.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/source/upstream/findNs.py",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-help-01/findNs-package.json",
              "../../../../../../logs/bio/tools/genrich/0.6.2-r1/rev-1/native-01/observations.json"
            ],
            "when": {
              "op": "ne",
              "ref": {
                "input": "bed_name"
              },
              "value": "-"
            },
            "output": "beds"
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Result names, output headers, empty peaks, compression and diagnostic streams were checked on the fixed image. File contents and actual query-name grouping are runtime conditions."
        }
      },
      "stderr": ".genrich.stderr",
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
