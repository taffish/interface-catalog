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
  "taffish:entryBasis": "This release exposes the installed Python fastqc and packaging-owned fastqc-gui. The wrapper supplies help, identity and compile preview. Native modes below cover named reads and alignments, finite named FASTQ stdin, supported legacy FAST5 on amd64 and the FastQC desktop. The retained fastqc.pl file has mode 0644 and is absent from executable PATH lookup on both platforms.",
  "taffish:app": {
    "repository": "https://github.com/taffish/fastqc",
    "name": "fastqc",
    "version": "0.13.0-r1",
    "command": "taf-fastqc"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a FastQC task",
      "doc": "Start with wrapper help (-h or --help). Select named files, finite FASTQ stdin, grouped FAST5 on amd64, the interactive desktop, or one of the package and native queries.",
      "baseCommand": [
        "taf-fastqc",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The wrapper usage guide is printed on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Inspect captured stderr if the query fails.",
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
          "doc": "The wrapper usage guide is printed on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect captured stderr if the query fails."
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
          "evidence": "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#files",
            "#stdin",
            "#fast5",
            "#desktop",
            "#desktop-help",
            "#tool-help",
            "#tool-version",
            "#package-version",
            "#preview"
          ]
        },
        "aliases": [],
        "groups": [],
        "rules": [],
        "scenarios": [
          {
            "key": "show",
            "label": "Choose a FastQC task",
            "doc": "Start with wrapper help (-h or --help). Select named files, finite FASTQ stdin, grouped FAST5 on amd64, the interactive desktop, or one of the package and native queries.",
            "kind": "navigation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave standard input unused."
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
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/host-help/stdout"
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Start with wrapper help (-h or --help). Select named files, finite FASTQ stdin, grouped FAST5 on amd64, the interactive desktop, or one of the package and native queries.",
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
            "doc": "The wrapper usage guide is printed on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/host-help/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect captured stderr if the query fails.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/host-help/stdout"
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
      "label": "Read the wrapper version",
      "doc": "Request the wrapper version and package identity using --version or -v.",
      "baseCommand": [
        "taf-fastqc",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Look for version: 0.13.0-r1 in the returned wrapper information.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Inspect captured stderr if the query fails.",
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
          "doc": "Look for version: 0.13.0-r1 in the returned wrapper information."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect captured stderr if the query fails."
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
          "evidence": "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md"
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
            "label": "Read the wrapper version",
            "doc": "Request the wrapper version and package identity using --version or -v.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave standard input unused."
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
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/host-version/stdout"
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Request the wrapper version and package identity using --version or -v.",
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
            "doc": "Look for version: 0.13.0-r1 in the returned wrapper information.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/host-version/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect captured stderr if the query fails.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/host-version/stdout"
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
      "id": "#preview",
      "class": "CommandLineTool",
      "label": "Preview a container command",
      "doc": "Show the default compiled call without starting FastQC. This preview depends on the selected backend.",
      "baseCommand": [
        "taf-fastqc",
        "--compile"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Inspect the generated invocation and packaged image.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Inspect captured stderr if the query fails.",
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
          "doc": "Inspect the generated invocation and packaged image."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect captured stderr if the query fails."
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
          "evidence": "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md"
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
            "label": "Preview a container command",
            "doc": "Show the default compiled call without starting FastQC. This preview depends on the selected backend.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave standard input unused."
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
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/compile-docker-default/stdout"
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Show the default compiled call without starting FastQC. This preview depends on the selected backend.",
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
            "doc": "Inspect the generated invocation and packaged image.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/compile-docker-default/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect captured stderr if the query fails.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/compile-docker-default/stdout"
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
      "id": "#tool-help",
      "class": "CommandLineTool",
      "label": "Read native FastQC help",
      "doc": "Print the options from the Python launcher using --help or -h.",
      "baseCommand": [
        "taf-fastqc",
        "fastqc",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The upstream FastQC options are printed on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Inspect captured stderr if the query fails.",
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
          "doc": "The upstream FastQC options are printed on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect captured stderr if the query fails."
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
          "evidence": "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md"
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
            "label": "Read native FastQC help",
            "doc": "Print the options from the Python launcher using --help or -h.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave standard input unused."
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
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/native-help-arm64/stdout"
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the options from the Python launcher using --help or -h.",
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
            "doc": "The upstream FastQC options are printed on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/native-help-arm64/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect captured stderr if the query fails.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/native-help-arm64/stdout"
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
      "id": "#tool-version",
      "class": "CommandLineTool",
      "label": "Read the upstream version",
      "doc": "Request the FastQC version using --version or -v on the native command.",
      "baseCommand": [
        "taf-fastqc",
        "fastqc",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The upstream reports FastQC v0.13.0.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Inspect captured stderr if the query fails.",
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
          "doc": "The upstream reports FastQC v0.13.0."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect captured stderr if the query fails."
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
          "evidence": "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md"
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
            "label": "Read the upstream version",
            "doc": "Request the FastQC version using --version or -v on the native command.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave standard input unused."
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
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/version-arm64/stdout"
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Request the FastQC version using --version or -v on the native command.",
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
            "doc": "The upstream reports FastQC v0.13.0.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/version-arm64/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect captured stderr if the query fails.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/version-arm64/stdout"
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
      "id": "#desktop-help",
      "class": "CommandLineTool",
      "label": "Read desktop helper options",
      "doc": "Request the tagged helper's --help or -h to read the server, display and destination settings.",
      "baseCommand": [
        "taf-fastqc",
        "fastqc-gui",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The helper prints its usage on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Inspect captured stderr if the query fails.",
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
          "doc": "The helper prints its usage on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect captured stderr if the query fails."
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
          "evidence": "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md"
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
            "label": "Read desktop helper options",
            "doc": "Request the tagged helper's --help or -h to read the server, display and destination settings.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave standard input unused."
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
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/gui-help-arm64/stdout"
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Request the tagged helper's --help or -h to read the server, display and destination settings.",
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
            "doc": "The helper prints its usage on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/gui-help-arm64/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect captured stderr if the query fails.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/gui-help-arm64/stdout"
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
      "id": "#files",
      "class": "CommandLineTool",
      "label": "Analyze named reads and alignments",
      "doc": "Use taf-fastqc fastqc reads.fastq for a filename-first call. The wrapper treats a bare initial filename as a container command. An option-first call such as taf-fastqc --outdir . reads.fastq invokes FastQC. Use one report stem per input to avoid collisions. An individual supported basecalled FAST5 was also read on the fixed amd64 image.",
      "baseCommand": [
        "taf-fastqc",
        "fastqc"
      ],
      "inputs": [
        {
          "id": "files",
          "label": "Read or alignment files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 90,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Process the selected input files.\nValue: One file path per positional operand.\nIf omitted: This task requires named input.\nConditions: Use gzip/bzip2 FASTQ, uncompressed FASTQ, or named SAM/BAM. Use an explicit writable output directory for staged data.\nExample: Pass reads.fastq and other.fastq as two separate paths."
        },
        {
          "id": "outdir",
          "label": "Existing report directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--outdir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write generated reports in a chosen directory.\nValue: An existing writable directory in the container. A dot selects the current job directory.\nIf omitted: Named files write beside the inputs. A named stream writes in the working directory.\nConditions: This release requires the directory to exist. The Python launcher accepts the long spelling only.\nExample: Pass --outdir with the value ..",
          "taffish:cli": {
            "origin": "local",
            "long": "--outdir"
          }
        },
        {
          "id": "format",
          "label": "Sequence format",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--format",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the reader and optionally count only mapped alignments.\nValue: fastq reads FASTQ; sam and bam read all alignment records; sam_mapped and bam_mapped select mapped records.\nIf omitted: The packaged reader uses filename and input representation.\nConditions: Use named SAM or BAM files. Named FASTQ standard input has its own form.\nExample: Pass --format with the value sam_mapped.",
          "taffish:cli": {
            "origin": "local",
            "long": "--format",
            "short": "-f"
          }
        },
        {
          "id": "min_length",
          "label": "Shortest retained read",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--min_length"
          },
          "doc": "Purpose: Discard shorter reads before accumulating report statistics.\nValue: A nonnegative length in bases, inclusive. Zero leaves the lower bound unset.\nIf omitted: There is no user-supplied lower length cutoff.\nConditions: When both nonzero limits are set, the maximum must be at least the minimum. A run can produce a valid empty report.\nExample: Pass --min_length with the value 44.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_length"
          }
        },
        {
          "id": "max_length",
          "label": "Longest retained read",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--max_length"
          },
          "doc": "Purpose: Discard longer reads before accumulating report statistics.\nValue: A nonnegative length in bases, inclusive. Zero leaves the upper bound unset.\nIf omitted: There is no user-supplied upper length cutoff.\nConditions: Equal positive minimum and maximum retain reads of exactly that length.\nExample: Pass --max_length with the value 53.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max_length"
          }
        },
        {
          "id": "dup_length",
          "label": "Prefix used to count duplicates",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--dup_length"
          },
          "doc": "Purpose: Compare a prefix when counting duplicate and overrepresented reads.\nValue: A nonnegative integer in bases. Zero omits the override from the Java invocation.\nIf omitted: FastQC uses its built-in duplicate-key length.\nConditions: Shorter keys can group different reads with the same start. Inspect the deduplicated percentage in Sequence Duplication Levels.\nExample: Pass --dup_length with the value 12.",
          "taffish:cli": {
            "origin": "local",
            "long": "--dup_length"
          }
        },
        {
          "id": "threads",
          "label": "Analysis threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--threads"
          },
          "doc": "Purpose: Set the total thread request across the input files.\nValue: An integer. Use a positive count to request threads. Zero omits the Java thread setting.\nIf omitted: The Python launcher supplies four. The help describes the usable count as capped by available CPUs.\nConditions: One file can use up to four threads. Above four per file or with a nonmultiple above four the launcher can report a warning. File count and threads also set the Java heap multiplier.\nExample: Pass --threads with the value 8.",
          "taffish:cli": {
            "origin": "local",
            "long": "--threads",
            "short": "-t"
          }
        },
        {
          "id": "memory",
          "label": "Base heap per file",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--memory"
          },
          "doc": "Purpose: Set the base memory used to size the Java heap.\nValue: An integer from 100 to 25600 MB inclusive.\nIf omitted: The Python launcher uses 512 MB.\nConditions: For multiple files, the base is multiplied by the smaller of file count and max(1, threads divided by four, rounded down). Zero gives an invalid zero-sized Java heap.\nExample: Pass --memory with the value 128.",
          "taffish:cli": {
            "origin": "local",
            "long": "--memory"
          }
        },
        {
          "id": "phred64",
          "label": "Read legacy Phred+64 quality",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--phred64"
          },
          "doc": "Purpose: Decode the input quality characters using the older ASCII offset of 64.\nValue: A switch taking no argument.\nIf omitted: FastQC uses its normal quality decoding; the fixed FASTQ tests gave Phred+33 values.\nConditions: Use only for an input with the matching encoding. Inspect Mean in Per base sequence quality to check the decoded scores.\nExample: Enable --phred64.",
          "taffish:cli": {
            "origin": "local",
            "long": "--phred64"
          }
        },
        {
          "id": "nogroup",
          "label": "Report each position",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--nogroup"
          },
          "doc": "Purpose: Display a per-base interval for every observed base position.\nValue: A switch taking no argument.\nIf omitted: FastQC groups positions in longer reads.\nConditions: Output size and memory use can rise sharply on long reads. In the 180-base fixture the table grew from 44 groups to 180 rows.\nExample: Enable --nogroup.",
          "taffish:cli": {
            "origin": "local",
            "long": "--nogroup"
          }
        },
        {
          "id": "png",
          "label": "Embed PNG plots",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--png"
          },
          "doc": "Purpose: Use raster PNG data for report plots embedded in the HTML.\nValue: A switch taking no argument.\nIf omitted: The HTML uses SVG for plots.\nConditions: The separate ZIP can include both image formats. Inspect the HTML to determine the chosen embedding.\nExample: Enable --png.",
          "taffish:cli": {
            "origin": "local",
            "long": "--png"
          }
        },
        {
          "id": "extract",
          "label": "Extract report tables",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--extract"
          },
          "doc": "Purpose: Unpack the analysis ZIP beside the HTML after writing it.\nValue: A switch taking no argument.\nIf omitted: The report HTML and ZIP are kept and the archive remains packed.\nConditions: With --delete, the extracted directory and the separate HTML remain after the generated ZIP is removed.\nExample: Enable --extract.",
          "taffish:cli": {
            "origin": "local",
            "long": "--extract"
          }
        },
        {
          "id": "delete",
          "label": "Remove ZIP after extraction",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--delete"
          },
          "doc": "Purpose: Remove the newly generated analysis ZIP once its contents have been extracted.\nValue: A switch taking no argument.\nIf omitted: The generated ZIP is retained.\nConditions: This takes effect only with --extract. With --delete alone the ZIP remains.\nExample: Enable --delete.",
          "taffish:cli": {
            "origin": "local",
            "long": "--delete"
          }
        },
        {
          "id": "adapters",
          "label": "Adapter reference file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 13,
            "prefix": "--adapters",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Select the named adapter sequences used by the Adapter Content module.\nValue: A readable file with one name, tab and sequence per line. Lines beginning with # are comments.\nIf omitted: The packaged adapter list is used.\nConditions: Use a file visible to the runtime. Inspect the adapter names in the module table.\nExample: Select adapters.txt for --adapters.",
          "taffish:cli": {
            "origin": "local",
            "long": "--adapters",
            "short": "-a"
          }
        },
        {
          "id": "contaminants",
          "label": "Contaminant reference file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 14,
            "prefix": "--contaminants",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use named sequences to identify matches for overrepresented reads.\nValue: A readable file with one name, tab and sequence per line. Lines beginning with # are comments.\nIf omitted: The packaged contaminant list is used.\nConditions: The short -c spelling selects the same reference in this release.\nExample: Select contaminants.txt for --contaminants.",
          "taffish:cli": {
            "origin": "local",
            "long": "--contaminants",
            "short": "-c"
          }
        },
        {
          "id": "limits",
          "label": "Module thresholds and inclusion",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 15,
            "prefix": "--limits",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Set thresholds for module grades or disable a module.\nValue: A readable text file in the format of the packaged Configuration/limits.txt.\nIf omitted: FastQC uses its bundled module configuration.\nConditions: A disabled module has no data block. The example removes Adapter Content.\nExample: Select hide-adapters.txt for --limits.",
          "taffish:cli": {
            "origin": "local",
            "long": "--limits",
            "short": "-l"
          }
        },
        {
          "id": "dir",
          "label": "Directory for temporary files",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 16,
            "prefix": "--dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the directory Java can use for temporary report-generation files.\nValue: An existing writable directory inside the runtime.\nIf omitted: Java uses its normal temporary directory.\nConditions: Both -d and --dir work in this release.\nExample: Pass --dir with the value /tmp.",
          "taffish:cli": {
            "origin": "local",
            "long": "--dir",
            "short": "-d"
          }
        },
        {
          "id": "java",
          "label": "Java executable",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "--java",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the Java binary used to run FastQC.\nValue: A path to an executable Java interpreter inside the runtime.\nIf omitted: The launcher checks packaged Java locations and then uses java from PATH.\nConditions: The launcher checks that an explicit path exists. The selected binary must be executable.\nExample: Pass --java with the value /usr/bin/java.",
          "taffish:cli": {
            "origin": "local",
            "long": "--java",
            "short": "-j"
          }
        },
        {
          "id": "quiet",
          "label": "Suppress progress",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "--quiet"
          },
          "doc": "Purpose: Suppress normal analysis progress messages.\nValue: A switch taking no argument.\nIf omitted: Routine progress can appear on stderr.\nConditions: Errors can still produce diagnostics. Verify the expected reports.\nExample: Enable --quiet.",
          "taffish:cli": {
            "origin": "local",
            "long": "--quiet",
            "short": "-q"
          }
        },
        {
          "id": "debug",
          "label": "Show the Java launch settings",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "--debug"
          },
          "doc": "Purpose: Show the JVM argument list and selected launch settings on stdout.\nValue: A switch taking no argument.\nIf omitted: Launch debugging is disabled.\nConditions: Use this to check memory, input operands or mode settings alongside the resulting report.\nExample: Enable --debug.",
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
          "doc": "The analysis writes reports to files. Launch debugging and some runtime warnings appear on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Progress and native errors can appear on stderr. Check the exit status, report names and contents.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "html_reports",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Sample HTML reports",
          "doc": "Open each HTML report and confirm the input identifier.",
          "outputBinding": {
            "glob": [
              "*_fastqc.html",
              "*/*_fastqc.html"
            ]
          }
        },
        {
          "id": "zip_reports",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Sample result archives",
          "doc": "Read the module tables and summary in each retained archive.",
          "outputBinding": {
            "glob": [
              "*_fastqc.zip",
              "*/*_fastqc.zip"
            ]
          }
        },
        {
          "id": "extracted_reports",
          "type": {
            "type": "array",
            "items": "Directory"
          },
          "label": "Extracted report directories",
          "doc": "Inspect fastqc_data.txt, summary.txt, HTML and images when extraction was requested.",
          "outputBinding": {
            "glob": [
              "*_fastqc",
              "*/*_fastqc"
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
          "doc": "The analysis writes reports to files. Launch debugging and some runtime warnings appear on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress and native errors can appear on stderr. Check the exit status, report names and contents."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Automatic collection covers standard report names at the job root and one subdirectory down. Reports written beside external inputs or to other destinations require separate retrieval."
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
          "evidence": "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Checked genuine offline runs on artificial files, real report contents and expected diagnostics, including platform-specific FAST5 behavior."
          ],
          "evidence": "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json"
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
                "input": "files"
              },
              {
                "input": "outdir"
              },
              {
                "input": "format"
              },
              {
                "input": "min_length"
              },
              {
                "input": "max_length"
              },
              {
                "input": "dup_length"
              },
              {
                "input": "threads"
              },
              {
                "input": "memory"
              },
              {
                "input": "phred64"
              },
              {
                "input": "nogroup"
              },
              {
                "input": "png"
              },
              {
                "input": "extract"
              },
              {
                "input": "delete"
              },
              {
                "input": "adapters"
              },
              {
                "input": "contaminants"
              },
              {
                "input": "limits"
              },
              {
                "input": "dir"
              },
              {
                "input": "java"
              },
              {
                "input": "quiet"
              },
              {
                "input": "debug"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "named-files",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "files"
                  }
                },
                {
                  "op": "count",
                  "ref": {
                    "input": "files"
                  },
                  "min": 1
                }
              ]
            },
            "doc": "Supply at least one file for named, non-interactive analysis.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
            ]
          },
          {
            "key": "reader",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "format"
                  },
                  "value": "fastq"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "format"
                  },
                  "value": "sam"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "format"
                  },
                  "value": "bam"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "format"
                  },
                  "value": "sam_mapped"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "format"
                  },
                  "value": "bam_mapped"
                }
              ]
            },
            "doc": "Choose one supported reader.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "format"
              }
            }
          },
          {
            "key": "base-memory",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "memory"
                  },
                  "value": 100
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "memory"
                  },
                  "value": 25600
                }
              ]
            },
            "doc": "Choose 100 through 25600 MB for the base heap.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "memory"
              }
            }
          },
          {
            "key": "nonnegative-threads",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "threads"
              },
              "value": 0
            },
            "doc": "Choose zero or a positive integer for --threads.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "threads"
              }
            }
          },
          {
            "key": "nonnegative-min-length",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "min_length"
              },
              "value": 0
            },
            "doc": "Choose zero or a positive integer for --min_length.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "min_length"
              }
            }
          },
          {
            "key": "nonnegative-max-length",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "max_length"
              },
              "value": 0
            },
            "doc": "Choose zero or a positive integer for --max_length.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "max_length"
              }
            }
          },
          {
            "key": "nonnegative-dup-length",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "dup_length"
              },
              "value": 0
            },
            "doc": "Choose zero or a positive integer for --dup_length.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "dup_length"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "quality",
            "label": "Analyze named reads",
            "doc": "Supply one or more readable files. Read each generated report and confirm the input name and count.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "files"
              },
              {
                "input": "outdir"
              },
              {
                "input": "format"
              },
              {
                "input": "min_length"
              },
              {
                "input": "max_length"
              },
              {
                "input": "dup_length"
              },
              {
                "input": "threads"
              },
              {
                "input": "memory"
              },
              {
                "input": "phred64"
              },
              {
                "input": "nogroup"
              },
              {
                "input": "png"
              },
              {
                "input": "extract"
              },
              {
                "input": "delete"
              },
              {
                "input": "adapters"
              },
              {
                "input": "contaminants"
              },
              {
                "input": "limits"
              },
              {
                "input": "dir"
              },
              {
                "input": "java"
              },
              {
                "input": "quiet"
              },
              {
                "input": "debug"
              }
            ],
            "common": [
              {
                "input": "files"
              },
              {
                "input": "outdir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Analyze reads.fastq in the job directory. Its HTML and ZIP describe four sequences totaling 208 bp.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "reads.fastq"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  }
                ]
              },
              {
                "key": "gzip",
                "doc": "Read a gzip FASTQ with routine progress suppressed.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "compressed.fastq.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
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
                "key": "bzip2",
                "doc": "Read a bzip2-compressed FASTQ.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "compressed.fastq.bz2"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  }
                ]
              },
              {
                "key": "gzip-members",
                "doc": "Read through both members of a concatenated gzip file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "members.fastq.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  }
                ]
              },
              {
                "key": "bzip2-members",
                "doc": "Read through both members of a concatenated bzip2 file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "members.fastq.bz2"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  }
                ]
              },
              {
                "key": "spaced-path",
                "doc": "Supply a filename containing spaces as one operand. cwltool needs --relax-path-checks for this staging example; its ordinary filename check rejects the name before FastQC starts.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "reads with spaces.fastq"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  }
                ]
              },
              {
                "key": "force-fastq",
                "doc": "Select the FASTQ reader for a file named lane.data.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "lane.data"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "fastq"
                  }
                ]
              },
              {
                "key": "two-files",
                "doc": "Pass two input files, eight total threads and 128 MB of base memory. The requested JVM heap is 256 MB.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "reads.fastq"
                      },
                      {
                        "class": "File",
                        "location": "other.fastq"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 8
                  },
                  {
                    "ref": {
                      "input": "memory"
                    },
                    "value": 128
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
                "key": "runtime",
                "doc": "Select the image's Java binary and temporary directory. Save the reports in the job directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "reads.fastq"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "java"
                    },
                    "value": "/usr/bin/java"
                  },
                  {
                    "ref": {
                      "input": "dir"
                    },
                    "value": "/tmp"
                  }
                ]
              },
              {
                "key": "one-fast5",
                "doc": "On the fixed linux/amd64 build, read one supported basecalled FAST5 by its extension. Its report counts one read and 36 bp.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "signals/neutral_lane_run_read_1.fast5"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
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
                      "op": "defined",
                      "ref": {
                        "input": "files"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "files"
                      },
                      "min": 1
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "html",
              "data",
              "archive"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
            ]
          },
          {
            "key": "beside-input",
            "label": "Write beside each source file",
            "doc": "With the output setting omitted FastQC writes beside each input. Check the input directory when a runner stages files elsewhere.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "files"
              },
              {
                "input": "outdir"
              },
              {
                "input": "format"
              },
              {
                "input": "min_length"
              },
              {
                "input": "max_length"
              },
              {
                "input": "dup_length"
              },
              {
                "input": "threads"
              },
              {
                "input": "memory"
              },
              {
                "input": "phred64"
              },
              {
                "input": "nogroup"
              },
              {
                "input": "png"
              },
              {
                "input": "extract"
              },
              {
                "input": "delete"
              },
              {
                "input": "adapters"
              },
              {
                "input": "contaminants"
              },
              {
                "input": "limits"
              },
              {
                "input": "dir"
              },
              {
                "input": "java"
              },
              {
                "input": "quiet"
              },
              {
                "input": "debug"
              }
            ],
            "common": [
              {
                "input": "files"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a writable input directory and inspect reads_fastqc.html and reads_fastqc.zip alongside reads.fastq.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "reads.fastq"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-beside-input",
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
                            "input": "files"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "files"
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
                          "input": "outdir"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "html",
              "data",
              "archive",
              "beside"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
            ]
          },
          {
            "key": "alignments",
            "label": "Analyze alignments",
            "doc": "Choose all records or only the mapped subset. Check Total Sequences and Total Bases.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "files"
              },
              {
                "input": "outdir"
              },
              {
                "input": "format"
              },
              {
                "input": "min_length"
              },
              {
                "input": "max_length"
              },
              {
                "input": "dup_length"
              },
              {
                "input": "threads"
              },
              {
                "input": "memory"
              },
              {
                "input": "phred64"
              },
              {
                "input": "nogroup"
              },
              {
                "input": "png"
              },
              {
                "input": "extract"
              },
              {
                "input": "delete"
              },
              {
                "input": "adapters"
              },
              {
                "input": "contaminants"
              },
              {
                "input": "limits"
              },
              {
                "input": "dir"
              },
              {
                "input": "java"
              },
              {
                "input": "quiet"
              },
              {
                "input": "debug"
              }
            ],
            "common": [
              {
                "input": "files"
              },
              {
                "input": "outdir"
              },
              {
                "input": "format"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read all three SAM records, totaling 112 bp.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "align.sam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "sam"
                  }
                ]
              },
              {
                "key": "mapped-sam",
                "doc": "Read the two mapped SAM records, totaling 84 bp.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "align.sam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "sam_mapped"
                  }
                ]
              },
              {
                "key": "bam",
                "doc": "Read all three records from the equivalent BAM.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "align.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "bam"
                  }
                ]
              },
              {
                "key": "mapped-bam",
                "doc": "Measure only mapped BAM records.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "align.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "bam_mapped"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-alignments",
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
                            "input": "files"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "files"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "eq",
                          "ref": {
                            "input": "format"
                          },
                          "value": "sam"
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "format"
                          },
                          "value": "bam"
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "format"
                          },
                          "value": "sam_mapped"
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "format"
                          },
                          "value": "bam_mapped"
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "html",
              "data",
              "archive"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
            ]
          },
          {
            "key": "length-filter",
            "label": "Restrict read lengths",
            "doc": "Inspect the counts after applying inclusive bounds. These options affect which reads contribute to every enabled module.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "files"
              },
              {
                "input": "outdir"
              },
              {
                "input": "min_length"
              },
              {
                "input": "max_length"
              },
              {
                "input": "format"
              },
              {
                "input": "dup_length"
              },
              {
                "input": "threads"
              },
              {
                "input": "memory"
              },
              {
                "input": "phred64"
              },
              {
                "input": "nogroup"
              },
              {
                "input": "png"
              },
              {
                "input": "extract"
              },
              {
                "input": "delete"
              },
              {
                "input": "adapters"
              },
              {
                "input": "contaminants"
              },
              {
                "input": "limits"
              },
              {
                "input": "dir"
              },
              {
                "input": "java"
              },
              {
                "input": "quiet"
              },
              {
                "input": "debug"
              }
            ],
            "common": [
              {
                "input": "files"
              },
              {
                "input": "outdir"
              },
              {
                "input": "min_length"
              },
              {
                "input": "max_length"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Keep lengths from 44 through 53 bp. Three of five reads contribute 141 bp.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "lengths.fastq"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "min_length"
                    },
                    "value": 44
                  },
                  {
                    "ref": {
                      "input": "max_length"
                    },
                    "value": 53
                  }
                ]
              },
              {
                "key": "minimum",
                "doc": "Retain the four reads of at least 44 bp.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "lengths.fastq"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "min_length"
                    },
                    "value": 44
                  }
                ]
              },
              {
                "key": "maximum",
                "doc": "Retain the three reads of at most 44 bp.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "lengths.fastq"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "max_length"
                    },
                    "value": 44
                  }
                ]
              },
              {
                "key": "exact",
                "doc": "Retain two reads of exactly 44 bp.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "lengths.fastq"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "min_length"
                    },
                    "value": 44
                  },
                  {
                    "ref": {
                      "input": "max_length"
                    },
                    "value": 44
                  }
                ]
              },
              {
                "key": "empty",
                "doc": "All reads are shorter than 90 bp. The report contains zero sequences.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "lengths.fastq"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "min_length"
                    },
                    "value": 90
                  }
                ]
              },
              {
                "key": "unset",
                "doc": "Explicit zero bounds omit both limits in this launcher.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "lengths.fastq"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "min_length"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "max_length"
                    },
                    "value": 0
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-length-filter",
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
                            "input": "files"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "files"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "min_length"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "max_length"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "html",
              "data",
              "archive"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
            ]
          },
          {
            "key": "quality-encoding",
            "label": "Decode a known legacy quality encoding",
            "doc": "Select Phred+64 for reads with that encoding and inspect the first position's mean quality.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "files"
              },
              {
                "input": "outdir"
              },
              {
                "input": "phred64"
              },
              {
                "input": "format"
              },
              {
                "input": "min_length"
              },
              {
                "input": "max_length"
              },
              {
                "input": "dup_length"
              },
              {
                "input": "threads"
              },
              {
                "input": "memory"
              },
              {
                "input": "nogroup"
              },
              {
                "input": "png"
              },
              {
                "input": "extract"
              },
              {
                "input": "delete"
              },
              {
                "input": "adapters"
              },
              {
                "input": "contaminants"
              },
              {
                "input": "limits"
              },
              {
                "input": "dir"
              },
              {
                "input": "java"
              },
              {
                "input": "quiet"
              },
              {
                "input": "debug"
              }
            ],
            "common": [
              {
                "input": "files"
              },
              {
                "input": "outdir"
              },
              {
                "input": "phred64"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The character I in the legacy fixture decodes to quality 9.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "legacy.fastq"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "phred64"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "high",
                "doc": "The character h in the high-ASCII fixture decodes to quality 40.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "high-ascii.fastq"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "phred64"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-quality-encoding",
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
                            "input": "files"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "files"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "phred64"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "html",
              "data",
              "archive"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
            ]
          },
          {
            "key": "module-data",
            "label": "Customize report tables and plots",
            "doc": "Change references, module inclusion, duplicate prefixes or plot rendering and inspect the corresponding report section.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "files"
              },
              {
                "input": "outdir"
              },
              {
                "input": "adapters"
              },
              {
                "input": "contaminants"
              },
              {
                "input": "extract"
              },
              {
                "input": "format"
              },
              {
                "input": "min_length"
              },
              {
                "input": "max_length"
              },
              {
                "input": "dup_length"
              },
              {
                "input": "threads"
              },
              {
                "input": "memory"
              },
              {
                "input": "phred64"
              },
              {
                "input": "nogroup"
              },
              {
                "input": "png"
              },
              {
                "input": "delete"
              },
              {
                "input": "limits"
              },
              {
                "input": "dir"
              },
              {
                "input": "java"
              },
              {
                "input": "quiet"
              },
              {
                "input": "debug"
              }
            ],
            "common": [
              {
                "input": "files"
              },
              {
                "input": "outdir"
              },
              {
                "input": "adapters"
              },
              {
                "input": "contaminants"
              },
              {
                "input": "extract"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the two custom reference files and inspect both named entries in the module tables.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "control.fastq"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "adapters"
                    },
                    "value": {
                      "class": "File",
                      "location": "adapters.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "contaminants"
                    },
                    "value": {
                      "class": "File",
                      "location": "contaminants.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "extract"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "limits",
                "doc": "Use the supplied limits file and check that the Adapter Content module is absent.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "reads.fastq"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "limits"
                    },
                    "value": {
                      "class": "File",
                      "location": "hide-adapters.txt"
                    }
                  }
                ]
              },
              {
                "key": "duplicate-prefix",
                "doc": "Use the first twelve bases of each read as the duplicate key.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "dup.fastq"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "dup_length"
                    },
                    "value": 12
                  }
                ]
              },
              {
                "key": "positions",
                "doc": "Report all 180 base positions individually.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "long.fastq"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "nogroup"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "raster",
                "doc": "Embed report plots as PNG and inspect the HTML media types.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "reads.fastq"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "png"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-module-data",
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
                            "input": "files"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "files"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "adapters"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "contaminants"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "limits"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "dup_length"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "png"
                          },
                          "value": true
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "nogroup"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "html",
              "data",
              "archive"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
            ]
          },
          {
            "key": "archive",
            "label": "Choose report products",
            "doc": "Inspect the top-level HTML, ZIP and extracted report directory under the chosen output path.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "files"
              },
              {
                "input": "outdir"
              },
              {
                "input": "extract"
              },
              {
                "input": "format"
              },
              {
                "input": "min_length"
              },
              {
                "input": "max_length"
              },
              {
                "input": "dup_length"
              },
              {
                "input": "threads"
              },
              {
                "input": "memory"
              },
              {
                "input": "phred64"
              },
              {
                "input": "nogroup"
              },
              {
                "input": "png"
              },
              {
                "input": "delete"
              },
              {
                "input": "adapters"
              },
              {
                "input": "contaminants"
              },
              {
                "input": "limits"
              },
              {
                "input": "dir"
              },
              {
                "input": "java"
              },
              {
                "input": "quiet"
              },
              {
                "input": "debug"
              }
            ],
            "common": [
              {
                "input": "files"
              },
              {
                "input": "outdir"
              },
              {
                "input": "extract"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Keep the HTML, compressed ZIP and extracted report tree.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "reads.fastq"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "extract"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "unpacked",
                "doc": "Keep the separate HTML and extracted tree, removing the new ZIP.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "reads.fastq"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "extract"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "delete"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "delete-alone",
                "doc": "Keep the ZIP when the deletion request has no extraction to act on.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "reads.fastq"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "delete"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-archive",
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
                            "input": "files"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "files"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "eq",
                          "ref": {
                            "input": "extract"
                          },
                          "value": true
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "delete"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "html",
              "data",
              "archive"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The analysis writes reports to files. Launch debugging and some runtime warnings appear on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Progress and native errors can appear on stderr. Check the exit status, report names and contents.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
            ]
          },
          {
            "key": "html",
            "label": "Per-sample HTML",
            "doc": "One HTML per successfully analyzed file or supported FAST5 group. WARN or FAIL module grades are reported within a successfully generated report.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
            ]
          },
          {
            "key": "data",
            "label": "QC counts and grades",
            "doc": "Read Total Sequences, Total Bases, Mean Length and Median Length under Basic Statistics in fastqc_data.txt. Mean length is truncated and an even sample uses the upper middle length. The Mean column in Per base sequence quality gives the decoded score for the position or interval. summary.txt lists module statuses.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
            ]
          },
          {
            "key": "archive",
            "label": "Report ZIP and extracted tree",
            "doc": "--extract also creates a directory; --extract --delete leaves the top-level HTML and extracted tree. --delete alone keeps the ZIP.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
            ]
          },
          {
            "key": "beside",
            "label": "Reports next to input files",
            "doc": "Without --outdir, inspect the writable input directory for each generated HTML and archive.",
            "kind": "side-effect",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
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
      "id": "#stdin",
      "class": "CommandLineTool",
      "label": "Read finite FASTQ from standard input",
      "doc": "Supply one uncompressed finite FASTQ stream and one stdin:NAME operand. Use a simple report basename, for example stdin:lane. This release rejects bare stdin, a dash, or mixed file and stream operands. Use named files for SAM or BAM.",
      "baseCommand": [
        "taf-fastqc",
        "fastqc",
        "--format",
        "fastq"
      ],
      "inputs": [
        {
          "id": "stream_source",
          "label": "FASTQ supplying stdin",
          "type": "File",
          "taffish:inputRole": "input-path",
          "doc": "Purpose: Redirect this file to FastQC standard input.\nValue: One finite uncompressed FASTQ file.\nIf omitted: Required for the CWL stream task.\nConditions: The normal shell user can also feed a finite FASTQ pipe.\nExample: Select reads.fastq."
        },
        {
          "id": "stream_operand",
          "label": "Native stdin operand",
          "type": "string",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 95,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the single named input stream and its report basename.\nValue: One literal token of the form stdin:NAME, for example stdin:lane.\nIf omitted: Required for this stream task.\nConditions: Use a simple nonempty basename. The form can check an empty string; validate the stdin: spelling and report name when entering the token.\nExample: Pass stdin:lane to obtain lane_fastqc.html and lane_fastqc.zip."
        },
        {
          "id": "outdir",
          "label": "Existing report directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--outdir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write generated reports in a chosen directory.\nValue: An existing writable directory in the container. A dot selects the current job directory.\nIf omitted: Named files write beside the inputs. A named stream writes in the working directory.\nConditions: This release requires the directory to exist. The Python launcher accepts the long spelling only.\nExample: Pass --outdir with the value ..",
          "taffish:cli": {
            "origin": "local",
            "long": "--outdir"
          }
        },
        {
          "id": "min_length",
          "label": "Shortest retained read",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--min_length"
          },
          "doc": "Purpose: Discard shorter reads before accumulating report statistics.\nValue: A nonnegative length in bases, inclusive. Zero leaves the lower bound unset.\nIf omitted: There is no user-supplied lower length cutoff.\nConditions: When both nonzero limits are set, the maximum must be at least the minimum. A run can produce a valid empty report.\nExample: Pass --min_length with the value 44.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_length"
          }
        },
        {
          "id": "max_length",
          "label": "Longest retained read",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--max_length"
          },
          "doc": "Purpose: Discard longer reads before accumulating report statistics.\nValue: A nonnegative length in bases, inclusive. Zero leaves the upper bound unset.\nIf omitted: There is no user-supplied upper length cutoff.\nConditions: Equal positive minimum and maximum retain reads of exactly that length.\nExample: Pass --max_length with the value 53.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max_length"
          }
        },
        {
          "id": "dup_length",
          "label": "Prefix used to count duplicates",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--dup_length"
          },
          "doc": "Purpose: Compare a prefix when counting duplicate and overrepresented reads.\nValue: A nonnegative integer in bases. Zero omits the override from the Java invocation.\nIf omitted: FastQC uses its built-in duplicate-key length.\nConditions: Shorter keys can group different reads with the same start. Inspect the deduplicated percentage in Sequence Duplication Levels.\nExample: Pass --dup_length with the value 12.",
          "taffish:cli": {
            "origin": "local",
            "long": "--dup_length"
          }
        },
        {
          "id": "threads",
          "label": "Analysis threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--threads"
          },
          "doc": "Purpose: Set the total thread request across the input files.\nValue: An integer. Use a positive count to request threads. Zero omits the Java thread setting.\nIf omitted: The Python launcher supplies four. The help describes the usable count as capped by available CPUs.\nConditions: One file can use up to four threads. Above four per file or with a nonmultiple above four the launcher can report a warning. File count and threads also set the Java heap multiplier.\nExample: Pass --threads with the value 8.",
          "taffish:cli": {
            "origin": "local",
            "long": "--threads",
            "short": "-t"
          }
        },
        {
          "id": "memory",
          "label": "Base heap per file",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--memory"
          },
          "doc": "Purpose: Set the base memory used to size the Java heap.\nValue: An integer from 100 to 25600 MB inclusive.\nIf omitted: The Python launcher uses 512 MB.\nConditions: For multiple files, the base is multiplied by the smaller of file count and max(1, threads divided by four, rounded down). Zero gives an invalid zero-sized Java heap.\nExample: Pass --memory with the value 128.",
          "taffish:cli": {
            "origin": "local",
            "long": "--memory"
          }
        },
        {
          "id": "phred64",
          "label": "Read legacy Phred+64 quality",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--phred64"
          },
          "doc": "Purpose: Decode the input quality characters using the older ASCII offset of 64.\nValue: A switch taking no argument.\nIf omitted: FastQC uses its normal quality decoding; the fixed FASTQ tests gave Phred+33 values.\nConditions: Use only for an input with the matching encoding. Inspect Mean in Per base sequence quality to check the decoded scores.\nExample: Enable --phred64.",
          "taffish:cli": {
            "origin": "local",
            "long": "--phred64"
          }
        },
        {
          "id": "nogroup",
          "label": "Report each position",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--nogroup"
          },
          "doc": "Purpose: Display a per-base interval for every observed base position.\nValue: A switch taking no argument.\nIf omitted: FastQC groups positions in longer reads.\nConditions: Output size and memory use can rise sharply on long reads. In the 180-base fixture the table grew from 44 groups to 180 rows.\nExample: Enable --nogroup.",
          "taffish:cli": {
            "origin": "local",
            "long": "--nogroup"
          }
        },
        {
          "id": "png",
          "label": "Embed PNG plots",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--png"
          },
          "doc": "Purpose: Use raster PNG data for report plots embedded in the HTML.\nValue: A switch taking no argument.\nIf omitted: The HTML uses SVG for plots.\nConditions: The separate ZIP can include both image formats. Inspect the HTML to determine the chosen embedding.\nExample: Enable --png.",
          "taffish:cli": {
            "origin": "local",
            "long": "--png"
          }
        },
        {
          "id": "extract",
          "label": "Extract report tables",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--extract"
          },
          "doc": "Purpose: Unpack the analysis ZIP beside the HTML after writing it.\nValue: A switch taking no argument.\nIf omitted: The report HTML and ZIP are kept and the archive remains packed.\nConditions: With --delete, the extracted directory and the separate HTML remain after the generated ZIP is removed.\nExample: Enable --extract.",
          "taffish:cli": {
            "origin": "local",
            "long": "--extract"
          }
        },
        {
          "id": "delete",
          "label": "Remove ZIP after extraction",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--delete"
          },
          "doc": "Purpose: Remove the newly generated analysis ZIP once its contents have been extracted.\nValue: A switch taking no argument.\nIf omitted: The generated ZIP is retained.\nConditions: This takes effect only with --extract. With --delete alone the ZIP remains.\nExample: Enable --delete.",
          "taffish:cli": {
            "origin": "local",
            "long": "--delete"
          }
        },
        {
          "id": "adapters",
          "label": "Adapter reference file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 13,
            "prefix": "--adapters",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Select the named adapter sequences used by the Adapter Content module.\nValue: A readable file with one name, tab and sequence per line. Lines beginning with # are comments.\nIf omitted: The packaged adapter list is used.\nConditions: Use a file visible to the runtime. Inspect the adapter names in the module table.\nExample: Select adapters.txt for --adapters.",
          "taffish:cli": {
            "origin": "local",
            "long": "--adapters",
            "short": "-a"
          }
        },
        {
          "id": "contaminants",
          "label": "Contaminant reference file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 14,
            "prefix": "--contaminants",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use named sequences to identify matches for overrepresented reads.\nValue: A readable file with one name, tab and sequence per line. Lines beginning with # are comments.\nIf omitted: The packaged contaminant list is used.\nConditions: The short -c spelling selects the same reference in this release.\nExample: Select contaminants.txt for --contaminants.",
          "taffish:cli": {
            "origin": "local",
            "long": "--contaminants",
            "short": "-c"
          }
        },
        {
          "id": "limits",
          "label": "Module thresholds and inclusion",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 15,
            "prefix": "--limits",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Set thresholds for module grades or disable a module.\nValue: A readable text file in the format of the packaged Configuration/limits.txt.\nIf omitted: FastQC uses its bundled module configuration.\nConditions: A disabled module has no data block. The example removes Adapter Content.\nExample: Select hide-adapters.txt for --limits.",
          "taffish:cli": {
            "origin": "local",
            "long": "--limits",
            "short": "-l"
          }
        },
        {
          "id": "dir",
          "label": "Directory for temporary files",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 16,
            "prefix": "--dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the directory Java can use for temporary report-generation files.\nValue: An existing writable directory inside the runtime.\nIf omitted: Java uses its normal temporary directory.\nConditions: Both -d and --dir work in this release.\nExample: Pass --dir with the value /tmp.",
          "taffish:cli": {
            "origin": "local",
            "long": "--dir",
            "short": "-d"
          }
        },
        {
          "id": "java",
          "label": "Java executable",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "--java",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the Java binary used to run FastQC.\nValue: A path to an executable Java interpreter inside the runtime.\nIf omitted: The launcher checks packaged Java locations and then uses java from PATH.\nConditions: The launcher checks that an explicit path exists. The selected binary must be executable.\nExample: Pass --java with the value /usr/bin/java.",
          "taffish:cli": {
            "origin": "local",
            "long": "--java",
            "short": "-j"
          }
        },
        {
          "id": "quiet",
          "label": "Suppress progress",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "--quiet"
          },
          "doc": "Purpose: Suppress normal analysis progress messages.\nValue: A switch taking no argument.\nIf omitted: Routine progress can appear on stderr.\nConditions: Errors can still produce diagnostics. Verify the expected reports.\nExample: Enable --quiet.",
          "taffish:cli": {
            "origin": "local",
            "long": "--quiet",
            "short": "-q"
          }
        },
        {
          "id": "debug",
          "label": "Show the Java launch settings",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "--debug"
          },
          "doc": "Purpose: Show the JVM argument list and selected launch settings on stdout.\nValue: A switch taking no argument.\nIf omitted: Launch debugging is disabled.\nConditions: Use this to check memory, input operands or mode settings alongside the resulting report.\nExample: Enable --debug.",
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
          "doc": "The analysis writes reports to files. Launch debugging and some runtime warnings appear on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Progress and native errors can appear on stderr. Check the exit status, report names and contents.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "html_reports",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Sample HTML reports",
          "doc": "Open each HTML report and confirm the input identifier.",
          "outputBinding": {
            "glob": [
              "*_fastqc.html",
              "*/*_fastqc.html"
            ]
          }
        },
        {
          "id": "zip_reports",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Sample result archives",
          "doc": "Read the module tables and summary in each retained archive.",
          "outputBinding": {
            "glob": [
              "*_fastqc.zip",
              "*/*_fastqc.zip"
            ]
          }
        },
        {
          "id": "extracted_reports",
          "type": {
            "type": "array",
            "items": "Directory"
          },
          "label": "Extracted report directories",
          "doc": "Inspect fastqc_data.txt, summary.txt, HTML and images when extraction was requested.",
          "outputBinding": {
            "glob": [
              "*_fastqc",
              "*/*_fastqc"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Finite uncompressed FASTQ from the selected local File is redirected to stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The analysis writes reports to files. Launch debugging and some runtime warnings appear on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress and native errors can appear on stderr. Check the exit status, report names and contents."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Automatic collection covers standard report names at the job root and one subdirectory down. Reports written beside external inputs or to other destinations require separate retrieval."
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
          "evidence": "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Checked genuine offline runs on artificial files, real report contents and expected diagnostics, including platform-specific FAST5 behavior."
          ],
          "evidence": "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json"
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
                "input": "stream_operand"
              },
              {
                "input": "outdir"
              },
              {
                "input": "min_length"
              },
              {
                "input": "max_length"
              },
              {
                "input": "dup_length"
              },
              {
                "input": "threads"
              },
              {
                "input": "memory"
              },
              {
                "input": "phred64"
              },
              {
                "input": "nogroup"
              },
              {
                "input": "png"
              },
              {
                "input": "extract"
              },
              {
                "input": "delete"
              },
              {
                "input": "adapters"
              },
              {
                "input": "contaminants"
              },
              {
                "input": "limits"
              },
              {
                "input": "dir"
              },
              {
                "input": "java"
              },
              {
                "input": "quiet"
              },
              {
                "input": "debug"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "named-stream",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "stream_operand"
              },
              "value": ""
            },
            "doc": "Supply a nonempty named stdin operand.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "stream_operand"
              }
            }
          },
          {
            "key": "base-memory",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "memory"
                  },
                  "value": 100
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "memory"
                  },
                  "value": 25600
                }
              ]
            },
            "doc": "Choose 100 through 25600 MB for the base heap.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "memory"
              }
            }
          },
          {
            "key": "nonnegative-threads",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "threads"
              },
              "value": 0
            },
            "doc": "Choose zero or a positive integer for --threads.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "threads"
              }
            }
          },
          {
            "key": "nonnegative-min-length",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "min_length"
              },
              "value": 0
            },
            "doc": "Choose zero or a positive integer for --min_length.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "min_length"
              }
            }
          },
          {
            "key": "nonnegative-max-length",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "max_length"
              },
              "value": 0
            },
            "doc": "Choose zero or a positive integer for --max_length.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "max_length"
              }
            }
          },
          {
            "key": "nonnegative-dup-length",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "dup_length"
              },
              "value": 0
            },
            "doc": "Choose zero or a positive integer for --dup_length.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "dup_length"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "read-stream",
            "label": "Analyze a finite FASTQ stream",
            "doc": "Provide finite FASTQ on stdin and give it exactly one native stdin:NAME operand.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "The selected finite FASTQ file supplies standard input."
            },
            "inputs": [
              {
                "input": "stream_source"
              },
              {
                "input": "stream_operand"
              },
              {
                "input": "outdir"
              },
              {
                "input": "min_length"
              },
              {
                "input": "max_length"
              },
              {
                "input": "dup_length"
              },
              {
                "input": "threads"
              },
              {
                "input": "memory"
              },
              {
                "input": "phred64"
              },
              {
                "input": "nogroup"
              },
              {
                "input": "png"
              },
              {
                "input": "extract"
              },
              {
                "input": "delete"
              },
              {
                "input": "adapters"
              },
              {
                "input": "contaminants"
              },
              {
                "input": "limits"
              },
              {
                "input": "dir"
              },
              {
                "input": "java"
              },
              {
                "input": "quiet"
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
                "input": "stream_operand"
              },
              {
                "input": "outdir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read four sequences from reads.fastq as stdin:reads and generate reads_fastqc.html and its ZIP.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Use the finite FASTQ selected in stream_source."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fastq"
                    }
                  },
                  {
                    "ref": {
                      "input": "stream_operand"
                    },
                    "value": "stdin:reads"
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  }
                ]
              },
              {
                "key": "label",
                "doc": "Name the input stdin:lane and collect lane_fastqc.html and its ZIP.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Use the finite FASTQ selected in stream_source."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fastq"
                    }
                  },
                  {
                    "ref": {
                      "input": "stream_operand"
                    },
                    "value": "stdin:lane"
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  }
                ]
              },
              {
                "key": "archive",
                "doc": "Extract a named stream report and remove its generated ZIP.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Use the finite FASTQ selected in stream_source."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fastq"
                    }
                  },
                  {
                    "ref": {
                      "input": "stream_operand"
                    },
                    "value": "stdin:lane"
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "extract"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "delete"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "references",
                "doc": "Use named references with the neutral control stream.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Use the finite FASTQ selected in stream_source."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "control.fastq"
                    }
                  },
                  {
                    "ref": {
                      "input": "stream_operand"
                    },
                    "value": "stdin:control"
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "adapters"
                    },
                    "value": {
                      "class": "File",
                      "location": "adapters.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "contaminants"
                    },
                    "value": {
                      "class": "File",
                      "location": "contaminants.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "png"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "legacy",
                "doc": "Decode the known legacy stream as Phred+64.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Use the finite FASTQ selected in stream_source."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "legacy.fastq"
                    }
                  },
                  {
                    "ref": {
                      "input": "stream_operand"
                    },
                    "value": "stdin:legacy"
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "phred64"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-read-stream",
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
                        "input": "stream_operand"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "html",
              "data",
              "archive"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
            ]
          },
          {
            "key": "length-stream",
            "label": "Filter a named stream by read length",
            "doc": "Supply a finite FASTQ stream and apply the same closed read-length range as the file form.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "The selected finite FASTQ file supplies standard input."
            },
            "inputs": [
              {
                "input": "stream_source"
              },
              {
                "input": "stream_operand"
              },
              {
                "input": "outdir"
              },
              {
                "input": "min_length"
              },
              {
                "input": "max_length"
              },
              {
                "input": "dup_length"
              },
              {
                "input": "threads"
              },
              {
                "input": "memory"
              },
              {
                "input": "phred64"
              },
              {
                "input": "nogroup"
              },
              {
                "input": "png"
              },
              {
                "input": "extract"
              },
              {
                "input": "delete"
              },
              {
                "input": "adapters"
              },
              {
                "input": "contaminants"
              },
              {
                "input": "limits"
              },
              {
                "input": "dir"
              },
              {
                "input": "java"
              },
              {
                "input": "quiet"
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
                "input": "stream_operand"
              },
              {
                "input": "outdir"
              },
              {
                "input": "min_length"
              },
              {
                "input": "max_length"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read stdin:lengths with minimum 44 bp and maximum 53 bp, retaining three reads and 141 bp.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Use the finite FASTQ selected in stream_source."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "lengths.fastq"
                    }
                  },
                  {
                    "ref": {
                      "input": "stream_operand"
                    },
                    "value": "stdin:lengths"
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "min_length"
                    },
                    "value": 44
                  },
                  {
                    "ref": {
                      "input": "max_length"
                    },
                    "value": 53
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-length-stream",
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
                            "input": "stream_source"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "stream_operand"
                          }
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "min_length"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "max_length"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "html",
              "data",
              "archive"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The analysis writes reports to files. Launch debugging and some runtime warnings appear on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Progress and native errors can appear on stderr. Check the exit status, report names and contents.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
            ]
          },
          {
            "key": "html",
            "label": "Per-sample HTML",
            "doc": "One HTML per successfully analyzed file or supported FAST5 group. WARN or FAIL module grades are reported within a successfully generated report.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
            ]
          },
          {
            "key": "data",
            "label": "QC counts and grades",
            "doc": "Read Total Sequences, Total Bases, Mean Length and Median Length under Basic Statistics in fastqc_data.txt. Mean length is truncated and an even sample uses the upper middle length. The Mean column in Per base sequence quality gives the decoded score for the position or interval. summary.txt lists module statuses.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
            ]
          },
          {
            "key": "archive",
            "label": "Report ZIP and extracted tree",
            "doc": "--extract also creates a directory; --extract --delete leaves the top-level HTML and extracted tree. --delete alone keeps the ZIP.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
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
      "id": "#fast5",
      "class": "CommandLineTool",
      "label": "Group basecalled FAST5 reads on amd64",
      "doc": "Supply a nonempty argument to --fast5, followed separately by one or more named directories or files. Group members by the names recognized by FastQC. The fixed amd64 image read the tested single-read HDF5 layout. The arm64 image reported a native HDF5 error and remained running until the bounded test was stopped. Check the actual group name in the resulting report.",
      "baseCommand": [
        "taf-fastqc",
        "fastqc"
      ],
      "inputs": [
        {
          "id": "fast5",
          "label": "Enable grouped FAST5 reading",
          "type": "string",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 45,
            "prefix": "--fast5",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Ask the Java reader to collect basecalled FAST5 inputs into groups.\nValue: One nonempty text argument, for example yes. Supply the paths as separate positional operands.\nIf omitted: The ordinary file form can read one supported basecalled FAST5 by its filename on amd64. This grouped form requires an explicit value.\nConditions: Even the text false enables the mode. A path placed immediately after --fast5 is consumed as its argument. Use the fixed amd64 build for the tested legacy FAST5 layout.\nExample: Pass --fast5 with the value yes.",
          "taffish:cli": {
            "origin": "local",
            "long": "--fast5"
          }
        },
        {
          "id": "directories",
          "label": "FAST5 directories",
          "type": [
            "null",
            {
              "type": "array",
              "items": "Directory"
            }
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 85,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Find compatible basecalled FAST5 group members within the selected directories.\nValue: One directory path per positional operand.\nIf omitted: No paths are supplied from this field.\nConditions: The fixed amd64 image handled members at the root and in an immediate child directory.\nExample: Pass the signals directory."
        },
        {
          "id": "files",
          "label": "Named FAST5 members",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 90,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Include these basecalled files as separate positional operands.\nValue: One file path per positional operand.\nIf omitted: No paths are supplied from this field.\nConditions: Files and directories can be combined. Select distinct members to avoid counting the same read twice.\nExample: Pass neutral_lane_run_read_1.fast5 as a separate path."
        },
        {
          "id": "outdir",
          "label": "Existing report directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--outdir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write generated reports in a chosen directory.\nValue: An existing writable directory in the container. A dot selects the current job directory.\nIf omitted: Named files write beside the inputs. A named stream writes in the working directory.\nConditions: This release requires the directory to exist. The Python launcher accepts the long spelling only.\nExample: Pass --outdir with the value ..",
          "taffish:cli": {
            "origin": "local",
            "long": "--outdir"
          }
        },
        {
          "id": "min_length",
          "label": "Shortest retained read",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--min_length"
          },
          "doc": "Purpose: Discard shorter reads before accumulating report statistics.\nValue: A nonnegative length in bases, inclusive. Zero leaves the lower bound unset.\nIf omitted: There is no user-supplied lower length cutoff.\nConditions: When both nonzero limits are set, the maximum must be at least the minimum. A run can produce a valid empty report.\nExample: Pass --min_length with the value 44.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_length"
          }
        },
        {
          "id": "max_length",
          "label": "Longest retained read",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--max_length"
          },
          "doc": "Purpose: Discard longer reads before accumulating report statistics.\nValue: A nonnegative length in bases, inclusive. Zero leaves the upper bound unset.\nIf omitted: There is no user-supplied upper length cutoff.\nConditions: Equal positive minimum and maximum retain reads of exactly that length.\nExample: Pass --max_length with the value 53.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max_length"
          }
        },
        {
          "id": "dup_length",
          "label": "Prefix used to count duplicates",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--dup_length"
          },
          "doc": "Purpose: Compare a prefix when counting duplicate and overrepresented reads.\nValue: A nonnegative integer in bases. Zero omits the override from the Java invocation.\nIf omitted: FastQC uses its built-in duplicate-key length.\nConditions: Shorter keys can group different reads with the same start. Inspect the deduplicated percentage in Sequence Duplication Levels.\nExample: Pass --dup_length with the value 12.",
          "taffish:cli": {
            "origin": "local",
            "long": "--dup_length"
          }
        },
        {
          "id": "threads",
          "label": "Analysis threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--threads"
          },
          "doc": "Purpose: Set the total thread request across the input files.\nValue: An integer. Use a positive count to request threads. Zero omits the Java thread setting.\nIf omitted: The Python launcher supplies four. The help describes the usable count as capped by available CPUs.\nConditions: One file can use up to four threads. Above four per file or with a nonmultiple above four the launcher can report a warning. File count and threads also set the Java heap multiplier.\nExample: Pass --threads with the value 8.",
          "taffish:cli": {
            "origin": "local",
            "long": "--threads",
            "short": "-t"
          }
        },
        {
          "id": "memory",
          "label": "Base heap per file",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--memory"
          },
          "doc": "Purpose: Set the base memory used to size the Java heap.\nValue: An integer from 100 to 25600 MB inclusive.\nIf omitted: The Python launcher uses 512 MB.\nConditions: For multiple files, the base is multiplied by the smaller of file count and max(1, threads divided by four, rounded down). Zero gives an invalid zero-sized Java heap.\nExample: Pass --memory with the value 128.",
          "taffish:cli": {
            "origin": "local",
            "long": "--memory"
          }
        },
        {
          "id": "phred64",
          "label": "Read legacy Phred+64 quality",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--phred64"
          },
          "doc": "Purpose: Decode the input quality characters using the older ASCII offset of 64.\nValue: A switch taking no argument.\nIf omitted: FastQC uses its normal quality decoding; the fixed FASTQ tests gave Phred+33 values.\nConditions: Use only for an input with the matching encoding. Inspect Mean in Per base sequence quality to check the decoded scores.\nExample: Enable --phred64.",
          "taffish:cli": {
            "origin": "local",
            "long": "--phred64"
          }
        },
        {
          "id": "nogroup",
          "label": "Report each position",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--nogroup"
          },
          "doc": "Purpose: Display a per-base interval for every observed base position.\nValue: A switch taking no argument.\nIf omitted: FastQC groups positions in longer reads.\nConditions: Output size and memory use can rise sharply on long reads. In the 180-base fixture the table grew from 44 groups to 180 rows.\nExample: Enable --nogroup.",
          "taffish:cli": {
            "origin": "local",
            "long": "--nogroup"
          }
        },
        {
          "id": "png",
          "label": "Embed PNG plots",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--png"
          },
          "doc": "Purpose: Use raster PNG data for report plots embedded in the HTML.\nValue: A switch taking no argument.\nIf omitted: The HTML uses SVG for plots.\nConditions: The separate ZIP can include both image formats. Inspect the HTML to determine the chosen embedding.\nExample: Enable --png.",
          "taffish:cli": {
            "origin": "local",
            "long": "--png"
          }
        },
        {
          "id": "extract",
          "label": "Extract report tables",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--extract"
          },
          "doc": "Purpose: Unpack the analysis ZIP beside the HTML after writing it.\nValue: A switch taking no argument.\nIf omitted: The report HTML and ZIP are kept and the archive remains packed.\nConditions: With --delete, the extracted directory and the separate HTML remain after the generated ZIP is removed.\nExample: Enable --extract.",
          "taffish:cli": {
            "origin": "local",
            "long": "--extract"
          }
        },
        {
          "id": "delete",
          "label": "Remove ZIP after extraction",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--delete"
          },
          "doc": "Purpose: Remove the newly generated analysis ZIP once its contents have been extracted.\nValue: A switch taking no argument.\nIf omitted: The generated ZIP is retained.\nConditions: This takes effect only with --extract. With --delete alone the ZIP remains.\nExample: Enable --delete.",
          "taffish:cli": {
            "origin": "local",
            "long": "--delete"
          }
        },
        {
          "id": "adapters",
          "label": "Adapter reference file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 13,
            "prefix": "--adapters",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Select the named adapter sequences used by the Adapter Content module.\nValue: A readable file with one name, tab and sequence per line. Lines beginning with # are comments.\nIf omitted: The packaged adapter list is used.\nConditions: Use a file visible to the runtime. Inspect the adapter names in the module table.\nExample: Select adapters.txt for --adapters.",
          "taffish:cli": {
            "origin": "local",
            "long": "--adapters",
            "short": "-a"
          }
        },
        {
          "id": "contaminants",
          "label": "Contaminant reference file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 14,
            "prefix": "--contaminants",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use named sequences to identify matches for overrepresented reads.\nValue: A readable file with one name, tab and sequence per line. Lines beginning with # are comments.\nIf omitted: The packaged contaminant list is used.\nConditions: The short -c spelling selects the same reference in this release.\nExample: Select contaminants.txt for --contaminants.",
          "taffish:cli": {
            "origin": "local",
            "long": "--contaminants",
            "short": "-c"
          }
        },
        {
          "id": "limits",
          "label": "Module thresholds and inclusion",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 15,
            "prefix": "--limits",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Set thresholds for module grades or disable a module.\nValue: A readable text file in the format of the packaged Configuration/limits.txt.\nIf omitted: FastQC uses its bundled module configuration.\nConditions: A disabled module has no data block. The example removes Adapter Content.\nExample: Select hide-adapters.txt for --limits.",
          "taffish:cli": {
            "origin": "local",
            "long": "--limits",
            "short": "-l"
          }
        },
        {
          "id": "dir",
          "label": "Directory for temporary files",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 16,
            "prefix": "--dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the directory Java can use for temporary report-generation files.\nValue: An existing writable directory inside the runtime.\nIf omitted: Java uses its normal temporary directory.\nConditions: Both -d and --dir work in this release.\nExample: Pass --dir with the value /tmp.",
          "taffish:cli": {
            "origin": "local",
            "long": "--dir",
            "short": "-d"
          }
        },
        {
          "id": "java",
          "label": "Java executable",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "--java",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the Java binary used to run FastQC.\nValue: A path to an executable Java interpreter inside the runtime.\nIf omitted: The launcher checks packaged Java locations and then uses java from PATH.\nConditions: The launcher checks that an explicit path exists. The selected binary must be executable.\nExample: Pass --java with the value /usr/bin/java.",
          "taffish:cli": {
            "origin": "local",
            "long": "--java",
            "short": "-j"
          }
        },
        {
          "id": "quiet",
          "label": "Suppress progress",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "--quiet"
          },
          "doc": "Purpose: Suppress normal analysis progress messages.\nValue: A switch taking no argument.\nIf omitted: Routine progress can appear on stderr.\nConditions: Errors can still produce diagnostics. Verify the expected reports.\nExample: Enable --quiet.",
          "taffish:cli": {
            "origin": "local",
            "long": "--quiet",
            "short": "-q"
          }
        },
        {
          "id": "debug",
          "label": "Show the Java launch settings",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "--debug"
          },
          "doc": "Purpose: Show the JVM argument list and selected launch settings on stdout.\nValue: A switch taking no argument.\nIf omitted: Launch debugging is disabled.\nConditions: Use this to check memory, input operands or mode settings alongside the resulting report.\nExample: Enable --debug.",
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
          "doc": "The analysis writes reports to files. Launch debugging and some runtime warnings appear on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Progress and native errors can appear on stderr. Check the exit status, report names and contents.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "html_reports",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Sample HTML reports",
          "doc": "Open each HTML report and confirm the input identifier.",
          "outputBinding": {
            "glob": [
              "*_fastqc.html",
              "*/*_fastqc.html"
            ]
          }
        },
        {
          "id": "zip_reports",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Sample result archives",
          "doc": "Read the module tables and summary in each retained archive.",
          "outputBinding": {
            "glob": [
              "*_fastqc.zip",
              "*/*_fastqc.zip"
            ]
          }
        },
        {
          "id": "extracted_reports",
          "type": {
            "type": "array",
            "items": "Directory"
          },
          "label": "Extracted report directories",
          "doc": "Inspect fastqc_data.txt, summary.txt, HTML and images when extraction was requested.",
          "outputBinding": {
            "glob": [
              "*_fastqc",
              "*/*_fastqc"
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
          "doc": "The analysis writes reports to files. Launch debugging and some runtime warnings appear on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress and native errors can appear on stderr. Check the exit status, report names and contents."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Automatic collection covers standard report names at the job root and one subdirectory down. Reports written beside external inputs or to other destinations require separate retrieval."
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
          "evidence": "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Checked genuine offline runs on artificial files, real report contents and expected diagnostics, including platform-specific FAST5 behavior."
          ],
          "evidence": "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json"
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
                "input": "fast5"
              },
              {
                "input": "directories"
              },
              {
                "input": "files"
              },
              {
                "input": "outdir"
              },
              {
                "input": "min_length"
              },
              {
                "input": "max_length"
              },
              {
                "input": "dup_length"
              },
              {
                "input": "threads"
              },
              {
                "input": "memory"
              },
              {
                "input": "phred64"
              },
              {
                "input": "nogroup"
              },
              {
                "input": "png"
              },
              {
                "input": "extract"
              },
              {
                "input": "delete"
              },
              {
                "input": "adapters"
              },
              {
                "input": "contaminants"
              },
              {
                "input": "limits"
              },
              {
                "input": "dir"
              },
              {
                "input": "java"
              },
              {
                "input": "quiet"
              },
              {
                "input": "debug"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "fast5-value",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "fast5"
              },
              "value": ""
            },
            "doc": "The grouped form requires a nonempty --fast5 value.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "fast5"
              }
            }
          },
          {
            "key": "signal-sources",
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
                        "input": "directories"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "directories"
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
                        "input": "files"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "files"
                      },
                      "min": 1
                    }
                  ]
                }
              ]
            },
            "doc": "Supply at least one directory or named FAST5 file.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
            ]
          },
          {
            "key": "base-memory",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "memory"
                  },
                  "value": 100
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "memory"
                  },
                  "value": 25600
                }
              ]
            },
            "doc": "Choose 100 through 25600 MB for the base heap.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "memory"
              }
            }
          },
          {
            "key": "nonnegative-threads",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "threads"
              },
              "value": 0
            },
            "doc": "Choose zero or a positive integer for --threads.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "threads"
              }
            }
          },
          {
            "key": "nonnegative-min-length",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "min_length"
              },
              "value": 0
            },
            "doc": "Choose zero or a positive integer for --min_length.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "min_length"
              }
            }
          },
          {
            "key": "nonnegative-max-length",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "max_length"
              },
              "value": 0
            },
            "doc": "Choose zero or a positive integer for --max_length.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "max_length"
              }
            }
          },
          {
            "key": "nonnegative-dup-length",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "dup_length"
              },
              "value": 0
            },
            "doc": "Choose zero or a positive integer for --dup_length.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "dup_length"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "directory",
            "label": "Analyze basecalled FAST5 directories",
            "doc": "Use the fixed linux/amd64 build and supply a directory containing the supported legacy single-read layout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fast5"
              },
              {
                "input": "outdir"
              },
              {
                "input": "directories"
              },
              {
                "input": "files"
              },
              {
                "input": "min_length"
              },
              {
                "input": "max_length"
              },
              {
                "input": "dup_length"
              },
              {
                "input": "threads"
              },
              {
                "input": "memory"
              },
              {
                "input": "phred64"
              },
              {
                "input": "nogroup"
              },
              {
                "input": "png"
              },
              {
                "input": "extract"
              },
              {
                "input": "delete"
              },
              {
                "input": "adapters"
              },
              {
                "input": "contaminants"
              },
              {
                "input": "limits"
              },
              {
                "input": "dir"
              },
              {
                "input": "java"
              },
              {
                "input": "quiet"
              },
              {
                "input": "debug"
              }
            ],
            "common": [
              {
                "input": "fast5"
              },
              {
                "input": "outdir"
              },
              {
                "input": "directories"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Analyze two basecalled reads found at the directory root and in its immediate child; the report has 84 bp.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fast5"
                    },
                    "value": "yes"
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "directories"
                    },
                    "value": [
                      {
                        "class": "Directory",
                        "location": "signals"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "extract",
                "doc": "Also extract the tables and graph files.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fast5"
                    },
                    "value": "yes"
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "directories"
                    },
                    "value": [
                      {
                        "class": "Directory",
                        "location": "signals"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "extract"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-directory",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "directories"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "directories"
                      },
                      "min": 1
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "html",
              "data",
              "archive"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
            ]
          },
          {
            "key": "file-list",
            "label": "Analyze named basecalled FAST5 files",
            "doc": "Supply individual FAST5 paths for the same grouping behavior.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fast5"
              },
              {
                "input": "outdir"
              },
              {
                "input": "files"
              },
              {
                "input": "directories"
              },
              {
                "input": "min_length"
              },
              {
                "input": "max_length"
              },
              {
                "input": "dup_length"
              },
              {
                "input": "threads"
              },
              {
                "input": "memory"
              },
              {
                "input": "phred64"
              },
              {
                "input": "nogroup"
              },
              {
                "input": "png"
              },
              {
                "input": "extract"
              },
              {
                "input": "delete"
              },
              {
                "input": "adapters"
              },
              {
                "input": "contaminants"
              },
              {
                "input": "limits"
              },
              {
                "input": "dir"
              },
              {
                "input": "java"
              },
              {
                "input": "quiet"
              },
              {
                "input": "debug"
              }
            ],
            "common": [
              {
                "input": "fast5"
              },
              {
                "input": "outdir"
              },
              {
                "input": "files"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply two separate file operands and verify the grouped result.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fast5"
                    },
                    "value": "yes"
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "signals/neutral_lane_run_read_1.fast5"
                      },
                      {
                        "class": "File",
                        "location": "signals/child/neutral_lane_run_read_2.fast5"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-file-list",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "files"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "files"
                      },
                      "min": 1
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "html",
              "data",
              "archive"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
            ]
          },
          {
            "key": "mixed",
            "label": "Group directories and named files",
            "doc": "Combine a directory with a separately named file; use nonoverlapping operands.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fast5"
              },
              {
                "input": "outdir"
              },
              {
                "input": "directories"
              },
              {
                "input": "files"
              },
              {
                "input": "min_length"
              },
              {
                "input": "max_length"
              },
              {
                "input": "dup_length"
              },
              {
                "input": "threads"
              },
              {
                "input": "memory"
              },
              {
                "input": "phred64"
              },
              {
                "input": "nogroup"
              },
              {
                "input": "png"
              },
              {
                "input": "extract"
              },
              {
                "input": "delete"
              },
              {
                "input": "adapters"
              },
              {
                "input": "contaminants"
              },
              {
                "input": "limits"
              },
              {
                "input": "dir"
              },
              {
                "input": "java"
              },
              {
                "input": "quiet"
              },
              {
                "input": "debug"
              }
            ],
            "common": [
              {
                "input": "fast5"
              },
              {
                "input": "outdir"
              },
              {
                "input": "directories"
              },
              {
                "input": "files"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the child directory and the distinct root file, totaling two sequences.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fast5"
                    },
                    "value": "yes"
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "directories"
                    },
                    "value": [
                      {
                        "class": "Directory",
                        "location": "signals/child"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "signals/neutral_lane_run_read_1.fast5"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-mixed",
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
                            "input": "directories"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "directories"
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
                            "input": "files"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "files"
                          },
                          "min": 1
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "html",
              "data",
              "archive"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The analysis writes reports to files. Launch debugging and some runtime warnings appear on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Progress and native errors can appear on stderr. Check the exit status, report names and contents.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
            ]
          },
          {
            "key": "html",
            "label": "Per-sample HTML",
            "doc": "One HTML per successfully analyzed file or supported FAST5 group. WARN or FAIL module grades are reported within a successfully generated report.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
            ]
          },
          {
            "key": "data",
            "label": "QC counts and grades",
            "doc": "Read Total Sequences, Total Bases, Mean Length and Median Length under Basic Statistics in fastqc_data.txt. Mean length is truncated and an even sample uses the upper middle length. The Mean column in Per base sequence quality gives the decoded score for the position or interval. summary.txt lists module statuses.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
            ]
          },
          {
            "key": "archive",
            "label": "Report ZIP and extracted tree",
            "doc": "--extract also creates a directory; --extract --delete leaves the top-level HTML and extracted tree. --delete alone keeps the ZIP.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/length-rounding-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/native-01/extract/files/reports/reads_fastqc/fastqc_data.txt"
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
      "id": "#desktop",
      "class": "CommandLineTool",
      "label": "Open the interactive FastQC desktop",
      "doc": "Start a session, wait for the ready URL, then open input files in the FastQC window. Save reports from the File menu. Closing the application ends the session; Ctrl-C requests shutdown. An interactive user and a reachable private session are needed. Keep host publication on loopback. An automated job must arrange the interaction and a bounded shutdown separately.",
      "baseCommand": [
        "taf-fastqc",
        "fastqc-gui"
      ],
      "inputs": [
        {
          "id": "outdir",
          "label": "Desktop output directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--outdir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the working directory for the desktop process and a location for manual exports.\nValue: A writable directory path visible in the container. The helper creates missing parents.\nIf omitted: The helper uses its current working directory.\nConditions: Select the export filename in the FastQC Save dialog. A persistent mounted destination is needed to keep reports after the enclosing container exits.\nExample: Pass --outdir with the value reports.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outdir"
          }
        },
        {
          "id": "log_dir",
          "label": "Parent for private session logs",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--log-dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Keep the session's component logs and geometry below a chosen parent.\nValue: A writable directory path. The helper creates a unique fastqc-gui-* child with mode 0700.\nIf omitted: The session uses a unique directory inside the runtime's temporary location.\nConditions: The helper prints the exact child path. Use a persistent private directory for later inspection; the session directory can contain private runtime state.\nExample: Pass --log-dir with the value session logs.",
          "taffish:cli": {
            "origin": "local",
            "long": "--log-dir"
          }
        },
        {
          "id": "port",
          "label": "HTTP port in the runtime",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--port"
          },
          "doc": "Purpose: Choose the noVNC HTTP listener port within the running environment.\nValue: An integer from 1024 to 65535.\nIf omitted: The helper uses 5800.\nConditions: Use an available port distinct from the VNC port. Host port mapping is configured by the runtime operator.\nExample: Pass --port with the value 15883.",
          "taffish:cli": {
            "origin": "local",
            "long": "--port"
          }
        },
        {
          "id": "host_port",
          "label": "Port displayed to the user",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--host-port"
          },
          "doc": "Purpose: Print the host-side HTTP port in the session URL.\nValue: An integer from 1024 to 65535.\nIf omitted: The URL displays the internal HTTP port.\nConditions: Set this to an existing host-side loopback mapping when its port differs. This setting changes only the displayed connection information.\nExample: Pass --host-port with the value 15983.",
          "taffish:cli": {
            "origin": "local",
            "long": "--host-port"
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
            "position": 5,
            "prefix": "--vnc-port"
          },
          "doc": "Purpose: Choose the loopback VNC port used by the helper inside the runtime.\nValue: An integer from 1024 to 65535.\nIf omitted: The helper uses 5901.\nConditions: Choose a free port different from the HTTP port.\nExample: Pass --vnc-port with the value 15901.",
          "taffish:cli": {
            "origin": "local",
            "long": "--vnc-port"
          }
        },
        {
          "id": "display",
          "label": "Virtual display number",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--display",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select a free X display for this session.\nValue: A colon followed by one to four decimal digits.\nIf omitted: The helper uses :1.\nConditions: A display in use or with existing endpoints must be left to its owner.\nExample: Pass --display with the value :87.",
          "taffish:cli": {
            "origin": "local",
            "long": "--display"
          }
        },
        {
          "id": "geometry",
          "label": "Virtual desktop dimensions",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--geometry",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Size the virtual desktop that hosts the FastQC window.\nValue: WIDTHxHEIGHT in pixels. Width ranges from 1200 to 3840 and height from 768 to 2160.\nIf omitted: The helper uses 1440x900.\nConditions: This is the virtual desktop size. The window has its own margins, and the browser may scale its view.\nExample: Pass --geometry with the value 1200x768.",
          "taffish:cli": {
            "origin": "local",
            "long": "--geometry"
          }
        },
        {
          "id": "bind_address",
          "label": "Address for the HTTP listener",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--bind-address",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the interface on which the helper listens for the desktop HTTP connection.\nValue: 127.0.0.1 selects runtime loopback; 0.0.0.0 listens on runtime interfaces.\nIf omitted: The helper binds to 0.0.0.0 inside the runtime.\nConditions: There is no session authentication. Keep any host publication on loopback; choose the binding compatible with the runtime network mode.\nExample: Pass --bind-address with the value 127.0.0.1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bind-address"
          }
        },
        {
          "id": "url_host",
          "label": "Host shown in the desktop URL",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--url-host",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the hostname or IPv4 address printed in the session URL.\nValue: A nonempty string of ASCII letters, digits, dots, underscores or hyphens.\nIf omitted: The helper prints 127.0.0.1.\nConditions: This controls the displayed address only. The HTTP listening address is chosen separately.\nExample: Pass --url-host with the value localhost.",
          "taffish:cli": {
            "origin": "local",
            "long": "--url-host"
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
            "position": 10,
            "prefix": "--startup-timeout"
          },
          "doc": "Purpose: Limit how long the helper waits for the FastQC window and session checks to become ready.\nValue: A number of seconds from 1 through 300; fractional seconds are accepted.\nIf omitted: The helper uses 60 seconds.\nConditions: For a timeout, inspect the component logs at the session path. The interactive session stays open after successful startup.\nExample: Pass --startup-timeout with the value 40.5.",
          "taffish:cli": {
            "origin": "local",
            "long": "--startup-timeout"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The helper prints its private log location, connection information, readiness and shutdown status.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Argument errors can appear on stderr. Runtime diagnostics may also be printed to stdout or written to individual component logs.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "desktop_html",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Saved desktop HTML",
          "doc": "HTML reports explicitly saved by the desktop user.",
          "outputBinding": {
            "glob": [
              "*.html",
              "*/*.html"
            ]
          }
        },
        {
          "id": "desktop_zip",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Saved desktop archives",
          "doc": "Companion archives for reports saved from the File menu.",
          "outputBinding": {
            "glob": [
              "*.zip",
              "*/*.zip"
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
          "doc": "The helper prints its private log location, connection information, readiness and shutdown status."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Argument errors can appear on stderr. Runtime diagnostics may also be printed to stdout or written to individual component logs."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Manual saves may use user-selected names or directories. Automatic collection covers HTML/ZIP at the job root and one level below. The private session tree is available at the printed path."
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
          "evidence": "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Verified private X11 open/save, report contents and session cleanup on linux/arm64 with no published ports."
          ],
          "evidence": "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/gui-01/result.json"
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
            "key": "range-port",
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
            "doc": "Use an unprivileged port from 1024 through 65535.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docker/fastqc-gui",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/gui-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/gui-arguments-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "port"
              }
            }
          },
          {
            "key": "range-host-port",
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
            "doc": "Use an unprivileged port from 1024 through 65535.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docker/fastqc-gui",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/gui-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/gui-arguments-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "host_port"
              }
            }
          },
          {
            "key": "range-vnc-port",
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
            "doc": "Use an unprivileged port from 1024 through 65535.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docker/fastqc-gui",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/gui-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/gui-arguments-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "vnc_port"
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
            "doc": "Use one of the two addresses supported by the helper.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docker/fastqc-gui",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/gui-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/gui-arguments-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "bind_address"
              }
            }
          },
          {
            "key": "startup-range",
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
            "doc": "Allow from 1 to 300 seconds for readiness.",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docker/fastqc-gui",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/gui-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/gui-arguments-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "startup_timeout"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "loopback",
            "label": "Open the private desktop",
            "doc": "Start the GUI in an isolated runtime using loopback. Open a FASTQ in the desktop and save its report when needed.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "bind_address"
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
                "input": "display"
              },
              {
                "input": "geometry"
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
                "input": "bind_address"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Start the GUI in an isolated runtime using loopback. Open a FASTQ in the desktop and save its report when needed.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bind_address"
                    },
                    "value": "127.0.0.1"
                  }
                ]
              },
              {
                "key": "save-report",
                "doc": "Open reads.fastq from a directory visible to the desktop, then save gui_sample.html under reports. Inspect the companion ZIP for the four reads.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bind_address"
                    },
                    "value": "127.0.0.1"
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "reports"
                  },
                  {
                    "ref": {
                      "input": "log_dir"
                    },
                    "value": "session logs"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-loopback",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "bind_address"
                  },
                  "value": "127.0.0.1"
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docker/fastqc-gui",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/gui-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/gui-arguments-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "session",
              "exports",
              "logs"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docker/fastqc-gui",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/gui-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/gui-arguments-01/result.json"
            ]
          },
          {
            "key": "custom-session",
            "label": "Choose desktop, ports and startup deadline",
            "doc": "Run with a named display and a constrained desktop, and use the existing host route indicated by the printed URL.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "bind_address"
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
                "input": "display"
              },
              {
                "input": "geometry"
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
                "input": "bind_address"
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
                "input": "display"
              },
              {
                "input": "geometry"
              },
              {
                "input": "url_host"
              },
              {
                "input": "startup_timeout"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Run with a named display and a constrained desktop, and use the existing host route indicated by the printed URL.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bind_address"
                    },
                    "value": "127.0.0.1"
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "reports"
                  },
                  {
                    "ref": {
                      "input": "log_dir"
                    },
                    "value": "session logs"
                  },
                  {
                    "ref": {
                      "input": "port"
                    },
                    "value": 15883
                  },
                  {
                    "ref": {
                      "input": "host_port"
                    },
                    "value": 15983
                  },
                  {
                    "ref": {
                      "input": "vnc_port"
                    },
                    "value": 15901
                  },
                  {
                    "ref": {
                      "input": "display"
                    },
                    "value": ":87"
                  },
                  {
                    "ref": {
                      "input": "geometry"
                    },
                    "value": "1200x768"
                  },
                  {
                    "ref": {
                      "input": "url_host"
                    },
                    "value": "localhost"
                  },
                  {
                    "ref": {
                      "input": "startup_timeout"
                    },
                    "value": 40.5
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-custom-session",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "geometry"
                      }
                    },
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
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docker/fastqc-gui",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/gui-01/result.json",
                  "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/gui-arguments-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "session",
              "exports",
              "logs"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docker/fastqc-gui",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/gui-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/gui-arguments-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The helper prints its private log location, connection information, readiness and shutdown status.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docker/fastqc-gui",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/gui-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/gui-arguments-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Argument errors can appear on stderr. Runtime diagnostics may also be printed to stdout or written to individual component logs.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docker/fastqc-gui",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/gui-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/gui-arguments-01/result.json"
            ]
          },
          {
            "key": "session",
            "label": "Interactive FastQC window",
            "doc": "Wait for the ready line. Access the session via a private route configured for the runtime. A session can end without any saved report.",
            "kind": "side-effect",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docker/fastqc-gui",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/gui-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/gui-arguments-01/result.json"
            ]
          },
          {
            "key": "exports",
            "label": "Manually saved reports",
            "doc": "Open a file, wait for the quality modules, and save an HTML report. The tested Save dialog also produced a companion ZIP with fastqc_data.txt and summary.txt.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docker/fastqc-gui",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/gui-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/gui-arguments-01/result.json"
            ]
          },
          {
            "key": "logs",
            "label": "Session logs",
            "doc": "The helper prints a unique private session directory with component logs and geometry. An explicitly mounted --log-dir parent permits later inspection.",
            "kind": "directory",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/image/native-launcher",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/intake-03/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/source/package/docker/fastqc-gui",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/gui-01/result.json",
              "../../../../../../logs/bio/tools/fastqc/0.13.0-r1/rev-1/gui-arguments-01/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "partial",
          "basis": "Native syntax additionally validates the geometry, display and URL host, the HTTP/VNC port inequality, port availability and writable destinations. Saving an export requires desktop interaction."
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
