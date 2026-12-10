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
  "taffish:entryBasis": "The tagged launcher exposes one GenomeScope-owned CLI, genomescope.R. The package and native help/version controls, compile preview and histogram tasks cover this command. The release's help also documents implicit option forwarding and the explicit -- separator.",
  "taffish:app": {
    "repository": "https://github.com/taffish/genomescope",
    "name": "genomescope",
    "version": "2.1.0-r1",
    "command": "taf-genomescope"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a GenomeScope task",
      "doc": "Read the package guide and choose a release-specific query or histogram fit.",
      "baseCommand": [
        "taf-genomescope",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the wrapper syntax, upstream selector, histogram requirements and filenames.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Diagnostic stream",
          "type": "File",
          "doc": "Read capture.stderr for native or launcher errors, then check the reported status and expected products.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. GenomeScope reads its numeric histogram from a named file."
        },
        "stdout": {
          "role": "data",
          "doc": "Read the wrapper syntax, upstream selector, histogram requirements and filenames."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read capture.stderr for native or launcher errors, then check the reported status and expected products."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Outputs for this task were checked against the tagged source and local fixed-image runs.",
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
          "evidence": "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf"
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
            "#fit"
          ]
        },
        "aliases": [],
        "groups": [],
        "rules": [],
        "scenarios": [
          {
            "key": "read",
            "label": "Choose a GenomeScope task",
            "doc": "Read the package guide and choose a release-specific query or histogram fit.",
            "kind": "navigation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This query takes no data."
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
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/wrapper-01/host---help/stdout"
            ],
            "examples": [
              {
                "key": "show",
                "doc": "Read the wrapper syntax, upstream selector, histogram requirements and filenames.",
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
            "doc": "Read the wrapper syntax, upstream selector, histogram requirements and filenames.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/wrapper-01/host---help/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read capture.stderr for native or launcher errors, then check the reported status and expected products.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/wrapper-01/host---help/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "All declared destinations are collected. Input file content, rate-vector length, available bins and fit quality require runtime inspection."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#package-version",
      "class": "CommandLineTool",
      "label": "Identify the TAFFISH package",
      "doc": "Read the precise package version including its revision.",
      "baseCommand": [
        "taf-genomescope",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The host prints package version 2.1.0-r1.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Diagnostic stream",
          "type": "File",
          "doc": "Read capture.stderr for native or launcher errors, then check the reported status and expected products.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. GenomeScope reads its numeric histogram from a named file."
        },
        "stdout": {
          "role": "data",
          "doc": "The host prints package version 2.1.0-r1."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read capture.stderr for native or launcher errors, then check the reported status and expected products."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Outputs for this task were checked against the tagged source and local fixed-image runs.",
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
          "evidence": "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf"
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
            "doc": "Read the precise package version including its revision.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This query takes no data."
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
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/wrapper-01/host---version/stdout"
            ],
            "examples": [
              {
                "key": "show",
                "doc": "The host prints package version 2.1.0-r1.",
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
            "doc": "The host prints package version 2.1.0-r1.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/wrapper-01/host---version/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read capture.stderr for native or launcher errors, then check the reported status and expected products.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/wrapper-01/host---version/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "All declared destinations are collected. Input file content, rate-vector length, available bins and fit quality require runtime inspection."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#preview",
      "class": "CommandLineTool",
      "label": "Preview a histogram invocation",
      "doc": "Print the backend command for one named input and result directory before running a fit.",
      "baseCommand": [
        "taf-genomescope",
        "--compile",
        "genomescope.R",
        "-i",
        "counts.hist",
        "-o",
        "fit"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the image and the arguments after genomescope.R. The preview does not need a histogram file.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Diagnostic stream",
          "type": "File",
          "doc": "Read capture.stderr for native or launcher errors, then check the reported status and expected products.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. GenomeScope reads its numeric histogram from a named file."
        },
        "stdout": {
          "role": "data",
          "doc": "Read the image and the arguments after genomescope.R. The preview does not need a histogram file."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read capture.stderr for native or launcher errors, then check the reported status and expected products."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Outputs for this task were checked against the tagged source and local fixed-image runs.",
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
          "evidence": "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf"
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
            "label": "Preview a histogram invocation",
            "doc": "Print the backend command for one named input and result directory before running a fit.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This query takes no data."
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
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/wrapper-01/result.json"
            ],
            "examples": [
              {
                "key": "show",
                "doc": "Read the image and the arguments after genomescope.R. The preview does not need a histogram file.",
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
            "doc": "Read the image and the arguments after genomescope.R. The preview does not need a histogram file.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/wrapper-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read capture.stderr for native or launcher errors, then check the reported status and expected products.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/wrapper-01/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "All declared destinations are collected. Input file content, rate-vector length, available bins and fit quality require runtime inspection."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#native-help",
      "class": "CommandLineTool",
      "label": "Read GenomeScope options",
      "doc": "Print the actual program's complete option and alias list.",
      "baseCommand": [
        "taf-genomescope",
        "genomescope.R",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the histogram arguments, coverage controls, fit settings and simulation flags.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Diagnostic stream",
          "type": "File",
          "doc": "Read capture.stderr for native or launcher errors, then check the reported status and expected products.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. GenomeScope reads its numeric histogram from a named file."
        },
        "stdout": {
          "role": "data",
          "doc": "Read the histogram arguments, coverage controls, fit settings and simulation flags."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read capture.stderr for native or launcher errors, then check the reported status and expected products."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Outputs for this task were checked against the tagged source and local fixed-image runs.",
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
          "evidence": "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf"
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
            "label": "Read GenomeScope options",
            "doc": "Print the actual program's complete option and alias list.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This query takes no data."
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
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-help-01/native-help.stdout"
            ],
            "examples": [
              {
                "key": "show",
                "doc": "Read the histogram arguments, coverage controls, fit settings and simulation flags.",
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
            "doc": "Read the histogram arguments, coverage controls, fit settings and simulation flags.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-help-01/native-help.stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read capture.stderr for native or launcher errors, then check the reported status and expected products.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-help-01/native-help.stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "All declared destinations are collected. Input file content, rate-vector length, available bins and fit quality require runtime inspection."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#native-version",
      "class": "CommandLineTool",
      "label": "Read the native version string",
      "doc": "Read the short version label from the installed R executable.",
      "baseCommand": [
        "taf-genomescope",
        "genomescope.R",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The executable prints GenomeScope 2.0. Package metadata and the JSON report identify upstream version 2.1.0.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Diagnostic stream",
          "type": "File",
          "doc": "Read capture.stderr for native or launcher errors, then check the reported status and expected products.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. GenomeScope reads its numeric histogram from a named file."
        },
        "stdout": {
          "role": "data",
          "doc": "The executable prints GenomeScope 2.0. Package metadata and the JSON report identify upstream version 2.1.0."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read capture.stderr for native or launcher errors, then check the reported status and expected products."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Outputs for this task were checked against the tagged source and local fixed-image runs.",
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
          "evidence": "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf"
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
            "label": "Read the native version string",
            "doc": "Read the short version label from the installed R executable.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This query takes no data."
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
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-help-01/native-version.stdout"
            ],
            "examples": [
              {
                "key": "show",
                "doc": "The executable prints GenomeScope 2.0. Package metadata and the JSON report identify upstream version 2.1.0.",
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
            "doc": "The executable prints GenomeScope 2.0. Package metadata and the JSON report identify upstream version 2.1.0.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-help-01/native-version.stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read capture.stderr for native or launcher errors, then check the reported status and expected products.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-help-01/native-version.stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "All declared destinations are collected. Input file content, rate-vector length, available bins and fit quality require runtime inspection."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#fit",
      "class": "CommandLineTool",
      "label": "Model a k-mer count histogram",
      "doc": "Fit a reference-free model from counted k-mers. Choose a standard fit, ploidy, diagnostic output or simulation comparison below.",
      "baseCommand": [
        "taf-genomescope",
        "genomescope.R"
      ],
      "inputs": [
        {
          "id": "histogram",
          "label": "K-mer count histogram",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--input",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the spectrum used for the model.\nValue: A headerless whitespace-delimited table with two numeric columns: depth and number of distinct k-mers at that depth.\nIf omitted: The launcher prints usage and produces no model if this file or the output name is absent.\nConditions: Use ordered bins starting at depth 1, with enough rows to find the low-depth valley and peaks. The script initially removes the terminal row. A leading zero row failed on the release fixture. Supply a local file; a literal dash failed as a filename.\nExample: reference.hist, counted with k=21.",
          "taffish:cli": {
            "origin": "local",
            "long": "--input",
            "short": "-i"
          }
        },
        {
          "id": "destination",
          "label": "Result directory",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Collect the fit, plots and optional reports in one directory.\nValue: One new, plain relative directory name in the job working directory. Spaces are supported.\nIf omitted: Without an output name the release prints usage and writes no report.\nConditions: Choose a fresh basename without wildcards, path separators or shell expansion. The parent must exist. A rerun may replace reports or append simulation rows. capture.stdout and capture.stderr are reserved by this form.\nExample: fit results",
          "taffish:cli": {
            "origin": "local",
            "long": "--output",
            "short": "-o"
          }
        },
        {
          "id": "ploidy",
          "label": "Model ploidy",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--ploidy"
          },
          "doc": "Purpose: Choose the assumed number of chromosome copies in the model.\nValue: An integer from 1 through 6.\nIf omitted: The release uses 2.\nConditions: Use a ploidy justified for the sample. The selected value determines the available topologies and rate vector length.\nExample: 4 for a tetraploid model.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ploidy",
            "short": "-p"
          }
        },
        {
          "id": "kmer_length",
          "label": "Length of the counted k-mers",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--kmer_length"
          },
          "doc": "Purpose: Tell the model which k was used to build this histogram.\nValue: A positive integer in bases.\nIf omitted: The release uses 21.\nConditions: Read k from the counting procedure; the histogram itself does not encode it.\nExample: 21 for the supplied k=21 histogram.",
          "taffish:cli": {
            "origin": "local",
            "long": "--kmer_length",
            "short": "-k"
          }
        },
        {
          "id": "prefix",
          "label": "Report name prefix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--name_prefix",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Distinguish the standard files created for this fit.\nValue: A single basename. GenomeScope appends an underscore to a nonempty prefix.\nIf omitted: Standard filenames have no prefix.\nConditions: Keep the prefix within the chosen directory. The fitted-histogram pair always uses fixed names. The simulation table follows its own naming rule.\nExample: trial A produces trial A_summary.txt.",
          "taffish:cli": {
            "origin": "local",
            "long": "--name_prefix",
            "short": "-n"
          }
        },
        {
          "id": "peak",
          "label": "Initial k-mer coverage",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--lambda"
          },
          "doc": "Purpose: Start the fit from a specified single-copy coverage estimate.\nValue: A positive integer depth or -1 for automatic starts. The native spellings -l, --lambda, --kcov and --kmercov select this same input.\nIf omitted: The release tests candidate starts using the histogram peak and ploidy.\nConditions: This is an initial guess. Read fitted coverage from the final model.\nExample: 18 on the numeric model fixtures.",
          "taffish:cli": {
            "origin": "local",
            "long": "--lambda",
            "short": "-l"
          }
        },
        {
          "id": "max_coverage",
          "label": "Largest coverage used in the fit",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--max_kmercov"
          },
          "doc": "Purpose: Exclude high-depth bins when fitting the model.\nValue: A positive integer depth or -1 for the automatic upper cutoff.\nIf omitted: The fit uses its retained histogram range after the initial terminal-row removal.\nConditions: Leave enough retained bins after the error valley to fit. The released solver caps each x/y fit slice at 2,000 bins.\nExample: 120 on the release histogram.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max_kmercov",
            "short": "-m"
          }
        },
        {
          "id": "verbose",
          "label": "Record intermediate fits",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--verbose"
          },
          "doc": "Purpose: Print fitting attempts and write per-round directories for candidates that converge.\nValue: An on/off switch with no following argument.\nIf omitted: Only normal progress and final products are requested.\nConditions: Round directories increase output size. Inspect the top-level files for the selected fit.\nExample: Enable --verbose.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose"
          }
        },
        {
          "id": "hide_unique",
          "label": "Hide the unique-sequence trace",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--no_unique_sequence"
          },
          "doc": "Purpose: Remove the yellow unique-sequence line from the plots.\nValue: An on/off switch with no following argument.\nIf omitted: The unique-sequence line is eligible for display.\nConditions: This changes the plots; the text and JSON outputs still report unique length.\nExample: Enable --no_unique_sequence.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no_unique_sequence"
          }
        },
        {
          "id": "json_report",
          "label": "Write the structured report",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--json_report"
          },
          "doc": "Purpose: Add the resolved inputs, model and estimates as a JSON report.\nValue: An on/off switch with no following argument.\nIf omitted: Standard plots, model, summary and progress are still written after a successful fit.\nConditions: Check the unit of each field. Heterozygosity in JSON is a proportion. Some higher-ploidy bounds can be null.\nExample: Enable --json_report.",
          "taffish:cli": {
            "origin": "local",
            "long": "--json_report"
          }
        },
        {
          "id": "topology",
          "label": "Model topology",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--topology"
          },
          "doc": "Purpose: Fit the general model, select one numbered topology or compare all numbered topologies.\nValue: 0 selects the general model; -1 searches numbered alternatives. For ploidy 1 through 6 the highest numbered topology is 1, 1, 1, 2, 5 and 16, respectively.\nIf omitted: The release uses topology 0.\nConditions: Rate vector lengths differ between the general and numbered models. An unsupported topology can leave partial plots and summaries.\nExample: -1 compares both numbered tetraploid topologies.",
          "taffish:cli": {
            "origin": "local",
            "long": "--topology",
            "short": "-t"
          }
        },
        {
          "id": "repetitiveness",
          "label": "Initial repetitiveness",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--initial_repetitiveness"
          },
          "doc": "Purpose: Supply the starting value of the repeat parameter d.\nValue: A proportion from 0 through 1, or -1 for the native starting value.\nIf omitted: The release starts d at 0.10.\nConditions: This seeds the optimization; inspect the fitted d or the repetitiveness field afterward.\nExample: 0.1",
          "taffish:cli": {
            "origin": "local",
            "long": "--initial_repetitiveness"
          }
        },
        {
          "id": "rates",
          "label": "Initial heterozygosity rates",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--initial_heterozygosities",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Initialize nucleotide-rate coefficients in model order.\nValue: One comma-separated argument of numbers in [0.00001,1], or the literal -1 for the built-in starts.\nIf omitted: The solver tries its built-in starting vectors.\nConditions: At ploidy 1 omit the vector or use -1. For ploidies 1–6, topology 0 uses 0,1,2,4,6,10 rates. Numbered and searched topologies use 0,1,2,3,4,5. A length mismatch stops the run.\nExample: 0.0015,0.0035 supplies both triploid starting rates.",
          "taffish:cli": {
            "origin": "local",
            "long": "--initial_heterozygosities"
          }
        },
        {
          "id": "transform",
          "label": "Histogram weighting exponent",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--transform_exp"
          },
          "doc": "Purpose: Weight each bin count by depth raised to this exponent for fitting.\nValue: An integer exponent; 0 uses unweighted counts.\nIf omitted: The release uses 1.\nConditions: Changing the weighting can change the fitted values and low-depth valley.\nExample: 0 for an unweighted fit.",
          "taffish:cli": {
            "origin": "local",
            "long": "--transform_exp"
          }
        },
        {
          "id": "testing",
          "label": "Write simulation comparison data",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--testing"
          },
          "doc": "Purpose: Add one headerless tab-separated row with model estimates for simulation checks.\nValue: An on/off switch with no following argument.\nIf omitted: The simulation table is omitted.\nConditions: Without reference parameters the fixed name is SIMULATED_testing.tsv and rows append. With reference parameters the output uses the optional prefix; column layout depends on ploidy and topology.\nExample: Enable --testing.",
          "taffish:cli": {
            "origin": "local",
            "long": "--testing"
          }
        },
        {
          "id": "true_params",
          "label": "Known simulation parameters",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "--true_params",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Record known values alongside the estimates for a simulated histogram.\nValue: One comma-separated numeric argument: known repetitiveness, then topology-appropriate rates, then known topology.\nIf omitted: With testing enabled the file contains estimates alone.\nConditions: Use with --testing. For ploidy 1 and 2 a supplied vector changes naming when a prefix exists, but adds no reference columns. At ploidy 3–6 supplying a vector rewrites the table. Give the full vector in its expected order.\nExample: 0.10,0.0015,0.0035,0 for a general triploid simulation.",
          "taffish:cli": {
            "origin": "local",
            "long": "--true_params"
          }
        },
        {
          "id": "trace",
          "label": "Trace solver iterations",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "--trace_flag"
          },
          "doc": "Purpose: Print the nonlinear solver's successive residual sums of squares and parameter estimates.\nValue: An on/off switch with no following argument.\nIf omitted: Iteration-level output is suppressed.\nConditions: Read capture.stdout. This switch alone does not request verbose round directories.\nExample: Enable --trace_flag.",
          "taffish:cli": {
            "origin": "local",
            "long": "--trace_flag"
          }
        },
        {
          "id": "rounds",
          "label": "Number of fitting rounds",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "--num_rounds"
          },
          "doc": "Purpose: Set the number of attempts using successively trimmed input windows.\nValue: A positive integer.\nIf omitted: The release tries 4 rounds.\nConditions: Zero skips the fitting loop and can leave partial files. More rounds cost time and need enough usable bins.\nExample: 1 for the generated-count controls.",
          "taffish:cli": {
            "origin": "local",
            "long": "--num_rounds"
          }
        },
        {
          "id": "fitted",
          "label": "Export fitted multiplicity probabilities",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "--fitted_hist"
          },
          "doc": "Purpose: Write a fitted-histogram graphic and a multiplicity lookup table for ploidy 1 or 2.\nValue: An on/off switch with no following argument.\nIf omitted: The fitted-histogram pair is omitted.\nConditions: The native program skips these extra files above ploidy 2. A prefix does not rename either file.\nExample: Enable --fitted_hist.",
          "taffish:cli": {
            "origin": "local",
            "long": "--fitted_hist"
          }
        },
        {
          "id": "shift",
          "label": "Bin shift between rounds",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--start_shift"
          },
          "doc": "Purpose: Move the left edge of the histogram window between attempts.\nValue: A nonnegative integer number of bins.\nIf omitted: The release shifts by 5.\nConditions: The shift is applied after an attempt, so its effect needs at least two rounds. A large shift can exhaust the available bins.\nExample: 2 for a two-round fit.",
          "taffish:cli": {
            "origin": "local",
            "long": "--start_shift"
          }
        },
        {
          "id": "error_bins",
          "label": "Initial low-depth search window",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "--typical_error"
          },
          "doc": "Purpose: Find the first valley by comparing transformed counts across the leading depth bins.\nValue: A positive integer number of bins.\nIf omitted: The release uses the first 15 bins.\nConditions: It is a bin count. Ensure the retained histogram covers the requested window and contains a usable peak.\nExample: 10 on the release fixture.",
          "taffish:cli": {
            "origin": "local",
            "long": "--typical_error"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read capture.stdout for the input, ploidy, k and convergence messages. With --trace_flag it also includes numerical iterations. In this release the terminal value labeled model fit is the fitted bias coefficient (JSON dup). Read the Model Fit row in summary.txt or the model_fit fields in report.json for the fraction of k-mers modeled.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Diagnostic stream",
          "type": "File",
          "doc": "Read capture.stderr for native or launcher errors, then check the reported status and expected products.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "report_directory",
          "label": "GenomeScope results",
          "type": "Directory",
          "doc": "On convergence open summary.txt for length ranges, heterozygosity, model fit and error rate, model.txt for coefficients and progress.txt for the completed rounds. The four standard plots have linear, logarithmic and transformed views. A nonempty name adds an underscore before these filenames.",
          "outputBinding": {
            "glob": "$(inputs.destination)"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. GenomeScope reads its numeric histogram from a named file."
        },
        "stdout": {
          "role": "diagnostic",
          "doc": "Read capture.stdout for the input, ploidy, k and convergence messages. With --trace_flag it also includes numerical iterations. In this release the terminal value labeled model fit is the fitted bias coefficient (JSON dup). Read the Model Fit row in summary.txt or the model_fit fields in report.json for the fraction of k-mers modeled."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read capture.stderr for native or launcher errors, then check the reported status and expected products."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Outputs for this task were checked against the tagged source and local fixed-image runs."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf"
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
                "input": "histogram"
              },
              {
                "input": "destination"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "kmer_length"
              },
              {
                "input": "prefix"
              },
              {
                "input": "peak"
              },
              {
                "input": "max_coverage"
              },
              {
                "input": "verbose"
              },
              {
                "input": "hide_unique"
              },
              {
                "input": "json_report"
              },
              {
                "input": "topology"
              },
              {
                "input": "repetitiveness"
              },
              {
                "input": "rates"
              },
              {
                "input": "transform"
              },
              {
                "input": "testing"
              },
              {
                "input": "true_params"
              },
              {
                "input": "trace"
              },
              {
                "input": "rounds"
              },
              {
                "input": "fitted"
              },
              {
                "input": "shift"
              },
              {
                "input": "error_bins"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "result-name",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ne",
                  "ref": {
                    "input": "destination"
                  },
                  "value": ""
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "destination"
                  },
                  "value": "-"
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "destination"
                  },
                  "value": "."
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "destination"
                  },
                  "value": ".."
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "destination"
                  },
                  "value": "capture.stdout"
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "destination"
                  },
                  "value": "capture.stderr"
                }
              ]
            },
            "doc": "Supply a fresh result directory distinct from the runner capture files.",
            "evidence": [
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/genomescope.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/nls_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/estimate_genome_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/report_results.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-help-01/native-help.stdout",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "positive-kmer_length",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "kmer_length"
              },
              "value": 0
            },
            "doc": "Set kmer_length to a positive integer.",
            "evidence": [
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/genomescope.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/nls_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/estimate_genome_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/report_results.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-help-01/native-help.stdout",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-01/observations.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "kmer_length"
              }
            }
          },
          {
            "key": "positive-rounds",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "rounds"
              },
              "value": 0
            },
            "doc": "Set rounds to a positive integer.",
            "evidence": [
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/genomescope.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/nls_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/estimate_genome_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/report_results.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-help-01/native-help.stdout",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-01/observations.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "rounds"
              }
            }
          },
          {
            "key": "positive-error_bins",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "error_bins"
              },
              "value": 0
            },
            "doc": "Set error_bins to a positive integer.",
            "evidence": [
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/genomescope.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/nls_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/estimate_genome_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/report_results.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-help-01/native-help.stdout",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-01/observations.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "error_bins"
              }
            }
          },
          {
            "key": "coverage-peak",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "peak"
                  },
                  "value": -1
                },
                {
                  "op": "gt",
                  "ref": {
                    "input": "peak"
                  },
                  "value": 0
                }
              ]
            },
            "doc": "Choose automatic (-1) or a positive depth.",
            "evidence": [
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/genomescope.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/nls_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/estimate_genome_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/report_results.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-help-01/native-help.stdout",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-01/observations.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "peak"
              }
            }
          },
          {
            "key": "coverage-max_coverage",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "max_coverage"
                  },
                  "value": -1
                },
                {
                  "op": "gt",
                  "ref": {
                    "input": "max_coverage"
                  },
                  "value": 0
                }
              ]
            },
            "doc": "Choose automatic (-1) or a positive depth.",
            "evidence": [
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/genomescope.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/nls_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/estimate_genome_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/report_results.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-help-01/native-help.stdout",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-01/observations.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "max_coverage"
              }
            }
          },
          {
            "key": "range-ploidy",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "gt",
                  "ref": {
                    "input": "ploidy"
                  },
                  "value": 0
                },
                {
                  "op": "lt",
                  "ref": {
                    "input": "ploidy"
                  },
                  "value": 7
                }
              ]
            },
            "doc": "Choose ploidy 1 through 6.",
            "evidence": [
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/genomescope.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/nls_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/estimate_genome_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/report_results.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-help-01/native-help.stdout",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-01/observations.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "ploidy"
              }
            }
          },
          {
            "key": "valid-shift",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "lt",
                "ref": {
                  "input": "shift"
                },
                "value": 0
              }
            },
            "doc": "Choose a nonnegative number of bins.",
            "evidence": [
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/genomescope.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/nls_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/estimate_genome_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/report_results.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-help-01/native-help.stdout",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-01/observations.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "shift"
              }
            }
          },
          {
            "key": "initial-repeat",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "repetitiveness"
                  },
                  "value": -1
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "lt",
                        "ref": {
                          "input": "repetitiveness"
                        },
                        "value": 0
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "gt",
                        "ref": {
                          "input": "repetitiveness"
                        },
                        "value": 1
                      }
                    }
                  ]
                }
              ]
            },
            "doc": "Choose -1 or a repeat proportion between zero and one.",
            "evidence": [
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/genomescope.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/nls_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/estimate_genome_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/report_results.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-help-01/native-help.stdout",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-01/observations.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "repetitiveness"
              }
            }
          },
          {
            "key": "topology-low",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "topology"
              },
              "value": -2
            },
            "doc": "Choose -1, 0 or an available positive topology.",
            "evidence": [
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/genomescope.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/nls_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/estimate_genome_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/report_results.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-help-01/native-help.stdout",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-01/observations.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "topology"
              }
            }
          },
          {
            "key": "topology-through-1",
            "severity": "error",
            "assert": {
              "op": "lt",
              "ref": {
                "input": "topology"
              },
              "value": 2
            },
            "doc": "The selected ploidy allows numbered topologies through 1.",
            "evidence": [
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/genomescope.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/nls_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/estimate_genome_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/report_results.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-help-01/native-help.stdout",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-01/observations.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "topology"
                  }
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "ploidy"
                      },
                      "value": 1
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "ploidy"
                      },
                      "value": 2
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "ploidy"
                      },
                      "value": 3
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "ploidy"
                        }
                      }
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "topology-through-2",
            "severity": "error",
            "assert": {
              "op": "lt",
              "ref": {
                "input": "topology"
              },
              "value": 3
            },
            "doc": "The selected ploidy allows numbered topologies through 2.",
            "evidence": [
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/genomescope.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/nls_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/estimate_genome_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/report_results.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-help-01/native-help.stdout",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-01/observations.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "topology"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "ploidy"
                  },
                  "value": 4
                }
              ]
            }
          },
          {
            "key": "topology-through-5",
            "severity": "error",
            "assert": {
              "op": "lt",
              "ref": {
                "input": "topology"
              },
              "value": 6
            },
            "doc": "The selected ploidy allows numbered topologies through 5.",
            "evidence": [
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/genomescope.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/nls_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/estimate_genome_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/report_results.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-help-01/native-help.stdout",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-01/observations.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "topology"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "ploidy"
                  },
                  "value": 5
                }
              ]
            }
          },
          {
            "key": "topology-through-16",
            "severity": "error",
            "assert": {
              "op": "lt",
              "ref": {
                "input": "topology"
              },
              "value": 17
            },
            "doc": "The selected ploidy allows numbered topologies through 16.",
            "evidence": [
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/genomescope.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/nls_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/estimate_genome_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/report_results.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-help-01/native-help.stdout",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-01/observations.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "topology"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "ploidy"
                  },
                  "value": 6
                }
              ]
            }
          },
          {
            "key": "fitted-ploidy",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "ploidy"
                  },
                  "value": 1
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "ploidy"
                  },
                  "value": 2
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "ploidy"
                    }
                  }
                }
              ]
            },
            "doc": "The fitted histogram and lookup table are produced only for ploidy 1 and 2.",
            "evidence": [
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/genomescope.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/nls_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/estimate_genome_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/report_results.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-help-01/native-help.stdout",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-01/observations.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "fitted"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "fitted"
                  },
                  "value": true
                }
              ]
            }
          },
          {
            "key": "testing-required",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "testing"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "testing"
                  },
                  "value": true
                }
              ]
            },
            "doc": "Enable simulation output when giving reference parameters.",
            "evidence": [
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/genomescope.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/nls_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/estimate_genome_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/report_results.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-help-01/native-help.stdout",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-01/observations.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "true_params"
              }
            }
          },
          {
            "key": "haploid-rates",
            "severity": "error",
            "assert": {
              "op": "eq",
              "ref": {
                "input": "rates"
              },
              "value": "-1"
            },
            "doc": "The haploid model has zero heterozygosity coefficients. Omit the vector or choose the automatic sentinel.",
            "evidence": [
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/genomescope.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/nls_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/estimate_genome_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/report_results.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-help-01/native-help.stdout",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-01/observations.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "rates"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "ploidy"
                  },
                  "value": 1
                }
              ]
            }
          },
          {
            "key": "nonempty-rates",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "rates"
              },
              "value": ""
            },
            "doc": "Supply a numeric comma-separated word.",
            "evidence": [
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/genomescope.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/nls_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/estimate_genome_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/report_results.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-help-01/native-help.stdout",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-01/observations.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "rates"
              }
            }
          },
          {
            "key": "nonempty-true_params",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "true_params"
              },
              "value": ""
            },
            "doc": "Supply a numeric comma-separated word.",
            "evidence": [
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/genomescope.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/nls_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/estimate_genome_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/report_results.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-help-01/native-help.stdout",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-01/observations.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "true_params"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "standard",
            "label": "Fit a counted histogram",
            "doc": "Use the defaults for a reference-free diploid fit of a k=21 histogram.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "histogram"
              },
              {
                "input": "destination"
              },
              {
                "input": "kmer_length"
              },
              {
                "input": "prefix"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "peak"
              },
              {
                "input": "max_coverage"
              },
              {
                "input": "repetitiveness"
              },
              {
                "input": "rates"
              },
              {
                "input": "rounds"
              }
            ],
            "common": [
              {
                "input": "histogram"
              },
              {
                "input": "destination"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the defaults for a reference-free diploid fit of a k=21 histogram.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "histogram"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.hist"
                    }
                  },
                  {
                    "ref": {
                      "input": "destination"
                    },
                    "value": "fit"
                  }
                ]
              },
              {
                "key": "named",
                "doc": "Use distinct filenames and a destination with spaces.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "histogram"
                    },
                    "value": {
                      "class": "File",
                      "location": "counts sample.hist"
                    }
                  },
                  {
                    "ref": {
                      "input": "destination"
                    },
                    "value": "fit results"
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "trial A"
                  },
                  {
                    "ref": {
                      "input": "kmer_length"
                    },
                    "value": 21
                  }
                ]
              },
              {
                "key": "automatic",
                "doc": "Request the release's automatic peak, cutoff and starting values explicitly.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "histogram"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.hist"
                    }
                  },
                  {
                    "ref": {
                      "input": "destination"
                    },
                    "value": "fit"
                  },
                  {
                    "ref": {
                      "input": "peak"
                    },
                    "value": -1
                  },
                  {
                    "ref": {
                      "input": "max_coverage"
                    },
                    "value": -1
                  },
                  {
                    "ref": {
                      "input": "repetitiveness"
                    },
                    "value": -1.0
                  },
                  {
                    "ref": {
                      "input": "rates"
                    },
                    "value": "-1"
                  },
                  {
                    "ref": {
                      "input": "rounds"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-standard",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "histogram"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "destination"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/genomescope.R",
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/nls_peak.R",
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/estimate_genome_peak.R",
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/report_results.R",
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-help-01/native-help.stdout",
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "fit-tree"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/genomescope.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/nls_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/estimate_genome_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/report_results.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-help-01/native-help.stdout",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "structured",
            "label": "Export estimates as JSON",
            "doc": "Request parameters, estimates and model statistics in a machine-readable report.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "histogram"
              },
              {
                "input": "destination"
              },
              {
                "input": "json_report"
              },
              {
                "input": "prefix"
              },
              {
                "input": "max_coverage"
              },
              {
                "input": "rounds"
              }
            ],
            "common": [
              {
                "input": "histogram"
              },
              {
                "input": "destination"
              },
              {
                "input": "json_report"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Request parameters, estimates and model statistics in a machine-readable report.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "histogram"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.hist"
                    }
                  },
                  {
                    "ref": {
                      "input": "destination"
                    },
                    "value": "fit"
                  },
                  {
                    "ref": {
                      "input": "json_report"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "cutoff",
                "doc": "Restrict the fitted depth range to 120 and report the effective input options.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "histogram"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.hist"
                    }
                  },
                  {
                    "ref": {
                      "input": "destination"
                    },
                    "value": "fit"
                  },
                  {
                    "ref": {
                      "input": "json_report"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "max_coverage"
                    },
                    "value": 120
                  },
                  {
                    "ref": {
                      "input": "rounds"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-structured",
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
                            "input": "histogram"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "destination"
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
                            "input": "json_report"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "json_report"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/genomescope.R",
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/nls_peak.R",
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/estimate_genome_peak.R",
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/report_results.R",
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-help-01/native-help.stdout",
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "fit-tree",
              "json-file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/genomescope.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/nls_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/estimate_genome_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/report_results.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-help-01/native-help.stdout",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "model",
            "label": "Fit a specified ploidy and topology",
            "doc": "Choose a ploidy, use compatible starting rates and read the model actually selected.",
            "kind": "analysis",
            "level": "additional",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "histogram"
              },
              {
                "input": "destination"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "peak"
              },
              {
                "input": "topology"
              },
              {
                "input": "rounds"
              },
              {
                "input": "json_report"
              },
              {
                "input": "rates"
              },
              {
                "input": "kmer_length"
              }
            ],
            "common": [
              {
                "input": "histogram"
              },
              {
                "input": "destination"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "peak"
              },
              {
                "input": "topology"
              },
              {
                "input": "rounds"
              },
              {
                "input": "json_report"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose a ploidy, use compatible starting rates and read the model actually selected.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "histogram"
                    },
                    "value": {
                      "class": "File",
                      "location": "p1.hist"
                    }
                  },
                  {
                    "ref": {
                      "input": "destination"
                    },
                    "value": "fit"
                  },
                  {
                    "ref": {
                      "input": "ploidy"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "peak"
                    },
                    "value": 18
                  },
                  {
                    "ref": {
                      "input": "topology"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "rounds"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "json_report"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "ploidy-2",
                "doc": "Fit the generated counts for ploidy 2 and inspect the release's model estimates.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "histogram"
                    },
                    "value": {
                      "class": "File",
                      "location": "p2.hist"
                    }
                  },
                  {
                    "ref": {
                      "input": "destination"
                    },
                    "value": "fit"
                  },
                  {
                    "ref": {
                      "input": "ploidy"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "topology"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "peak"
                    },
                    "value": 18
                  },
                  {
                    "ref": {
                      "input": "rates"
                    },
                    "value": "0.0015"
                  },
                  {
                    "ref": {
                      "input": "rounds"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "json_report"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "ploidy-3",
                "doc": "Fit the generated counts for ploidy 3 and inspect the release's model estimates.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "histogram"
                    },
                    "value": {
                      "class": "File",
                      "location": "p3.hist"
                    }
                  },
                  {
                    "ref": {
                      "input": "destination"
                    },
                    "value": "fit"
                  },
                  {
                    "ref": {
                      "input": "ploidy"
                    },
                    "value": 3
                  },
                  {
                    "ref": {
                      "input": "topology"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "peak"
                    },
                    "value": 18
                  },
                  {
                    "ref": {
                      "input": "rates"
                    },
                    "value": "0.0015,0.0035"
                  },
                  {
                    "ref": {
                      "input": "rounds"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "json_report"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "ploidy-4",
                "doc": "Fit the generated counts for ploidy 4 and inspect the release's model estimates.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "histogram"
                    },
                    "value": {
                      "class": "File",
                      "location": "p4.hist"
                    }
                  },
                  {
                    "ref": {
                      "input": "destination"
                    },
                    "value": "fit"
                  },
                  {
                    "ref": {
                      "input": "ploidy"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "topology"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "peak"
                    },
                    "value": 18
                  },
                  {
                    "ref": {
                      "input": "rates"
                    },
                    "value": "0.0015,0.0025,0.0035"
                  },
                  {
                    "ref": {
                      "input": "rounds"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "json_report"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "ploidy-5",
                "doc": "Fit the generated counts for ploidy 5 and inspect the release's model estimates.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "histogram"
                    },
                    "value": {
                      "class": "File",
                      "location": "p5.hist"
                    }
                  },
                  {
                    "ref": {
                      "input": "destination"
                    },
                    "value": "fit"
                  },
                  {
                    "ref": {
                      "input": "ploidy"
                    },
                    "value": 5
                  },
                  {
                    "ref": {
                      "input": "topology"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "peak"
                    },
                    "value": 18
                  },
                  {
                    "ref": {
                      "input": "rates"
                    },
                    "value": "0.0015,0.0021667,0.0028333,0.0035"
                  },
                  {
                    "ref": {
                      "input": "rounds"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "json_report"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "ploidy-6",
                "doc": "Fit the generated counts for ploidy 6 and inspect the release's model estimates.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "histogram"
                    },
                    "value": {
                      "class": "File",
                      "location": "p6.hist"
                    }
                  },
                  {
                    "ref": {
                      "input": "destination"
                    },
                    "value": "fit"
                  },
                  {
                    "ref": {
                      "input": "ploidy"
                    },
                    "value": 6
                  },
                  {
                    "ref": {
                      "input": "topology"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "peak"
                    },
                    "value": 18
                  },
                  {
                    "ref": {
                      "input": "rates"
                    },
                    "value": "0.0015,0.002,0.0025,0.003,0.0035"
                  },
                  {
                    "ref": {
                      "input": "rounds"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "json_report"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-model",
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
                            "input": "histogram"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "destination"
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ploidy"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/genomescope.R",
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/nls_peak.R",
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/estimate_genome_peak.R",
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/report_results.R",
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-help-01/native-help.stdout",
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "fit-tree",
              "json-file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/genomescope.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/nls_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/estimate_genome_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/report_results.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-help-01/native-help.stdout",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "rank",
            "label": "Compare numbered topologies",
            "doc": "Use -1 to fit all numbered topologies available at this ploidy and select the best candidate.",
            "kind": "analysis",
            "level": "additional",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "histogram"
              },
              {
                "input": "destination"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "topology"
              },
              {
                "input": "peak"
              },
              {
                "input": "rates"
              },
              {
                "input": "rounds"
              },
              {
                "input": "json_report"
              }
            ],
            "common": [
              {
                "input": "histogram"
              },
              {
                "input": "destination"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "topology"
              },
              {
                "input": "peak"
              },
              {
                "input": "rates"
              },
              {
                "input": "rounds"
              },
              {
                "input": "json_report"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use -1 to fit all numbered topologies available at this ploidy and select the best candidate.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "histogram"
                    },
                    "value": {
                      "class": "File",
                      "location": "p4.hist"
                    }
                  },
                  {
                    "ref": {
                      "input": "destination"
                    },
                    "value": "fit"
                  },
                  {
                    "ref": {
                      "input": "ploidy"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "topology"
                    },
                    "value": -1
                  },
                  {
                    "ref": {
                      "input": "peak"
                    },
                    "value": 18
                  },
                  {
                    "ref": {
                      "input": "rates"
                    },
                    "value": "0.0015,0.0025,0.0035"
                  },
                  {
                    "ref": {
                      "input": "rounds"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "json_report"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-rank",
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
                            "input": "histogram"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "destination"
                          }
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "topology"
                      },
                      "value": -1
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/genomescope.R",
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/nls_peak.R",
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/estimate_genome_peak.R",
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/report_results.R",
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-help-01/native-help.stdout",
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "fit-tree",
              "json-file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/genomescope.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/nls_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/estimate_genome_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/report_results.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-help-01/native-help.stdout",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "controls",
            "label": "Tune the fitting window and starts",
            "doc": "Use the recorded histogram k, change weighting and specify the initial fitting window.",
            "kind": "analysis",
            "level": "additional",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "histogram"
              },
              {
                "input": "destination"
              },
              {
                "input": "kmer_length"
              },
              {
                "input": "peak"
              },
              {
                "input": "max_coverage"
              },
              {
                "input": "transform"
              },
              {
                "input": "repetitiveness"
              },
              {
                "input": "rates"
              },
              {
                "input": "error_bins"
              },
              {
                "input": "rounds"
              },
              {
                "input": "shift"
              },
              {
                "input": "json_report"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "prefix"
              },
              {
                "input": "verbose"
              },
              {
                "input": "hide_unique"
              },
              {
                "input": "topology"
              },
              {
                "input": "testing"
              },
              {
                "input": "true_params"
              },
              {
                "input": "trace"
              },
              {
                "input": "fitted"
              }
            ],
            "common": [
              {
                "input": "histogram"
              },
              {
                "input": "destination"
              },
              {
                "input": "kmer_length"
              },
              {
                "input": "peak"
              },
              {
                "input": "max_coverage"
              },
              {
                "input": "transform"
              },
              {
                "input": "repetitiveness"
              },
              {
                "input": "rates"
              },
              {
                "input": "error_bins"
              },
              {
                "input": "rounds"
              },
              {
                "input": "shift"
              },
              {
                "input": "json_report"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the recorded histogram k, change weighting and specify the initial fitting window.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "histogram"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.hist"
                    }
                  },
                  {
                    "ref": {
                      "input": "destination"
                    },
                    "value": "fit"
                  },
                  {
                    "ref": {
                      "input": "kmer_length"
                    },
                    "value": 21
                  },
                  {
                    "ref": {
                      "input": "peak"
                    },
                    "value": 22
                  },
                  {
                    "ref": {
                      "input": "max_coverage"
                    },
                    "value": 200
                  },
                  {
                    "ref": {
                      "input": "transform"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "repetitiveness"
                    },
                    "value": 0.1
                  },
                  {
                    "ref": {
                      "input": "rates"
                    },
                    "value": "0.002"
                  },
                  {
                    "ref": {
                      "input": "error_bins"
                    },
                    "value": 10
                  },
                  {
                    "ref": {
                      "input": "rounds"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "shift"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "json_report"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-controls",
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
                            "input": "histogram"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "destination"
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "transform"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/genomescope.R",
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/nls_peak.R",
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/estimate_genome_peak.R",
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/report_results.R",
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-help-01/native-help.stdout",
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "fit-tree",
              "json-file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/genomescope.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/nls_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/estimate_genome_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/report_results.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-help-01/native-help.stdout",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "fitted-pair",
            "label": "Export the multiplicity lookup",
            "doc": "Use a haploid or diploid spectrum to produce the fitted plot and the per-bin class/probability table.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "histogram"
              },
              {
                "input": "destination"
              },
              {
                "input": "prefix"
              },
              {
                "input": "fitted"
              },
              {
                "input": "rounds"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "peak"
              }
            ],
            "common": [
              {
                "input": "histogram"
              },
              {
                "input": "destination"
              },
              {
                "input": "prefix"
              },
              {
                "input": "fitted"
              },
              {
                "input": "rounds"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a haploid or diploid spectrum to produce the fitted plot and the per-bin class/probability table.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "histogram"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.hist"
                    }
                  },
                  {
                    "ref": {
                      "input": "destination"
                    },
                    "value": "fit"
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "trial"
                  },
                  {
                    "ref": {
                      "input": "fitted"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "rounds"
                    },
                    "value": 1
                  }
                ]
              },
              {
                "key": "haploid",
                "doc": "Export the pair for a haploid numeric control.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "histogram"
                    },
                    "value": {
                      "class": "File",
                      "location": "p1.hist"
                    }
                  },
                  {
                    "ref": {
                      "input": "destination"
                    },
                    "value": "fit"
                  },
                  {
                    "ref": {
                      "input": "ploidy"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "peak"
                    },
                    "value": 18
                  },
                  {
                    "ref": {
                      "input": "fitted"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "rounds"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-fitted-pair",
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
                            "input": "histogram"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "destination"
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
                            "input": "fitted"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "fitted"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/genomescope.R",
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/nls_peak.R",
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/estimate_genome_peak.R",
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/report_results.R",
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-help-01/native-help.stdout",
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "fit-tree",
              "probabilities"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/genomescope.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/nls_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/estimate_genome_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/report_results.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-help-01/native-help.stdout",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "diagnose",
            "label": "Inspect fitting progress",
            "doc": "Save intermediate fits or print the numerical solver's iteration trace to investigate the chosen fit.",
            "kind": "analysis",
            "level": "additional",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "histogram"
              },
              {
                "input": "destination"
              },
              {
                "input": "verbose"
              },
              {
                "input": "hide_unique"
              },
              {
                "input": "peak"
              },
              {
                "input": "rounds"
              },
              {
                "input": "json_report"
              },
              {
                "input": "trace"
              },
              {
                "input": "rates"
              }
            ],
            "common": [
              {
                "input": "histogram"
              },
              {
                "input": "destination"
              },
              {
                "input": "verbose"
              },
              {
                "input": "hide_unique"
              },
              {
                "input": "peak"
              },
              {
                "input": "rounds"
              },
              {
                "input": "json_report"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Save intermediate fits or print the numerical solver's iteration trace to investigate the chosen fit.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "histogram"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.hist"
                    }
                  },
                  {
                    "ref": {
                      "input": "destination"
                    },
                    "value": "fit"
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "hide_unique"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "peak"
                    },
                    "value": 22
                  },
                  {
                    "ref": {
                      "input": "rounds"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "json_report"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "iterations",
                "doc": "Print individual solver iterations without saving intermediate round directories.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "histogram"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.hist"
                    }
                  },
                  {
                    "ref": {
                      "input": "destination"
                    },
                    "value": "fit"
                  },
                  {
                    "ref": {
                      "input": "trace"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "peak"
                    },
                    "value": 22
                  },
                  {
                    "ref": {
                      "input": "rates"
                    },
                    "value": "0.001"
                  },
                  {
                    "ref": {
                      "input": "rounds"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-diagnose",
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
                            "input": "histogram"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "destination"
                          }
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "verbose"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "verbose"
                              },
                              "value": true
                            }
                          ]
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "trace"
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
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/genomescope.R",
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/nls_peak.R",
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/estimate_genome_peak.R",
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/report_results.R",
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-help-01/native-help.stdout",
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "fit-tree",
              "round-details",
              "json-file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/genomescope.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/nls_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/estimate_genome_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/report_results.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-help-01/native-help.stdout",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "simulation",
            "label": "Compare a fit with a simulated control",
            "doc": "Collect the simulation table and optionally append known reference values in the native ploidy-specific layout.",
            "kind": "analysis",
            "level": "additional",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "histogram"
              },
              {
                "input": "destination"
              },
              {
                "input": "testing"
              },
              {
                "input": "prefix"
              },
              {
                "input": "rounds"
              },
              {
                "input": "true_params"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "topology"
              },
              {
                "input": "peak"
              },
              {
                "input": "rates"
              }
            ],
            "common": [
              {
                "input": "histogram"
              },
              {
                "input": "destination"
              },
              {
                "input": "testing"
              },
              {
                "input": "prefix"
              },
              {
                "input": "rounds"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Collect the simulation table and optionally append known reference values in the native ploidy-specific layout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "histogram"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.hist"
                    }
                  },
                  {
                    "ref": {
                      "input": "destination"
                    },
                    "value": "fit"
                  },
                  {
                    "ref": {
                      "input": "testing"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "trial"
                  },
                  {
                    "ref": {
                      "input": "rounds"
                    },
                    "value": 1
                  }
                ]
              },
              {
                "key": "reference",
                "doc": "Compare triploid estimates with four known simulation values.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "histogram"
                    },
                    "value": {
                      "class": "File",
                      "location": "p3.hist"
                    }
                  },
                  {
                    "ref": {
                      "input": "destination"
                    },
                    "value": "fit"
                  },
                  {
                    "ref": {
                      "input": "ploidy"
                    },
                    "value": 3
                  },
                  {
                    "ref": {
                      "input": "peak"
                    },
                    "value": 18
                  },
                  {
                    "ref": {
                      "input": "rates"
                    },
                    "value": "0.0015,0.0035"
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "trial"
                  },
                  {
                    "ref": {
                      "input": "rounds"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "testing"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "true_params"
                    },
                    "value": "0.10,0.0015,0.0035,0"
                  }
                ]
              },
              {
                "key": "diploid-name",
                "doc": "Request a prefixed diploid table and verify its six estimated columns.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "histogram"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.hist"
                    }
                  },
                  {
                    "ref": {
                      "input": "destination"
                    },
                    "value": "fit"
                  },
                  {
                    "ref": {
                      "input": "testing"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "rounds"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "trial"
                  },
                  {
                    "ref": {
                      "input": "true_params"
                    },
                    "value": "0.10,0.002,0"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-simulation",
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
                            "input": "histogram"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "destination"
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
                            "input": "testing"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "testing"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/genomescope.R",
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/nls_peak.R",
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/estimate_genome_peak.R",
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/report_results.R",
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-help-01/native-help.stdout",
                  "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "fit-tree",
              "simulation-row"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/genomescope.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/nls_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/estimate_genome_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/report_results.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-help-01/native-help.stdout",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read capture.stdout for the input, ploidy, k and convergence messages. With --trace_flag it also includes numerical iterations. In this release the terminal value labeled model fit is the fitted bias coefficient (JSON dup). Read the Model Fit row in summary.txt or the model_fit fields in report.json for the fraction of k-mers modeled.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/genomescope.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/nls_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/estimate_genome_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/report_results.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-help-01/native-help.stdout",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read capture.stderr for native or launcher errors, then check the reported status and expected products.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/genomescope.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/nls_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/estimate_genome_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/report_results.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-help-01/native-help.stdout",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "fit-tree",
            "label": "Inspect the chosen fit",
            "doc": "On convergence open summary.txt for length ranges, heterozygosity, model fit and error rate, model.txt for coefficients and progress.txt for the completed rounds. The four standard plots have linear, logarithmic and transformed views. A nonempty name adds an underscore before these filenames. Confirm that the run reached done and inspect the fit against the observed histogram. A flat control also converged.",
            "kind": "directory",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/genomescope.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/nls_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/estimate_genome_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/report_results.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-help-01/native-help.stdout",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-01/observations.json"
            ],
            "output": "report_directory"
          },
          {
            "key": "json-file",
            "label": "Read machine-readable estimates",
            "doc": "Read [prefix_]report.json. model_fit.all, model_fit.full and model_fit.unique are the fractions modeled. The Model Fit row in summary.txt prints all and full as percentages; those columns are two different scores. The terminal model fit label prints the fitted bias (JSON dup). The JSON also records inputs, kcov, genome_haploid_length and model_summary. Heterozygosity bounds can be null in higher-ploidy fits.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/genomescope.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/nls_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/estimate_genome_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/report_results.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-help-01/native-help.stdout",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-01/observations.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "json_report"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "json_report"
                  },
                  "value": true
                }
              ]
            }
          },
          {
            "key": "probabilities",
            "label": "Read fitted multiplicity and probabilities",
            "doc": "Read fitted_hist.png and lookup_table.txt under their fixed names. Each headerless comma-separated row gives a class and its probability, in coverage-bin order.",
            "kind": "file",
            "quantity": "one-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/genomescope.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/nls_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/estimate_genome_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/report_results.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-help-01/native-help.stdout",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-01/observations.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "fitted"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "fitted"
                  },
                  "value": true
                }
              ]
            }
          },
          {
            "key": "round-details",
            "label": "Inspect intermediate round outputs",
            "doc": "Open round* subdirectories for the intermediate fits that converged. Compare them with the final top-level model.",
            "kind": "directory",
            "quantity": "one-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/genomescope.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/nls_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/estimate_genome_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/report_results.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-help-01/native-help.stdout",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-01/observations.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "verbose"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "verbose"
                  },
                  "value": true
                }
              ]
            }
          },
          {
            "key": "simulation-row",
            "label": "Read simulation estimates",
            "doc": "Open SIMULATED_testing.tsv for estimates alone, or [prefix_]SIMULATED_testing.tsv with reference parameters. Tab-separated rows have no header. The layout depends on ploidy, topology and whether reference values were supplied.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/genomescope.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/nls_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/estimate_genome_peak.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/source/upstream/R/report_results.R",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-help-01/native-help.stdout",
              "../../../../../../logs/bio/tools/genomescope/2.1.0-r1/rev-1/native-01/observations.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "testing"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "testing"
                  },
                  "value": true
                }
              ]
            }
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "All declared destinations are collected. Input file content, rate-vector length, available bins and fit quality require runtime inspection."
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
