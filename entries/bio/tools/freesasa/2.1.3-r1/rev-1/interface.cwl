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
  "taffish:entryBasis": "The tagged launcher wraps one FreeSASA executable. Both indexed images install only freesasa under /opt/freesasa/bin. The native calculation and its help, version and compatibility queries are covered. C headers, libraries and classifier data are release assets.",
  "taffish:app": {
    "repository": "https://github.com/taffish/freesasa",
    "name": "freesasa",
    "version": "2.1.3-r1",
    "command": "taf-freesasa"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a FreeSASA task",
      "doc": "Choose file input for positional PDB or mmCIF files and stream input for a finite coordinate stream. Both forms can return the default streams, a named surface file, a named diagnostic file, or both named files. Use the explicit native executable for manual data calls, for example taf-freesasa freesasa two-chains.pdb. The single bare filename shorthand in the package guide selects a container command.",
      "baseCommand": [
        "taf-freesasa",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The launcher prints its packaged guide. The linked task forms describe tested invocations.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Standard error is normally empty.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "This form uses named inputs or a query without data. Leave stdin unused."
        },
        "stdout": {
          "role": "data",
          "doc": "The launcher prints its packaged guide. The linked task forms describe tested invocations."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Standard error is normally empty."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Fixed release source and outputs from the indexed ARM64 and AMD64 images.",
        "noParameters": true
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-03",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#release",
            "#preview",
            "#native-help",
            "#native-version",
            "#deprecated",
            "#files",
            "#stream"
          ]
        },
        "aliases": [],
        "groups": [],
        "rules": [],
        "scenarios": [
          {
            "key": "show",
            "label": "Choose a FreeSASA task",
            "doc": "Choose file input for positional PDB or mmCIF files and stream input for a finite coordinate stream. Both forms can return the default streams, a named surface file, a named diagnostic file, or both named files. Use the explicit native executable for manual data calls, for example taf-freesasa freesasa two-chains.pdb. The single bare filename shorthand in the package guide selects a container command.",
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
                "doc": "Choose file input for positional PDB or mmCIF files and stream input for a finite coordinate stream. Both forms can return the default streams, a named surface file, a named diagnostic file, or both named files. Use the explicit native executable for manual data calls, for example taf-freesasa freesasa two-chains.pdb. The single bare filename shorthand in the package guide selects a container command.",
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
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The launcher prints its packaged guide. The linked task forms describe tested invocations.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Standard error is normally empty.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the declared native inputs, output destinations and tasks. The input contents and runtime filesystem are checked by FreeSASA."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#release",
      "class": "CommandLineTool",
      "label": "Identify the package release",
      "doc": "Use the package query to read its command, packaging revision and repository. No coordinate input is required.",
      "baseCommand": [
        "taf-freesasa",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The launcher prints package freesasa and version 2.1.3-r1.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Standard error is normally empty.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "This form uses named inputs or a query without data. Leave stdin unused."
        },
        "stdout": {
          "role": "data",
          "doc": "The launcher prints package freesasa and version 2.1.3-r1."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Standard error is normally empty."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Fixed release source and outputs from the indexed ARM64 and AMD64 images.",
        "noParameters": true
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-03",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf"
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
            "label": "Identify the package release",
            "doc": "Use the package query to read its command, packaging revision and repository. No coordinate input is required.",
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
                "doc": "Use the package query to read its command, packaging revision and repository. No coordinate input is required.",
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
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/host---version/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The launcher prints package freesasa and version 2.1.3-r1.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/host---version/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Standard error is normally empty.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/host---version/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the declared native inputs, output destinations and tasks. The input contents and runtime filesystem are checked by FreeSASA."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#preview",
      "class": "CommandLineTool",
      "label": "Preview the default native command",
      "doc": "Print the generated backend script for a default launch. A manual preview may append explicit freesasa arguments after --compile.",
      "baseCommand": [
        "taf-freesasa",
        "--compile"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The script names the FreeSASA package image and its default executable.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Standard error is normally empty.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "This form uses named inputs or a query without data. Leave stdin unused."
        },
        "stdout": {
          "role": "data",
          "doc": "The script names the FreeSASA package image and its default executable."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Standard error is normally empty."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Fixed release source and outputs from the indexed ARM64 and AMD64 images.",
        "noParameters": true
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-03",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf"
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
            "label": "Preview the default native command",
            "doc": "Print the generated backend script for a default launch. A manual preview may append explicit freesasa arguments after --compile.",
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
                "doc": "Print the generated backend script for a default launch. A manual preview may append explicit freesasa arguments after --compile.",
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
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/docker/default/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The script names the FreeSASA package image and its default executable.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/docker/default/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Standard error is normally empty.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/docker/default/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the declared native inputs, output destinations and tasks. The input contents and runtime filesystem are checked by FreeSASA."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#native-help",
      "class": "CommandLineTool",
      "label": "Read the native option reference",
      "doc": "Read FreeSASA's native command help, including the format choices and repeatable options.",
      "baseCommand": [
        "taf-freesasa",
        "freesasa",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The program prints its usage and options to standard output.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Standard error is normally empty.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "This form uses named inputs or a query without data. Leave stdin unused."
        },
        "stdout": {
          "role": "data",
          "doc": "The program prints its usage and options to standard output."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Standard error is normally empty."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Fixed release source and outputs from the indexed ARM64 and AMD64 images.",
        "noParameters": true
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-03",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf"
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
            "label": "Read the native option reference",
            "doc": "Read FreeSASA's native command help, including the format choices and repeatable options.",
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
                "doc": "Read FreeSASA's native command help, including the format choices and repeatable options.",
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
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/arm64/help/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The program prints its usage and options to standard output.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/arm64/help/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Standard error is normally empty.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/arm64/help/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the declared native inputs, output destinations and tasks. The input contents and runtime filesystem are checked by FreeSASA."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#native-version",
      "class": "CommandLineTool",
      "label": "Read the native version",
      "doc": "Identify the upstream CLI inside the indexed image.",
      "baseCommand": [
        "taf-freesasa",
        "freesasa",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the FreeSASA 2.1.3 version and accompanying information on standard output.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Standard error is normally empty.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "This form uses named inputs or a query without data. Leave stdin unused."
        },
        "stdout": {
          "role": "data",
          "doc": "Read the FreeSASA 2.1.3 version and accompanying information on standard output."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Standard error is normally empty."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Fixed release source and outputs from the indexed ARM64 and AMD64 images.",
        "noParameters": true
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-03",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf"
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
            "label": "Read the native version",
            "doc": "Identify the upstream CLI inside the indexed image.",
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
                "doc": "Identify the upstream CLI inside the indexed image.",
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
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/arm64/version/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the FreeSASA 2.1.3 version and accompanying information on standard output.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/arm64/version/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Standard error is normally empty.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/arm64/version/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the declared native inputs, output destinations and tasks. The input contents and runtime filesystem are checked by FreeSASA."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#deprecated",
      "class": "CommandLineTool",
      "label": "Read the native compatibility guide",
      "doc": "Read the older flag spellings and their current format equivalents on standard error.",
      "baseCommand": [
        "taf-freesasa",
        "freesasa",
        "--deprecated"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "This query leaves standard output empty.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "The native compatibility guide appears in capture.stderr.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "This form uses named inputs or a query without data. Leave stdin unused."
        },
        "stdout": {
          "role": "unknown",
          "doc": "This query leaves standard output empty."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The native compatibility guide appears in capture.stderr."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Fixed release source and outputs from the indexed ARM64 and AMD64 images.",
        "noParameters": true
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-03",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf"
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
            "label": "Read the native compatibility guide",
            "doc": "Read the older flag spellings and their current format equivalents on standard error.",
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
                "doc": "Read the older flag spellings and their current format equivalents on standard error.",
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
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/arm64/deprecated/stderr"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "This query leaves standard output empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/arm64/deprecated/stderr"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The native compatibility guide appears in capture.stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/arm64/deprecated/stderr"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the declared native inputs, output destinations and tasks. The input contents and runtime filesystem are checked by FreeSASA."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#files",
      "class": "CommandLineTool",
      "label": "Calculate surface area from named coordinate files",
      "doc": "Calculate solvent-accessible surface area from named coordinate files. The release launcher uses an explicit freesasa command before its arguments. Absolute surface areas are in Å². A normal PDB file reports the first model with all included chains together. Use the split, group or selection task to change how surfaces are calculated or summarized.",
      "baseCommand": [
        "taf-freesasa",
        "freesasa"
      ],
      "inputs": [
        {
          "id": "lee",
          "label": "Use Lee & Richards slicing",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "--lee-richards"
          },
          "doc": "Purpose: Integrate exposed arcs over slices through each atom.\nValue: A switch taking no extra argument.\nIf omitted: Lee & Richards is the native default when neither algorithm is set.\nConditions: Choose one algorithm per call.\nExample: Enable --lee-richards.",
          "taffish:cli": {
            "origin": "local",
            "long": "--lee-richards",
            "short": "-L"
          }
        },
        {
          "id": "shrake",
          "label": "Use Shrake & Rupley sampling",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--shrake-rupley"
          },
          "doc": "Purpose: Estimate accessible area using test points on each atom.\nValue: A switch taking no extra argument.\nIf omitted: The native algorithm is Lee & Richards.\nConditions: Choose one algorithm per call.\nExample: Enable --shrake-rupley.",
          "taffish:cli": {
            "origin": "local",
            "long": "--shrake-rupley",
            "short": "-S"
          }
        },
        {
          "id": "probe",
          "label": "Probe radius",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--probe-radius"
          },
          "doc": "Purpose: Set the radius added to atom radii for the accessible-surface calculation.\nValue: A positive finite number in Å.\nIf omitted: Native default is 1.4 Å.\nConditions: Zero and negative values fail in this build.\nExample: 1.2 uses a probe radius of 1.2 Å.",
          "taffish:cli": {
            "origin": "local",
            "long": "--probe-radius",
            "short": "-p"
          }
        },
        {
          "id": "resolution",
          "label": "Surface resolution",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--resolution"
          },
          "doc": "Purpose: Set the number of slices or test points for each atom.\nValue: A positive integer. Lee & Richards uses slices, Shrake & Rupley uses test points.\nIf omitted: The native defaults are 20 slices or 100 test points, respectively.\nConditions: Use at least 1.\nExample: 180 with Shrake & Rupley uses 180 test points per atom.",
          "taffish:cli": {
            "origin": "local",
            "long": "--resolution",
            "short": "-n"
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
            "position": 5,
            "prefix": "--n-threads"
          },
          "doc": "Purpose: Choose the number of calculation threads.\nValue: A positive integer thread count.\nIf omitted: The indexed builds use two by default.\nConditions: Both indexed images support threaded calculation.\nExample: 1 runs with one calculation thread.",
          "taffish:cli": {
            "origin": "local",
            "long": "--n-threads",
            "short": "-t"
          }
        },
        {
          "id": "radii",
          "label": "Built-in radius classifier",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "protor",
                "naccess"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--radii"
          },
          "doc": "Purpose: Choose a built-in set of atomic radii and classes.\nValue: protor selects ProtOr and naccess selects the NACCESS classifier.\nIf omitted: The native classifier is ProtOr.\nConditions: Choose one radius source. Occupancy-based radii and a custom file are separate alternatives.\nExample: naccess uses the built-in NACCESS mapping.",
          "taffish:cli": {
            "origin": "local",
            "long": "--radii"
          }
        },
        {
          "id": "config",
          "label": "Custom radius classifier",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 7,
            "prefix": "--config-file",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load atom names, radii and classes from a FreeSASA classifier file.\nValue: One readable classifier configuration in the upstream text format.\nIf omitted: The built-in ProtOr classifier applies unless another radius source is selected.\nConditions: Use this as the only radius source. RSA output with custom radii has N/A in relative-area columns.\nExample: classifier.config supplies the release's ProtOr configuration as a file.",
          "taffish:cli": {
            "origin": "local",
            "long": "--config-file",
            "short": "-c"
          }
        },
        {
          "id": "occupancy",
          "label": "Read radii from occupancy",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--radius-from-occupancy"
          },
          "doc": "Purpose: Use the occupancy column of PDB atoms as their radii in Å.\nValue: A switch taking no extra argument.\nIf omitted: Use the specified classifier or the default ProtOr radii.\nConditions: Prepare numerical radii in the occupancy column. Use this as the only radius source.\nExample: Enable --radius-from-occupancy.",
          "taffish:cli": {
            "origin": "local",
            "long": "--radius-from-occupancy",
            "short": "-O"
          }
        },
        {
          "id": "hetatm",
          "label": "Include HETATM records",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--hetatm"
          },
          "doc": "Purpose: Include eligible heteroatom records when reading coordinates.\nValue: A switch taking no extra argument.\nIf omitted: The native reader skips HETATM records.\nConditions: Hydrogen inclusion and unknown-atom treatment are controlled separately.\nExample: Enable --hetatm.",
          "taffish:cli": {
            "origin": "local",
            "long": "--hetatm",
            "short": "-H"
          }
        },
        {
          "id": "hydrogen",
          "label": "Include hydrogen atoms",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--hydrogen"
          },
          "doc": "Purpose: Allow hydrogen coordinates in the surface calculation.\nValue: A switch taking no extra argument.\nIf omitted: The native reader skips hydrogen atoms.\nConditions: The radius classifier or unknown-atom policy must handle the hydrogen atoms.\nExample: Enable --hydrogen.",
          "taffish:cli": {
            "origin": "local",
            "long": "--hydrogen",
            "short": "-Y"
          }
        },
        {
          "id": "unknown",
          "label": "Unknown atoms",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "guess",
                "skip",
                "halt"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--unknown"
          },
          "doc": "Purpose: Choose the action when the classifier lacks an atom.\nValue: guess infers a radius when possible, skip drops the atom and halt ends the run with an error.\nIf omitted: FreeSASA attempts to guess.\nConditions: Inspect diagnostics and the atom count. Changing the admitted atoms can change the total area.\nExample: skip omits an unrecognized atom from the calculation.",
          "taffish:cli": {
            "origin": "local",
            "long": "--unknown"
          }
        },
        {
          "id": "cif",
          "label": "Read mmCIF coordinates",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--cif"
          },
          "doc": "Purpose: Select the mmCIF coordinate parser for all supplied structures.\nValue: A switch taking no extra argument.\nIf omitted: The native parser reads PDB records.\nConditions: Supply the matching content format for every input. File suffixes do not switch the parser.\nExample: Enable --cif.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cif"
          }
        },
        {
          "id": "split_models",
          "label": "Calculate each model separately",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--separate-models"
          },
          "doc": "Purpose: Return an independent accessible area for every input model.\nValue: A switch taking no extra argument.\nIf omitted: The first model is read unless models are explicitly joined.\nConditions: Use a named file for PDB splitting. The package also accepts a finite mmCIF stream.\nExample: Enable --separate-models.",
          "taffish:cli": {
            "origin": "local",
            "long": "--separate-models",
            "short": "-M"
          }
        },
        {
          "id": "join_models",
          "label": "Calculate all models together",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--join-models"
          },
          "doc": "Purpose: Combine model atoms into one coordinate structure for the calculation.\nValue: A switch taking no extra argument.\nIf omitted: The first model is read unless models are split.\nConditions: Choose either join or separate. Coincident coordinates in the test models gave NaN atom areas and no JSON total despite exit zero. Check finite results.\nExample: Enable --join-models.",
          "taffish:cli": {
            "origin": "local",
            "long": "--join-models",
            "short": "-m"
          }
        },
        {
          "id": "split_chains",
          "label": "Calculate each isolated chain",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--separate-chains"
          },
          "doc": "Purpose: Calculate each chain as a separate structure.\nValue: A switch taking no extra argument.\nIf omitted: Area is calculated with all included chains in the same structure.\nConditions: This changes exposed surfaces at interfaces. Named PDB files and finite mmCIF streams support chain splitting.\nExample: Enable --separate-chains.",
          "taffish:cli": {
            "origin": "local",
            "long": "--separate-chains",
            "short": "-C"
          }
        },
        {
          "id": "groups",
          "label": "Single-character chain groups",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "--chain-groups",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Append independent calculations for selected groups of chains.\nValue: One string. Consecutive one-character chain labels form one group and + separates groups.\nIf omitted: Only the requested ungrouped structures are reported.\nConditions: Labels use ASCII letters or digits and must exist. This option conflicts with --separate-chains.\nExample: A+B adds a separate result for A and a separate result for B after the whole structure.",
          "taffish:cli": {
            "origin": "local",
            "long": "--chain-groups",
            "short": "-g"
          }
        },
        {
          "id": "long_groups",
          "label": "Groups with longer chain labels",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "--long-chain-groups",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Append group calculations using complete chain labels.\nValue: One string. Separate chain labels by / and independent groups by +. This build accepts labels up to three characters.\nIf omitted: No groups are added through this spelling.\nConditions: Every requested label must exist in the structure being processed.\nExample: A/B adds a result calculated with chains A and B together.",
          "taffish:cli": {
            "origin": "local",
            "long": "--long-chain-groups",
            "short": "-G"
          }
        },
        {
          "id": "selection",
          "label": "First atom selection",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "--select",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Report the accessible area for a named atom selection in its current structure.\nValue: One name, a comma, then a FreeSASA selection expression. The complete string is one native argument.\nIf omitted: No selection is added by this field.\nConditions: The two fields each emit their own --select. For additional selections the native CLI accepts further occurrences.\nExample: alpha, chain A selects the named chain.",
          "taffish:cli": {
            "origin": "local",
            "long": "--select"
          }
        },
        {
          "id": "selection_two",
          "label": "Second atom selection",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "--select",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Report the accessible area for a named atom selection in its current structure.\nValue: One name, a comma, then a FreeSASA selection expression. The complete string is one native argument.\nIf omitted: No selection is added by this field.\nConditions: The two fields each emit their own --select. For additional selections the native CLI accepts further occurrences.\nExample: beta, chain B selects the named chain.",
          "taffish:cli": {
            "origin": "local",
            "long": "--select"
          }
        },
        {
          "id": "depth",
          "label": "Structured report depth",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "structure",
                "chain",
                "residue",
                "atom"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--depth"
          },
          "doc": "Purpose: Choose the deepest level reported in JSON or XML.\nValue: structure reports the whole model, chain adds per-chain totals, residue adds residues and atom adds individual atom areas.\nIf omitted: The native output depth is chain.\nConditions: Use the long spelling. This version rejects the -d shown in its manual.\nExample: atom includes the atomic radius and accessible area in JSON.",
          "taffish:cli": {
            "origin": "local",
            "long": "--depth"
          }
        },
        {
          "id": "quiet",
          "label": "Suppress ordinary warnings",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "--no-warnings"
          },
          "doc": "Purpose: Silence ordinary warnings such as an inferred atom radius.\nValue: A switch taking no extra argument.\nIf omitted: FreeSASA reports its usual warnings.\nConditions: Errors can still terminate the calculation. Inspect the process exit status.\nExample: Enable --no-warnings.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-warnings",
            "short": "-w"
          }
        },
        {
          "id": "fmt_log",
          "label": "Summary log",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "--format=log"
          },
          "doc": "Purpose: Get calculation settings, atom count, the absolute total and amounts by class and chain.\nValue: A switch taking no extra argument.\nIf omitted: This format is omitted unless chosen elsewhere. With no format selection the native default is log.\nConditions: Multiple requested formats can share one output. Their native write order is fixed.\nExample: Enable --format=log.",
          "taffish:cli": {
            "origin": "local",
            "long": "--format",
            "short": "-f"
          }
        },
        {
          "id": "fmt_res",
          "label": "Residue-type totals",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "--format=res"
          },
          "doc": "Purpose: Sum accessible area in Å² for each residue type across the structure.\nValue: A switch taking no extra argument.\nIf omitted: This format is omitted unless chosen elsewhere. With no format selection the native default is log.\nConditions: Multiple requested formats can share one output. Their native write order is fixed.\nExample: Enable --format=res.",
          "taffish:cli": {
            "origin": "local",
            "long": "--format",
            "short": "-f"
          }
        },
        {
          "id": "fmt_seq",
          "label": "Residue-by-residue areas",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--format=seq"
          },
          "doc": "Purpose: List each chain, residue number, residue name and absolute area in sequence order.\nValue: A switch taking no extra argument.\nIf omitted: This format is omitted unless chosen elsewhere. With no format selection the native default is log.\nConditions: Multiple requested formats can share one output. Their native write order is fixed.\nExample: Enable --format=seq.",
          "taffish:cli": {
            "origin": "local",
            "long": "--format",
            "short": "-f"
          }
        },
        {
          "id": "fmt_pdb",
          "label": "Annotated PDB",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--format=pdb"
          },
          "doc": "Purpose: Write PDB coordinates with radius in occupancy and atomic area in the temperature-factor column.\nValue: A switch taking no extra argument.\nIf omitted: This format is omitted unless chosen elsewhere. With no format selection the native default is log.\nConditions: Use PDB input for a standalone PDB export. The output replaces occupancy and temperature-factor values.\nExample: Enable --format=pdb.",
          "taffish:cli": {
            "origin": "local",
            "long": "--format",
            "short": "-f"
          }
        },
        {
          "id": "fmt_rsa",
          "label": "Absolute and relative RSA",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "--format=rsa"
          },
          "doc": "Purpose: Write per-residue absolute areas in Å² and relative areas in percent, with chain and structure totals.\nValue: A switch taking no extra argument.\nIf omitted: This format is omitted unless chosen elsewhere. With no format selection the native default is log.\nConditions: With custom radii the relative columns may contain N/A. A standalone RSA cannot hold chain- or model-split results.\nExample: Enable --format=rsa.",
          "taffish:cli": {
            "origin": "local",
            "long": "--format",
            "short": "-f"
          }
        },
        {
          "id": "fmt_cif",
          "label": "Annotated mmCIF",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "--format=cif"
          },
          "doc": "Purpose: Add atomic areas and radii, per-residue areas, structure totals and parameters to the mmCIF data.\nValue: A switch taking no extra argument.\nIf omitted: This format is omitted unless chosen elsewhere. With no format selection the native default is log.\nConditions: Use mmCIF input. When combined with JSON in this release, the CIF exporter writes the mmCIF report.\nExample: Enable --format=cif.",
          "taffish:cli": {
            "origin": "local",
            "long": "--format",
            "short": "-f"
          }
        },
        {
          "id": "fmt_xml",
          "label": "Structured XML",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "--format=xml"
          },
          "doc": "Purpose: Write namespaced XML containing parameters, structure areas and the requested level of detail.\nValue: A switch taking no extra argument.\nIf omitted: This format is omitted unless chosen elsewhere. With no format selection the native default is log.\nConditions: Choose XML alone for an independently parseable XML document.\nExample: Enable --format=xml.",
          "taffish:cli": {
            "origin": "local",
            "long": "--format",
            "short": "-f"
          }
        },
        {
          "id": "fmt_json",
          "label": "Structured JSON",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 29,
            "prefix": "--format=json"
          },
          "doc": "Purpose: Write a results array with per-input parameters, structures, areas and the requested level of detail.\nValue: A switch taking no extra argument.\nIf omitted: This format is omitted unless chosen elsewhere. With no format selection the native default is log.\nConditions: Choose JSON alone for a standalone JSON document. Check finite values when combining coordinate models.\nExample: Enable --format=json.",
          "taffish:cli": {
            "origin": "local",
            "long": "--format",
            "short": "-f"
          }
        },
        {
          "id": "old_res",
          "label": "Residue-type totals (legacy spelling)",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--foreach-residue-type"
          },
          "doc": "Purpose: Request the same output mode as --format=res.\nValue: A switch taking no extra argument.\nIf omitted: No format is added by this older option.\nConditions: Other selected formats remain enabled. See the native compatibility query for the original spellings.\nExample: Enable --foreach-residue-type.",
          "taffish:cli": {
            "origin": "local",
            "long": "--foreach-residue-type",
            "short": "-r"
          }
        },
        {
          "id": "old_seq",
          "label": "Per-residue areas (legacy spelling)",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 31,
            "prefix": "--foreach-residue"
          },
          "doc": "Purpose: Request the same output mode as --format=seq.\nValue: A switch taking no extra argument.\nIf omitted: No format is added by this older option.\nConditions: Other selected formats remain enabled. See the native compatibility query for the original spellings.\nExample: Enable --foreach-residue.",
          "taffish:cli": {
            "origin": "local",
            "long": "--foreach-residue",
            "short": "-R"
          }
        },
        {
          "id": "old_pdb",
          "label": "Annotated PDB (legacy spelling)",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 32,
            "prefix": "--print-as-B-values"
          },
          "doc": "Purpose: Request the same output mode as --format=pdb.\nValue: A switch taking no extra argument.\nIf omitted: No format is added by this older option.\nConditions: Other selected formats remain enabled. See the native compatibility query for the original spellings.\nExample: Enable --print-as-B-values.",
          "taffish:cli": {
            "origin": "local",
            "long": "--print-as-B-values",
            "short": "-B"
          }
        },
        {
          "id": "old_rsa",
          "label": "RSA export (legacy spelling)",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "--rsa"
          },
          "doc": "Purpose: Request the same output mode as --format=rsa.\nValue: A switch taking no extra argument.\nIf omitted: No format is added by this older option.\nConditions: Other selected formats remain enabled. See the native compatibility query for the original spellings.\nExample: Enable --rsa.",
          "taffish:cli": {
            "origin": "local",
            "long": "--rsa"
          }
        },
        {
          "id": "old_nolog",
          "label": "Legacy no-log switch",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 34,
            "prefix": "--no-log"
          },
          "doc": "Purpose: Pass the compatibility switch. This release warns that it has no effect.\nValue: A switch taking no extra argument.\nIf omitted: The ordinary format selection applies.\nConditions: Select a specific non-log format to request another report.\nExample: Enable --no-log.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-log",
            "short": "-l"
          }
        },
        {
          "id": "output_name",
          "label": "Named surface report",
          "type": {
            "type": "array",
            "items": "string"
          },
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 35,
            "prefix": "--output",
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Write the chosen surface report directly to a named file.\nValue: Zero or one writable relative filename. Supply a one-element list to pass one native option.\nIf omitted: An empty list emits no native option. The report goes to standard output.\nConditions: Use a new plain filename, distinct from the other output and capture.stdout or capture.stderr. An existing file may be truncated.\nExample: [\"surface.json\"] gives the new file its name.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output",
            "short": "-o"
          },
          "default": []
        },
        {
          "id": "diagnostic_name",
          "label": "Named diagnostic file",
          "type": {
            "type": "array",
            "items": "string"
          },
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 36,
            "prefix": "--error-file",
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Write diagnostic messages and warnings to a separate file.\nValue: Zero or one writable relative filename. Supply a one-element list to pass one native option.\nIf omitted: An empty list emits no native option. Diagnostics go to standard error.\nConditions: Use a new plain filename, distinct from the other output and capture.stdout or capture.stderr. An existing file may be truncated.\nExample: [\"warnings.txt\"] gives the new file its name.",
          "taffish:cli": {
            "origin": "local",
            "long": "--error-file",
            "short": "-e"
          },
          "default": []
        },
        {
          "id": "structures",
          "label": "Coordinate files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 37,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Read one or more structures in the given order.\nValue: A nonempty ordered list of PDB files, or mmCIF files with the mmCIF switch. Duplicate paths are processed again.\nIf omitted: This form requires at least one file. The stream form reads a finite input without positional filenames.\nConditions: Each file yields a separate result. Use the explicit freesasa command after the launcher in a manual invocation.\nExample: One entry, two-chains.pdb, processes the two chains together by default."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The report goes to standard output by default and CWL retains it in capture.stdout. Supplying a report filename directs the native output to that file.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Read capture.stderr for warnings and errors. Supplying a separate diagnostic filename redirects native diagnostics there. Check both locations for early failures.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "report_file",
          "label": "Named surface report",
          "type": [
            "null",
            "File"
          ],
          "doc": "Read the file at the exact supplied name. Its syntax follows the selected native format. Argument failure can leave a zero-byte file.",
          "outputBinding": {
            "glob": "$(inputs.output_name)"
          }
        },
        {
          "id": "diagnostic_file",
          "label": "Named diagnostic file",
          "type": [
            "null",
            "File"
          ],
          "doc": "Read the warnings or errors redirected by FreeSASA. With no diagnostic messages this file can be empty. Some library messages and early failures may still appear on stderr.",
          "outputBinding": {
            "glob": "$(inputs.diagnostic_name)"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "This form uses named inputs or a query without data. Leave stdin unused."
        },
        "stdout": {
          "role": "data",
          "doc": "The report goes to standard output by default and CWL retains it in capture.stdout. Supplying a report filename directs the native output to that file."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read capture.stderr for warnings and errors. Supplying a separate diagnostic filename redirects native diagnostics there. Check both locations for early failures."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "The form accepts two separate encoded --select expressions. The native option can be repeated further on the CLI. The two group fields each accept multiple groups in one value. Arbitrary interleaving of repeated group or selection options is left to the native command."
        ],
        "missingOutputs": [],
        "basis": "Fixed release source and outputs from the indexed ARM64 and AMD64 images."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-03",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf"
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
            "key": "sources",
            "label": "Coordinate inputs",
            "inputs": [
              {
                "input": "structures"
              },
              {
                "input": "cif"
              }
            ]
          },
          {
            "key": "calculation",
            "label": "Algorithm and resolution",
            "inputs": [
              {
                "input": "lee"
              },
              {
                "input": "shrake"
              },
              {
                "input": "probe"
              },
              {
                "input": "resolution"
              },
              {
                "input": "threads"
              }
            ]
          },
          {
            "key": "atoms",
            "label": "Atoms and radii",
            "inputs": [
              {
                "input": "radii"
              },
              {
                "input": "config"
              },
              {
                "input": "occupancy"
              },
              {
                "input": "hetatm"
              },
              {
                "input": "hydrogen"
              },
              {
                "input": "unknown"
              }
            ]
          },
          {
            "key": "selection",
            "label": "Models, chains and atom selections",
            "inputs": [
              {
                "input": "split_models"
              },
              {
                "input": "join_models"
              },
              {
                "input": "split_chains"
              },
              {
                "input": "groups"
              },
              {
                "input": "long_groups"
              },
              {
                "input": "selection"
              },
              {
                "input": "selection_two"
              }
            ]
          },
          {
            "key": "reports",
            "label": "Reports and destinations",
            "inputs": [
              {
                "input": "fmt_log"
              },
              {
                "input": "fmt_res"
              },
              {
                "input": "fmt_seq"
              },
              {
                "input": "fmt_pdb"
              },
              {
                "input": "fmt_rsa"
              },
              {
                "input": "fmt_cif"
              },
              {
                "input": "fmt_xml"
              },
              {
                "input": "fmt_json"
              },
              {
                "input": "depth"
              },
              {
                "input": "output_name"
              },
              {
                "input": "diagnostic_name"
              },
              {
                "input": "quiet"
              }
            ]
          },
          {
            "key": "legacy",
            "label": "Compatibility switches",
            "inputs": [
              {
                "input": "old_res"
              },
              {
                "input": "old_seq"
              },
              {
                "input": "old_pdb"
              },
              {
                "input": "old_rsa"
              },
              {
                "input": "old_nolog"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "nonempty-structures",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "structures"
              },
              "min": 1
            },
            "doc": "Provide at least one coordinate file in this form.",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "one-algorithm",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "shrake"
                    }
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "shrake"
                    },
                    "value": true
                  }
                ]
              }
            },
            "doc": "Choose only one of these native modes.",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "lee"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "lee"
                  },
                  "value": true
                }
              ]
            }
          },
          {
            "key": "one-model-mode",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "split_models"
                    }
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "split_models"
                    },
                    "value": true
                  }
                ]
              }
            },
            "doc": "Choose only one of these native modes.",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "join_models"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "join_models"
                  },
                  "value": true
                }
              ]
            }
          },
          {
            "key": "positive-probe",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "probe"
              },
              "value": 0
            },
            "doc": "The native value must be positive.",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "probe"
              }
            }
          },
          {
            "key": "positive-resolution",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "resolution"
              },
              "value": 0
            },
            "doc": "The native value must be positive.",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "resolution"
              }
            }
          },
          {
            "key": "positive-threads",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "threads"
              },
              "value": 0
            },
            "doc": "The native value must be positive.",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "threads"
              }
            }
          },
          {
            "key": "radii-or-config",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "config"
                }
              }
            },
            "doc": "Choose a built-in classifier or a custom classifier.",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "radii"
              }
            }
          },
          {
            "key": "occupancy-or-config",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "config"
                }
              }
            },
            "doc": "Choose occupancy radii or a custom classifier.",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "occupancy"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "occupancy"
                  },
                  "value": true
                }
              ]
            }
          },
          {
            "key": "occupancy-or-radii",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "radii"
                }
              }
            },
            "doc": "Choose occupancy radii or a built-in classifier.",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "occupancy"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "occupancy"
                  },
                  "value": true
                }
              ]
            }
          },
          {
            "key": "groups-or-split",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "split_chains"
                    }
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "split_chains"
                    },
                    "value": true
                  }
                ]
              }
            },
            "doc": "Native short chain-group syntax conflicts with separate chains.",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "groups"
              }
            }
          },
          {
            "key": "cif-export-input",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "cif"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "cif"
                  },
                  "value": true
                }
              ]
            },
            "doc": "The CIF exporter needs mmCIF input.",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "fmt_cif"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "fmt_cif"
                  },
                  "value": true
                }
              ]
            }
          },
          {
            "key": "pdb-export-input",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "cif"
                    }
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "cif"
                    },
                    "value": true
                  }
                ]
              }
            },
            "doc": "A standalone PDB export needs PDB input.",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "fmt_pdb"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "fmt_pdb"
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
                            "input": "old_pdb"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "old_pdb"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "fmt_log"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "fmt_log"
                        },
                        "value": true
                      }
                    ]
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "fmt_res"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "fmt_res"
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
                              "input": "old_res"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "old_res"
                            },
                            "value": true
                          }
                        ]
                      }
                    ]
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "fmt_seq"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "fmt_seq"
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
                              "input": "old_seq"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "old_seq"
                            },
                            "value": true
                          }
                        ]
                      }
                    ]
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "fmt_rsa"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "fmt_rsa"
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
                              "input": "old_rsa"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "old_rsa"
                            },
                            "value": true
                          }
                        ]
                      }
                    ]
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
                          "input": "fmt_cif"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "fmt_cif"
                        },
                        "value": true
                      }
                    ]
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
                          "input": "fmt_xml"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "fmt_xml"
                        },
                        "value": true
                      }
                    ]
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
                          "input": "fmt_json"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "fmt_json"
                        },
                        "value": true
                      }
                    ]
                  }
                }
              ]
            }
          },
          {
            "key": "rsa-splits",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "any",
                "args": [
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "split_chains"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "split_chains"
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
                          "input": "split_models"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "split_models"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "A standalone RSA file cannot contain these split results.",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "fmt_rsa"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "fmt_rsa"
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
                            "input": "old_rsa"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "old_rsa"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "fmt_log"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "fmt_log"
                        },
                        "value": true
                      }
                    ]
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "fmt_res"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "fmt_res"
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
                              "input": "old_res"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "old_res"
                            },
                            "value": true
                          }
                        ]
                      }
                    ]
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "fmt_seq"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "fmt_seq"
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
                              "input": "old_seq"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "old_seq"
                            },
                            "value": true
                          }
                        ]
                      }
                    ]
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "fmt_pdb"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "fmt_pdb"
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
                              "input": "old_pdb"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "old_pdb"
                            },
                            "value": true
                          }
                        ]
                      }
                    ]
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
                          "input": "fmt_cif"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "fmt_cif"
                        },
                        "value": true
                      }
                    ]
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
                          "input": "fmt_xml"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "fmt_xml"
                        },
                        "value": true
                      }
                    ]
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
                          "input": "fmt_json"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "fmt_json"
                        },
                        "value": true
                      }
                    ]
                  }
                }
              ]
            }
          },
          {
            "key": "pdb-splits",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "split_chains"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "split_chains"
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
                          "input": "split_models"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "split_models"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "A standalone PDB export cannot split both chains and models in one call.",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "fmt_pdb"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "fmt_pdb"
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
                            "input": "old_pdb"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "old_pdb"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "fmt_log"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "fmt_log"
                        },
                        "value": true
                      }
                    ]
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "fmt_res"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "fmt_res"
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
                              "input": "old_res"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "old_res"
                            },
                            "value": true
                          }
                        ]
                      }
                    ]
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "fmt_seq"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "fmt_seq"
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
                              "input": "old_seq"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "old_seq"
                            },
                            "value": true
                          }
                        ]
                      }
                    ]
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "fmt_rsa"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "fmt_rsa"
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
                              "input": "old_rsa"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "old_rsa"
                            },
                            "value": true
                          }
                        ]
                      }
                    ]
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
                          "input": "fmt_cif"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "fmt_cif"
                        },
                        "value": true
                      }
                    ]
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
                          "input": "fmt_xml"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "fmt_xml"
                        },
                        "value": true
                      }
                    ]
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
                          "input": "fmt_json"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "fmt_json"
                        },
                        "value": true
                      }
                    ]
                  }
                }
              ]
            }
          },
          {
            "key": "usable-output_name",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "count",
                  "ref": {
                    "input": "output_name"
                  },
                  "max": 1
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "contains",
                    "ref": {
                      "input": "output_name"
                    },
                    "value": ""
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "contains",
                    "ref": {
                      "input": "output_name"
                    },
                    "value": "capture.stdout"
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "contains",
                    "ref": {
                      "input": "output_name"
                    },
                    "value": "capture.stderr"
                  }
                }
              ]
            },
            "doc": "Supply zero names or one nonempty name distinct from the two CWL stream captures.",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "usable-diagnostic_name",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "count",
                  "ref": {
                    "input": "diagnostic_name"
                  },
                  "max": 1
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "contains",
                    "ref": {
                      "input": "diagnostic_name"
                    },
                    "value": ""
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "contains",
                    "ref": {
                      "input": "diagnostic_name"
                    },
                    "value": "capture.stdout"
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "contains",
                    "ref": {
                      "input": "diagnostic_name"
                    },
                    "value": "capture.stderr"
                  }
                }
              ]
            },
            "doc": "Supply zero names or one nonempty name distinct from the two CWL stream captures.",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "total",
            "label": "Calculate total exposed area",
            "doc": "Use the default calculation for a coordinate structure. Read total, polar and apolar areas in the default log. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "structures"
              },
              {
                "input": "lee"
              },
              {
                "input": "shrake"
              },
              {
                "input": "probe"
              },
              {
                "input": "resolution"
              },
              {
                "input": "threads"
              },
              {
                "input": "radii"
              },
              {
                "input": "config"
              },
              {
                "input": "occupancy"
              },
              {
                "input": "hetatm"
              },
              {
                "input": "hydrogen"
              },
              {
                "input": "unknown"
              },
              {
                "input": "cif"
              },
              {
                "input": "split_models"
              },
              {
                "input": "join_models"
              },
              {
                "input": "split_chains"
              },
              {
                "input": "groups"
              },
              {
                "input": "long_groups"
              },
              {
                "input": "selection"
              },
              {
                "input": "selection_two"
              },
              {
                "input": "depth"
              },
              {
                "input": "quiet"
              },
              {
                "input": "fmt_log"
              },
              {
                "input": "fmt_res"
              },
              {
                "input": "fmt_seq"
              },
              {
                "input": "fmt_pdb"
              },
              {
                "input": "fmt_rsa"
              },
              {
                "input": "fmt_cif"
              },
              {
                "input": "fmt_xml"
              },
              {
                "input": "fmt_json"
              },
              {
                "input": "old_res"
              },
              {
                "input": "old_seq"
              },
              {
                "input": "old_pdb"
              },
              {
                "input": "old_rsa"
              },
              {
                "input": "old_nolog"
              },
              {
                "input": "output_name"
              },
              {
                "input": "diagnostic_name"
              }
            ],
            "common": [
              {
                "input": "structures"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the default calculation for a coordinate structure. Read total, polar and apolar areas in the default log. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structures"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "two-chains.pdb"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "slices",
                "doc": "Calculate with a 1.2 Å probe, 32 slices and one thread.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structures"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "two-chains.pdb"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "lee"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "probe"
                    },
                    "value": 1.2
                  },
                  {
                    "ref": {
                      "input": "resolution"
                    },
                    "value": 32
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
                "key": "points",
                "doc": "Use Shrake & Rupley with 180 points per atom and read the JSON parameters.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structures"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "two-chains.pdb"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "shrake"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "resolution"
                    },
                    "value": 180
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "fmt_json"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "include",
                "doc": "Include hydrogen and HETATM coordinates. Compare the atom rows with a default run.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structures"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "additional-atoms.pdb"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "hetatm"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "hydrogen"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "fmt_json"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "depth"
                    },
                    "value": "atom"
                  }
                ]
              },
              {
                "key": "skip",
                "doc": "Skip the unrecognized test atom, then inspect the diagnostic and the retained atom rows.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structures"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "unknown-atom.pdb"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "unknown"
                    },
                    "value": "skip"
                  },
                  {
                    "ref": {
                      "input": "fmt_json"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "depth"
                    },
                    "value": "atom"
                  }
                ]
              },
              {
                "key": "quiet-guess",
                "doc": "Guess the unknown atom radius and suppress the ordinary warning.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structures"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "unknown-atom.pdb"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "unknown"
                    },
                    "value": "guess"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "fmt_json"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "two-files",
                "doc": "Return separate results for the two coordinate files in the given order.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structures"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "one.pdb"
                      },
                      {
                        "class": "File",
                        "location": "two-chains.pdb"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "fmt_json"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "depth"
                    },
                    "value": "structure"
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "report_file",
              "diagnostic_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "save",
            "label": "Save the surface report to a named file",
            "doc": "Use a writable report filename when the next task needs the surface result as a separate file. A native failure can leave an empty file. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "structures"
              },
              {
                "input": "output_name"
              },
              {
                "input": "fmt_json"
              },
              {
                "input": "lee"
              },
              {
                "input": "shrake"
              },
              {
                "input": "probe"
              },
              {
                "input": "resolution"
              },
              {
                "input": "threads"
              },
              {
                "input": "radii"
              },
              {
                "input": "config"
              },
              {
                "input": "occupancy"
              },
              {
                "input": "hetatm"
              },
              {
                "input": "hydrogen"
              },
              {
                "input": "unknown"
              },
              {
                "input": "cif"
              },
              {
                "input": "split_models"
              },
              {
                "input": "join_models"
              },
              {
                "input": "split_chains"
              },
              {
                "input": "groups"
              },
              {
                "input": "long_groups"
              },
              {
                "input": "selection"
              },
              {
                "input": "selection_two"
              },
              {
                "input": "depth"
              },
              {
                "input": "quiet"
              },
              {
                "input": "fmt_log"
              },
              {
                "input": "fmt_res"
              },
              {
                "input": "fmt_seq"
              },
              {
                "input": "fmt_pdb"
              },
              {
                "input": "fmt_rsa"
              },
              {
                "input": "fmt_cif"
              },
              {
                "input": "fmt_xml"
              },
              {
                "input": "old_res"
              },
              {
                "input": "old_seq"
              },
              {
                "input": "old_pdb"
              },
              {
                "input": "old_rsa"
              },
              {
                "input": "old_nolog"
              },
              {
                "input": "diagnostic_name"
              }
            ],
            "common": [
              {
                "input": "structures"
              },
              {
                "input": "output_name"
              },
              {
                "input": "fmt_json"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a writable report filename when the next task needs the surface result as a separate file. A native failure can leave an empty file. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structures"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "two-chains.pdb"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "output_name"
                    },
                    "value": [
                      "surface.json"
                    ]
                  },
                  {
                    "ref": {
                      "input": "fmt_json"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "both",
                "doc": "Keep a JSON report and the warning from an inferred atom radius in two different named files.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structures"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "unknown-atom.pdb"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "output_name"
                    },
                    "value": [
                      "surface.json"
                    ]
                  },
                  {
                    "ref": {
                      "input": "diagnostic_name"
                    },
                    "value": [
                      "warnings.txt"
                    ]
                  },
                  {
                    "ref": {
                      "input": "fmt_json"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "unknown"
                    },
                    "value": "guess"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-save",
                "severity": "error",
                "assert": {
                  "op": "count",
                  "ref": {
                    "input": "output_name"
                  },
                  "min": 1
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "report_file",
              "diagnostic_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "warnings",
            "label": "Save native warnings separately",
            "doc": "Capture diagnostics under a chosen name while keeping the primary report on stdout. The unknown-atom fixture produces a radius warning. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "structures"
              },
              {
                "input": "diagnostic_name"
              },
              {
                "input": "unknown"
              },
              {
                "input": "fmt_json"
              },
              {
                "input": "lee"
              },
              {
                "input": "shrake"
              },
              {
                "input": "probe"
              },
              {
                "input": "resolution"
              },
              {
                "input": "threads"
              },
              {
                "input": "radii"
              },
              {
                "input": "config"
              },
              {
                "input": "occupancy"
              },
              {
                "input": "hetatm"
              },
              {
                "input": "hydrogen"
              },
              {
                "input": "cif"
              },
              {
                "input": "split_models"
              },
              {
                "input": "join_models"
              },
              {
                "input": "split_chains"
              },
              {
                "input": "groups"
              },
              {
                "input": "long_groups"
              },
              {
                "input": "selection"
              },
              {
                "input": "selection_two"
              },
              {
                "input": "depth"
              },
              {
                "input": "quiet"
              },
              {
                "input": "fmt_log"
              },
              {
                "input": "fmt_res"
              },
              {
                "input": "fmt_seq"
              },
              {
                "input": "fmt_pdb"
              },
              {
                "input": "fmt_rsa"
              },
              {
                "input": "fmt_cif"
              },
              {
                "input": "fmt_xml"
              },
              {
                "input": "old_res"
              },
              {
                "input": "old_seq"
              },
              {
                "input": "old_pdb"
              },
              {
                "input": "old_rsa"
              },
              {
                "input": "old_nolog"
              },
              {
                "input": "output_name"
              }
            ],
            "common": [
              {
                "input": "structures"
              },
              {
                "input": "diagnostic_name"
              },
              {
                "input": "unknown"
              },
              {
                "input": "fmt_json"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Capture diagnostics under a chosen name while keeping the primary report on stdout. The unknown-atom fixture produces a radius warning. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structures"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "unknown-atom.pdb"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "diagnostic_name"
                    },
                    "value": [
                      "warnings.txt"
                    ]
                  },
                  {
                    "ref": {
                      "input": "unknown"
                    },
                    "value": "guess"
                  },
                  {
                    "ref": {
                      "input": "fmt_json"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-warnings",
                "severity": "error",
                "assert": {
                  "op": "count",
                  "ref": {
                    "input": "diagnostic_name"
                  },
                  "min": 1
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "report_file",
              "diagnostic_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "mmcif",
            "label": "Read mmCIF coordinates",
            "doc": "Enable the mmCIF reader for all the supplied coordinate content. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "structures"
              },
              {
                "input": "cif"
              },
              {
                "input": "fmt_json"
              },
              {
                "input": "lee"
              },
              {
                "input": "shrake"
              },
              {
                "input": "probe"
              },
              {
                "input": "resolution"
              },
              {
                "input": "threads"
              },
              {
                "input": "radii"
              },
              {
                "input": "config"
              },
              {
                "input": "occupancy"
              },
              {
                "input": "hetatm"
              },
              {
                "input": "hydrogen"
              },
              {
                "input": "unknown"
              },
              {
                "input": "split_models"
              },
              {
                "input": "join_models"
              },
              {
                "input": "split_chains"
              },
              {
                "input": "groups"
              },
              {
                "input": "long_groups"
              },
              {
                "input": "selection"
              },
              {
                "input": "selection_two"
              },
              {
                "input": "depth"
              },
              {
                "input": "quiet"
              },
              {
                "input": "fmt_log"
              },
              {
                "input": "fmt_res"
              },
              {
                "input": "fmt_seq"
              },
              {
                "input": "fmt_pdb"
              },
              {
                "input": "fmt_rsa"
              },
              {
                "input": "fmt_cif"
              },
              {
                "input": "fmt_xml"
              },
              {
                "input": "old_res"
              },
              {
                "input": "old_seq"
              },
              {
                "input": "old_pdb"
              },
              {
                "input": "old_rsa"
              },
              {
                "input": "old_nolog"
              },
              {
                "input": "output_name"
              },
              {
                "input": "diagnostic_name"
              }
            ],
            "common": [
              {
                "input": "structures"
              },
              {
                "input": "cif"
              },
              {
                "input": "fmt_json"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Enable the mmCIF reader for all the supplied coordinate content. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structures"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "one.cif"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "cif"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "fmt_json"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-mmcif",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "cif"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "cif"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "report_file",
              "diagnostic_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "detail",
            "label": "Read a structured surface report",
            "doc": "Select JSON or XML. Choose depth for whole structures, chains, residues or individual atoms. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "structures"
              },
              {
                "input": "fmt_json"
              },
              {
                "input": "depth"
              },
              {
                "input": "lee"
              },
              {
                "input": "shrake"
              },
              {
                "input": "probe"
              },
              {
                "input": "resolution"
              },
              {
                "input": "threads"
              },
              {
                "input": "radii"
              },
              {
                "input": "config"
              },
              {
                "input": "occupancy"
              },
              {
                "input": "hetatm"
              },
              {
                "input": "hydrogen"
              },
              {
                "input": "unknown"
              },
              {
                "input": "cif"
              },
              {
                "input": "split_models"
              },
              {
                "input": "join_models"
              },
              {
                "input": "split_chains"
              },
              {
                "input": "groups"
              },
              {
                "input": "long_groups"
              },
              {
                "input": "selection"
              },
              {
                "input": "selection_two"
              },
              {
                "input": "quiet"
              },
              {
                "input": "fmt_log"
              },
              {
                "input": "fmt_res"
              },
              {
                "input": "fmt_seq"
              },
              {
                "input": "fmt_pdb"
              },
              {
                "input": "fmt_rsa"
              },
              {
                "input": "fmt_cif"
              },
              {
                "input": "fmt_xml"
              },
              {
                "input": "old_res"
              },
              {
                "input": "old_seq"
              },
              {
                "input": "old_pdb"
              },
              {
                "input": "old_rsa"
              },
              {
                "input": "old_nolog"
              },
              {
                "input": "output_name"
              },
              {
                "input": "diagnostic_name"
              }
            ],
            "common": [
              {
                "input": "structures"
              },
              {
                "input": "fmt_json"
              },
              {
                "input": "depth"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select JSON or XML. Choose depth for whole structures, chains, residues or individual atoms. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structures"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "two-chains.pdb"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "fmt_json"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "depth"
                    },
                    "value": "atom"
                  }
                ]
              },
              {
                "key": "xml",
                "doc": "Read per-residue areas from the namespaced XML document.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structures"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "two-chains.pdb"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "fmt_xml"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "depth"
                    },
                    "value": "residue"
                  }
                ]
              },
              {
                "key": "log-and-json",
                "doc": "Request a log and JSON in one output. The log precedes the JSON section.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structures"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "two-chains.pdb"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "fmt_log"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "fmt_json"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-detail",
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
                            "input": "fmt_json"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "fmt_json"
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
                            "input": "fmt_xml"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "fmt_xml"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "report_file",
              "diagnostic_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "residues",
            "label": "Summarize residues in text",
            "doc": "Choose a row per residue or aggregate all residues of each amino-acid type. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "structures"
              },
              {
                "input": "fmt_seq"
              },
              {
                "input": "lee"
              },
              {
                "input": "shrake"
              },
              {
                "input": "probe"
              },
              {
                "input": "resolution"
              },
              {
                "input": "threads"
              },
              {
                "input": "radii"
              },
              {
                "input": "config"
              },
              {
                "input": "occupancy"
              },
              {
                "input": "hetatm"
              },
              {
                "input": "hydrogen"
              },
              {
                "input": "unknown"
              },
              {
                "input": "cif"
              },
              {
                "input": "split_models"
              },
              {
                "input": "join_models"
              },
              {
                "input": "split_chains"
              },
              {
                "input": "groups"
              },
              {
                "input": "long_groups"
              },
              {
                "input": "selection"
              },
              {
                "input": "selection_two"
              },
              {
                "input": "depth"
              },
              {
                "input": "quiet"
              },
              {
                "input": "fmt_log"
              },
              {
                "input": "fmt_res"
              },
              {
                "input": "fmt_pdb"
              },
              {
                "input": "fmt_rsa"
              },
              {
                "input": "fmt_cif"
              },
              {
                "input": "fmt_xml"
              },
              {
                "input": "fmt_json"
              },
              {
                "input": "old_res"
              },
              {
                "input": "old_seq"
              },
              {
                "input": "old_pdb"
              },
              {
                "input": "old_rsa"
              },
              {
                "input": "old_nolog"
              },
              {
                "input": "output_name"
              },
              {
                "input": "diagnostic_name"
              }
            ],
            "common": [
              {
                "input": "structures"
              },
              {
                "input": "fmt_seq"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose a row per residue or aggregate all residues of each amino-acid type. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structures"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "two-chains.pdb"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "fmt_seq"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "residue-types",
                "doc": "Sum exposed area by residue type.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structures"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "two-chains.pdb"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "fmt_res"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-residues",
                "severity": "error",
                "assert": {
                  "op": "any",
                  "args": [
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "fmt_seq"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "fmt_seq"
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
                                "input": "old_seq"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "old_seq"
                              },
                              "value": true
                            }
                          ]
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
                                "input": "fmt_res"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "fmt_res"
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
                                "input": "old_res"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "old_res"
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
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "report_file",
              "diagnostic_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "classify",
            "label": "Choose the source of atom radii",
            "doc": "Select a built-in classifier, supply a custom file, or use radii stored in PDB occupancies. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "structures"
              },
              {
                "input": "radii"
              },
              {
                "input": "fmt_json"
              },
              {
                "input": "lee"
              },
              {
                "input": "shrake"
              },
              {
                "input": "probe"
              },
              {
                "input": "resolution"
              },
              {
                "input": "threads"
              },
              {
                "input": "config"
              },
              {
                "input": "occupancy"
              },
              {
                "input": "hetatm"
              },
              {
                "input": "hydrogen"
              },
              {
                "input": "unknown"
              },
              {
                "input": "cif"
              },
              {
                "input": "split_models"
              },
              {
                "input": "join_models"
              },
              {
                "input": "split_chains"
              },
              {
                "input": "groups"
              },
              {
                "input": "long_groups"
              },
              {
                "input": "selection"
              },
              {
                "input": "selection_two"
              },
              {
                "input": "depth"
              },
              {
                "input": "quiet"
              },
              {
                "input": "fmt_log"
              },
              {
                "input": "fmt_res"
              },
              {
                "input": "fmt_seq"
              },
              {
                "input": "fmt_pdb"
              },
              {
                "input": "fmt_rsa"
              },
              {
                "input": "fmt_cif"
              },
              {
                "input": "fmt_xml"
              },
              {
                "input": "old_res"
              },
              {
                "input": "old_seq"
              },
              {
                "input": "old_pdb"
              },
              {
                "input": "old_rsa"
              },
              {
                "input": "old_nolog"
              },
              {
                "input": "output_name"
              },
              {
                "input": "diagnostic_name"
              }
            ],
            "common": [
              {
                "input": "structures"
              },
              {
                "input": "radii"
              },
              {
                "input": "fmt_json"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select a built-in classifier, supply a custom file, or use radii stored in PDB occupancies. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structures"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "two-chains.pdb"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "radii"
                    },
                    "value": "naccess"
                  },
                  {
                    "ref": {
                      "input": "fmt_json"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "custom",
                "doc": "Request an RSA table with custom radii. Relative columns contain N/A.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structures"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "two-chains.pdb"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "config"
                    },
                    "value": {
                      "class": "File",
                      "location": "classifier.config"
                    }
                  },
                  {
                    "ref": {
                      "input": "fmt_rsa"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "occupancy",
                "doc": "Use the 1.70 Å values stored in the artificial PDB occupancy column. Read the atomic radii from JSON.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structures"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "two-chains.pdb"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "occupancy"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "fmt_json"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "depth"
                    },
                    "value": "atom"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-classify",
                "severity": "error",
                "assert": {
                  "op": "any",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "radii"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "config"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "occupancy"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "occupancy"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "report_file",
              "diagnostic_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "select",
            "label": "Measure selected atoms in their structure",
            "doc": "Read selection names and areas from the JSON structure. Neighbouring atoms remain present in the calculation. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "structures"
              },
              {
                "input": "selection"
              },
              {
                "input": "fmt_json"
              },
              {
                "input": "lee"
              },
              {
                "input": "shrake"
              },
              {
                "input": "probe"
              },
              {
                "input": "resolution"
              },
              {
                "input": "threads"
              },
              {
                "input": "radii"
              },
              {
                "input": "config"
              },
              {
                "input": "occupancy"
              },
              {
                "input": "hetatm"
              },
              {
                "input": "hydrogen"
              },
              {
                "input": "unknown"
              },
              {
                "input": "cif"
              },
              {
                "input": "split_models"
              },
              {
                "input": "join_models"
              },
              {
                "input": "split_chains"
              },
              {
                "input": "groups"
              },
              {
                "input": "long_groups"
              },
              {
                "input": "selection_two"
              },
              {
                "input": "depth"
              },
              {
                "input": "quiet"
              },
              {
                "input": "fmt_log"
              },
              {
                "input": "fmt_res"
              },
              {
                "input": "fmt_seq"
              },
              {
                "input": "fmt_pdb"
              },
              {
                "input": "fmt_rsa"
              },
              {
                "input": "fmt_cif"
              },
              {
                "input": "fmt_xml"
              },
              {
                "input": "old_res"
              },
              {
                "input": "old_seq"
              },
              {
                "input": "old_pdb"
              },
              {
                "input": "old_rsa"
              },
              {
                "input": "old_nolog"
              },
              {
                "input": "output_name"
              },
              {
                "input": "diagnostic_name"
              }
            ],
            "common": [
              {
                "input": "structures"
              },
              {
                "input": "selection"
              },
              {
                "input": "fmt_json"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read selection names and areas from the JSON structure. Neighbouring atoms remain present in the calculation. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structures"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "two-chains.pdb"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "selection"
                    },
                    "value": "alpha, chain A"
                  },
                  {
                    "ref": {
                      "input": "fmt_json"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "two",
                "doc": "Keep two expressions as independent repeated options and read both named selection areas.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structures"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "two-chains.pdb"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "selection"
                    },
                    "value": "alpha, chain A"
                  },
                  {
                    "ref": {
                      "input": "selection_two"
                    },
                    "value": "beta, chain B"
                  },
                  {
                    "ref": {
                      "input": "fmt_json"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-select",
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
                            "input": "selection"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "selection"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "fmt_json"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "fmt_json"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "report_file",
              "diagnostic_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "groups",
            "label": "Calculate separate chain groups",
            "doc": "The output includes the initial structure followed by each requested group. Joining chain names in one group retains their mutual shielding. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "structures"
              },
              {
                "input": "groups"
              },
              {
                "input": "fmt_json"
              },
              {
                "input": "lee"
              },
              {
                "input": "shrake"
              },
              {
                "input": "probe"
              },
              {
                "input": "resolution"
              },
              {
                "input": "threads"
              },
              {
                "input": "radii"
              },
              {
                "input": "config"
              },
              {
                "input": "occupancy"
              },
              {
                "input": "hetatm"
              },
              {
                "input": "hydrogen"
              },
              {
                "input": "unknown"
              },
              {
                "input": "cif"
              },
              {
                "input": "split_models"
              },
              {
                "input": "join_models"
              },
              {
                "input": "split_chains"
              },
              {
                "input": "long_groups"
              },
              {
                "input": "selection"
              },
              {
                "input": "selection_two"
              },
              {
                "input": "depth"
              },
              {
                "input": "quiet"
              },
              {
                "input": "fmt_log"
              },
              {
                "input": "fmt_res"
              },
              {
                "input": "fmt_seq"
              },
              {
                "input": "fmt_pdb"
              },
              {
                "input": "fmt_rsa"
              },
              {
                "input": "fmt_cif"
              },
              {
                "input": "fmt_xml"
              },
              {
                "input": "old_res"
              },
              {
                "input": "old_seq"
              },
              {
                "input": "old_pdb"
              },
              {
                "input": "old_rsa"
              },
              {
                "input": "old_nolog"
              },
              {
                "input": "output_name"
              },
              {
                "input": "diagnostic_name"
              }
            ],
            "common": [
              {
                "input": "structures"
              },
              {
                "input": "groups"
              },
              {
                "input": "fmt_json"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The output includes the initial structure followed by each requested group. Joining chain names in one group retains their mutual shielding. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structures"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "two-chains.pdb"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "groups"
                    },
                    "value": "A+B"
                  },
                  {
                    "ref": {
                      "input": "fmt_json"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "long",
                "doc": "Request a single group comprising chains A and B using slash-separated labels.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structures"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "two-chains.pdb"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "long_groups"
                    },
                    "value": "A/B"
                  },
                  {
                    "ref": {
                      "input": "fmt_json"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-groups",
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
                            "input": "groups"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "groups"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "long_groups"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "long_groups"
                          },
                          "value": ""
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "report_file",
              "diagnostic_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "chains",
            "label": "Calculate isolated chains",
            "doc": "Calculate each chain on its own and read one structure result per chain. Choose a named PDB file or a finite mmCIF stream. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "structures"
              },
              {
                "input": "split_chains"
              },
              {
                "input": "fmt_json"
              },
              {
                "input": "lee"
              },
              {
                "input": "shrake"
              },
              {
                "input": "probe"
              },
              {
                "input": "resolution"
              },
              {
                "input": "threads"
              },
              {
                "input": "radii"
              },
              {
                "input": "config"
              },
              {
                "input": "occupancy"
              },
              {
                "input": "hetatm"
              },
              {
                "input": "hydrogen"
              },
              {
                "input": "unknown"
              },
              {
                "input": "cif"
              },
              {
                "input": "split_models"
              },
              {
                "input": "join_models"
              },
              {
                "input": "groups"
              },
              {
                "input": "long_groups"
              },
              {
                "input": "selection"
              },
              {
                "input": "selection_two"
              },
              {
                "input": "depth"
              },
              {
                "input": "quiet"
              },
              {
                "input": "fmt_log"
              },
              {
                "input": "fmt_res"
              },
              {
                "input": "fmt_seq"
              },
              {
                "input": "fmt_pdb"
              },
              {
                "input": "fmt_rsa"
              },
              {
                "input": "fmt_cif"
              },
              {
                "input": "fmt_xml"
              },
              {
                "input": "old_res"
              },
              {
                "input": "old_seq"
              },
              {
                "input": "old_pdb"
              },
              {
                "input": "old_rsa"
              },
              {
                "input": "old_nolog"
              },
              {
                "input": "output_name"
              },
              {
                "input": "diagnostic_name"
              }
            ],
            "common": [
              {
                "input": "structures"
              },
              {
                "input": "split_chains"
              },
              {
                "input": "fmt_json"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Calculate each chain on its own and read one structure result per chain. Choose a named PDB file or a finite mmCIF stream. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structures"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "two-chains.pdb"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "split_chains"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "fmt_json"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-chains",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "split_chains"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "split_chains"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "report_file",
              "diagnostic_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "models",
            "label": "Calculate each coordinate model",
            "doc": "Obtain one independent result per model. Named PDB input allows the reader to seek. The mmCIF reader also accepts a pipe. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "structures"
              },
              {
                "input": "split_models"
              },
              {
                "input": "fmt_json"
              },
              {
                "input": "lee"
              },
              {
                "input": "shrake"
              },
              {
                "input": "probe"
              },
              {
                "input": "resolution"
              },
              {
                "input": "threads"
              },
              {
                "input": "radii"
              },
              {
                "input": "config"
              },
              {
                "input": "occupancy"
              },
              {
                "input": "hetatm"
              },
              {
                "input": "hydrogen"
              },
              {
                "input": "unknown"
              },
              {
                "input": "cif"
              },
              {
                "input": "join_models"
              },
              {
                "input": "split_chains"
              },
              {
                "input": "groups"
              },
              {
                "input": "long_groups"
              },
              {
                "input": "selection"
              },
              {
                "input": "selection_two"
              },
              {
                "input": "depth"
              },
              {
                "input": "quiet"
              },
              {
                "input": "fmt_log"
              },
              {
                "input": "fmt_res"
              },
              {
                "input": "fmt_seq"
              },
              {
                "input": "fmt_pdb"
              },
              {
                "input": "fmt_rsa"
              },
              {
                "input": "fmt_cif"
              },
              {
                "input": "fmt_xml"
              },
              {
                "input": "old_res"
              },
              {
                "input": "old_seq"
              },
              {
                "input": "old_pdb"
              },
              {
                "input": "old_rsa"
              },
              {
                "input": "old_nolog"
              },
              {
                "input": "output_name"
              },
              {
                "input": "diagnostic_name"
              }
            ],
            "common": [
              {
                "input": "structures"
              },
              {
                "input": "split_models"
              },
              {
                "input": "fmt_json"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Obtain one independent result per model. Named PDB input allows the reader to seek. The mmCIF reader also accepts a pipe. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structures"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "two-models.pdb"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "split_models"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "fmt_json"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-models",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "split_models"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "split_models"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "report_file",
              "diagnostic_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "join",
            "label": "Calculate a combined model assembly",
            "doc": "Join model coordinates for one calculation. The example has two spatially separated models. Inspect atom areas and total for finite values when input models overlap. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "structures"
              },
              {
                "input": "join_models"
              },
              {
                "input": "fmt_json"
              },
              {
                "input": "depth"
              },
              {
                "input": "lee"
              },
              {
                "input": "shrake"
              },
              {
                "input": "probe"
              },
              {
                "input": "resolution"
              },
              {
                "input": "threads"
              },
              {
                "input": "radii"
              },
              {
                "input": "config"
              },
              {
                "input": "occupancy"
              },
              {
                "input": "hetatm"
              },
              {
                "input": "hydrogen"
              },
              {
                "input": "unknown"
              },
              {
                "input": "cif"
              },
              {
                "input": "split_models"
              },
              {
                "input": "split_chains"
              },
              {
                "input": "groups"
              },
              {
                "input": "long_groups"
              },
              {
                "input": "selection"
              },
              {
                "input": "selection_two"
              },
              {
                "input": "quiet"
              },
              {
                "input": "fmt_log"
              },
              {
                "input": "fmt_res"
              },
              {
                "input": "fmt_seq"
              },
              {
                "input": "fmt_pdb"
              },
              {
                "input": "fmt_rsa"
              },
              {
                "input": "fmt_cif"
              },
              {
                "input": "fmt_xml"
              },
              {
                "input": "old_res"
              },
              {
                "input": "old_seq"
              },
              {
                "input": "old_pdb"
              },
              {
                "input": "old_rsa"
              },
              {
                "input": "old_nolog"
              },
              {
                "input": "output_name"
              },
              {
                "input": "diagnostic_name"
              }
            ],
            "common": [
              {
                "input": "structures"
              },
              {
                "input": "join_models"
              },
              {
                "input": "fmt_json"
              },
              {
                "input": "depth"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Join model coordinates for one calculation. The example has two spatially separated models. Inspect atom areas and total for finite values when input models overlap. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structures"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "shifted-models.pdb"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "join_models"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "fmt_json"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "depth"
                    },
                    "value": "atom"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-join",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "join_models"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "join_models"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "report_file",
              "diagnostic_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "coordinates",
            "label": "Export coordinates annotated with surface areas",
            "doc": "Write the selected coordinate format. PDB uses the temperature-factor column for area. mmCIF adds FreeSASA fields. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "structures"
              },
              {
                "input": "fmt_pdb"
              },
              {
                "input": "lee"
              },
              {
                "input": "shrake"
              },
              {
                "input": "probe"
              },
              {
                "input": "resolution"
              },
              {
                "input": "threads"
              },
              {
                "input": "radii"
              },
              {
                "input": "config"
              },
              {
                "input": "occupancy"
              },
              {
                "input": "hetatm"
              },
              {
                "input": "hydrogen"
              },
              {
                "input": "unknown"
              },
              {
                "input": "cif"
              },
              {
                "input": "split_models"
              },
              {
                "input": "join_models"
              },
              {
                "input": "split_chains"
              },
              {
                "input": "groups"
              },
              {
                "input": "long_groups"
              },
              {
                "input": "selection"
              },
              {
                "input": "selection_two"
              },
              {
                "input": "depth"
              },
              {
                "input": "quiet"
              },
              {
                "input": "fmt_log"
              },
              {
                "input": "fmt_res"
              },
              {
                "input": "fmt_seq"
              },
              {
                "input": "fmt_rsa"
              },
              {
                "input": "fmt_cif"
              },
              {
                "input": "fmt_xml"
              },
              {
                "input": "fmt_json"
              },
              {
                "input": "old_res"
              },
              {
                "input": "old_seq"
              },
              {
                "input": "old_pdb"
              },
              {
                "input": "old_rsa"
              },
              {
                "input": "old_nolog"
              },
              {
                "input": "output_name"
              },
              {
                "input": "diagnostic_name"
              }
            ],
            "common": [
              {
                "input": "structures"
              },
              {
                "input": "fmt_pdb"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Write the selected coordinate format. PDB uses the temperature-factor column for area. mmCIF adds FreeSASA fields. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structures"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "one.pdb"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "fmt_pdb"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "cif",
                "doc": "Add radii and areas to the mmCIF structure and write the updated data block.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structures"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "one.cif"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "cif"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "fmt_cif"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-coordinates",
                "severity": "error",
                "assert": {
                  "op": "any",
                  "args": [
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "fmt_pdb"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "fmt_pdb"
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
                                "input": "old_pdb"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "old_pdb"
                              },
                              "value": true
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
                            "input": "fmt_cif"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "fmt_cif"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "report_file",
              "diagnostic_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "rsa",
            "label": "Write absolute and relative residue areas",
            "doc": "Use the RSA table for per-residue absolute area and relative percentage. Read the TOTAL row for the whole structure. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "structures"
              },
              {
                "input": "fmt_rsa"
              },
              {
                "input": "lee"
              },
              {
                "input": "shrake"
              },
              {
                "input": "probe"
              },
              {
                "input": "resolution"
              },
              {
                "input": "threads"
              },
              {
                "input": "radii"
              },
              {
                "input": "config"
              },
              {
                "input": "occupancy"
              },
              {
                "input": "hetatm"
              },
              {
                "input": "hydrogen"
              },
              {
                "input": "unknown"
              },
              {
                "input": "cif"
              },
              {
                "input": "split_models"
              },
              {
                "input": "join_models"
              },
              {
                "input": "split_chains"
              },
              {
                "input": "groups"
              },
              {
                "input": "long_groups"
              },
              {
                "input": "selection"
              },
              {
                "input": "selection_two"
              },
              {
                "input": "depth"
              },
              {
                "input": "quiet"
              },
              {
                "input": "fmt_log"
              },
              {
                "input": "fmt_res"
              },
              {
                "input": "fmt_seq"
              },
              {
                "input": "fmt_pdb"
              },
              {
                "input": "fmt_cif"
              },
              {
                "input": "fmt_xml"
              },
              {
                "input": "fmt_json"
              },
              {
                "input": "old_res"
              },
              {
                "input": "old_seq"
              },
              {
                "input": "old_pdb"
              },
              {
                "input": "old_rsa"
              },
              {
                "input": "old_nolog"
              },
              {
                "input": "output_name"
              },
              {
                "input": "diagnostic_name"
              }
            ],
            "common": [
              {
                "input": "structures"
              },
              {
                "input": "fmt_rsa"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the RSA table for per-residue absolute area and relative percentage. Read the TOTAL row for the whole structure. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structures"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "two-chains.pdb"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "fmt_rsa"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-rsa",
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
                            "input": "fmt_rsa"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "fmt_rsa"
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
                            "input": "old_rsa"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "old_rsa"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "report_file",
              "diagnostic_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "compatibility",
            "label": "Read output from an older command line",
            "doc": "Use this task when interpreting older FreeSASA flags. Read the current format descriptions for the equivalent outputs. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "structures"
              },
              {
                "input": "old_seq"
              },
              {
                "input": "lee"
              },
              {
                "input": "shrake"
              },
              {
                "input": "probe"
              },
              {
                "input": "resolution"
              },
              {
                "input": "threads"
              },
              {
                "input": "radii"
              },
              {
                "input": "config"
              },
              {
                "input": "occupancy"
              },
              {
                "input": "hetatm"
              },
              {
                "input": "hydrogen"
              },
              {
                "input": "unknown"
              },
              {
                "input": "cif"
              },
              {
                "input": "split_models"
              },
              {
                "input": "join_models"
              },
              {
                "input": "split_chains"
              },
              {
                "input": "groups"
              },
              {
                "input": "long_groups"
              },
              {
                "input": "selection"
              },
              {
                "input": "selection_two"
              },
              {
                "input": "depth"
              },
              {
                "input": "quiet"
              },
              {
                "input": "fmt_log"
              },
              {
                "input": "fmt_res"
              },
              {
                "input": "fmt_seq"
              },
              {
                "input": "fmt_pdb"
              },
              {
                "input": "fmt_rsa"
              },
              {
                "input": "fmt_cif"
              },
              {
                "input": "fmt_xml"
              },
              {
                "input": "fmt_json"
              },
              {
                "input": "old_res"
              },
              {
                "input": "old_pdb"
              },
              {
                "input": "old_rsa"
              },
              {
                "input": "old_nolog"
              },
              {
                "input": "output_name"
              },
              {
                "input": "diagnostic_name"
              }
            ],
            "common": [
              {
                "input": "structures"
              },
              {
                "input": "old_seq"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use this task when interpreting older FreeSASA flags. Read the current format descriptions for the equivalent outputs. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structures"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "two-chains.pdb"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "old_seq"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "types",
                "doc": "Use the old residue-type report switch.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structures"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "two-chains.pdb"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "old_res"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "pdb",
                "doc": "Use the old B-value export spelling.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structures"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "one.pdb"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "old_pdb"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "rsa",
                "doc": "Use the legacy RSA spelling.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structures"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "two-chains.pdb"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "old_rsa"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "no-log",
                "doc": "The obsolete log switch still produces the default log and emits a warning.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structures"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "two-chains.pdb"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "old_nolog"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-compatibility",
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
                            "input": "old_res"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "old_res"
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
                            "input": "old_seq"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "old_seq"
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
                            "input": "old_pdb"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "old_pdb"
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
                            "input": "old_rsa"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "old_rsa"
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
                            "input": "old_nolog"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "old_nolog"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "report_file",
              "diagnostic_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The report goes to standard output by default and CWL retains it in capture.stdout. Supplying a report filename directs the native output to that file.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read capture.stderr for warnings and errors. Supplying a separate diagnostic filename redirects native diagnostics there. Check both locations for early failures.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "report_file",
            "label": "Named surface report",
            "doc": "Read the file at the exact supplied name. Its syntax follows the selected native format. Argument failure can leave a zero-byte file.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "count",
              "ref": {
                "input": "output_name"
              },
              "min": 1
            },
            "output": "report_file"
          },
          {
            "key": "diagnostic_file",
            "label": "Named diagnostic file",
            "doc": "Read the warnings or errors redirected by FreeSASA. With no diagnostic messages this file can be empty. Some library messages and early failures may still appear on stderr.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "count",
              "ref": {
                "input": "diagnostic_name"
              },
              "min": 1
            },
            "output": "diagnostic_file"
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the declared native inputs, output destinations and tasks. The input contents and runtime filesystem are checked by FreeSASA."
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
      "id": "#stream",
      "class": "CommandLineTool",
      "label": "Calculate surface area from a finite coordinate stream",
      "doc": "Calculate solvent-accessible surface area from a finite coordinate stream. The release launcher uses an explicit freesasa command before its arguments. Absolute surface areas are in Å². A normal PDB file reports the first model with all included chains together. Use the split, group or selection task to change how surfaces are calculated or summarized.",
      "baseCommand": [
        "taf-freesasa",
        "freesasa"
      ],
      "inputs": [
        {
          "id": "lee",
          "label": "Use Lee & Richards slicing",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "--lee-richards"
          },
          "doc": "Purpose: Integrate exposed arcs over slices through each atom.\nValue: A switch taking no extra argument.\nIf omitted: Lee & Richards is the native default when neither algorithm is set.\nConditions: Choose one algorithm per call.\nExample: Enable --lee-richards.",
          "taffish:cli": {
            "origin": "local",
            "long": "--lee-richards",
            "short": "-L"
          }
        },
        {
          "id": "shrake",
          "label": "Use Shrake & Rupley sampling",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--shrake-rupley"
          },
          "doc": "Purpose: Estimate accessible area using test points on each atom.\nValue: A switch taking no extra argument.\nIf omitted: The native algorithm is Lee & Richards.\nConditions: Choose one algorithm per call.\nExample: Enable --shrake-rupley.",
          "taffish:cli": {
            "origin": "local",
            "long": "--shrake-rupley",
            "short": "-S"
          }
        },
        {
          "id": "probe",
          "label": "Probe radius",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--probe-radius"
          },
          "doc": "Purpose: Set the radius added to atom radii for the accessible-surface calculation.\nValue: A positive finite number in Å.\nIf omitted: Native default is 1.4 Å.\nConditions: Zero and negative values fail in this build.\nExample: 1.2 uses a probe radius of 1.2 Å.",
          "taffish:cli": {
            "origin": "local",
            "long": "--probe-radius",
            "short": "-p"
          }
        },
        {
          "id": "resolution",
          "label": "Surface resolution",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--resolution"
          },
          "doc": "Purpose: Set the number of slices or test points for each atom.\nValue: A positive integer. Lee & Richards uses slices, Shrake & Rupley uses test points.\nIf omitted: The native defaults are 20 slices or 100 test points, respectively.\nConditions: Use at least 1.\nExample: 180 with Shrake & Rupley uses 180 test points per atom.",
          "taffish:cli": {
            "origin": "local",
            "long": "--resolution",
            "short": "-n"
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
            "position": 5,
            "prefix": "--n-threads"
          },
          "doc": "Purpose: Choose the number of calculation threads.\nValue: A positive integer thread count.\nIf omitted: The indexed builds use two by default.\nConditions: Both indexed images support threaded calculation.\nExample: 1 runs with one calculation thread.",
          "taffish:cli": {
            "origin": "local",
            "long": "--n-threads",
            "short": "-t"
          }
        },
        {
          "id": "radii",
          "label": "Built-in radius classifier",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "protor",
                "naccess"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--radii"
          },
          "doc": "Purpose: Choose a built-in set of atomic radii and classes.\nValue: protor selects ProtOr and naccess selects the NACCESS classifier.\nIf omitted: The native classifier is ProtOr.\nConditions: Choose one radius source. Occupancy-based radii and a custom file are separate alternatives.\nExample: naccess uses the built-in NACCESS mapping.",
          "taffish:cli": {
            "origin": "local",
            "long": "--radii"
          }
        },
        {
          "id": "config",
          "label": "Custom radius classifier",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 7,
            "prefix": "--config-file",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load atom names, radii and classes from a FreeSASA classifier file.\nValue: One readable classifier configuration in the upstream text format.\nIf omitted: The built-in ProtOr classifier applies unless another radius source is selected.\nConditions: Use this as the only radius source. RSA output with custom radii has N/A in relative-area columns.\nExample: classifier.config supplies the release's ProtOr configuration as a file.",
          "taffish:cli": {
            "origin": "local",
            "long": "--config-file",
            "short": "-c"
          }
        },
        {
          "id": "occupancy",
          "label": "Read radii from occupancy",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--radius-from-occupancy"
          },
          "doc": "Purpose: Use the occupancy column of PDB atoms as their radii in Å.\nValue: A switch taking no extra argument.\nIf omitted: Use the specified classifier or the default ProtOr radii.\nConditions: Prepare numerical radii in the occupancy column. Use this as the only radius source.\nExample: Enable --radius-from-occupancy.",
          "taffish:cli": {
            "origin": "local",
            "long": "--radius-from-occupancy",
            "short": "-O"
          }
        },
        {
          "id": "hetatm",
          "label": "Include HETATM records",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--hetatm"
          },
          "doc": "Purpose: Include eligible heteroatom records when reading coordinates.\nValue: A switch taking no extra argument.\nIf omitted: The native reader skips HETATM records.\nConditions: Hydrogen inclusion and unknown-atom treatment are controlled separately.\nExample: Enable --hetatm.",
          "taffish:cli": {
            "origin": "local",
            "long": "--hetatm",
            "short": "-H"
          }
        },
        {
          "id": "hydrogen",
          "label": "Include hydrogen atoms",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--hydrogen"
          },
          "doc": "Purpose: Allow hydrogen coordinates in the surface calculation.\nValue: A switch taking no extra argument.\nIf omitted: The native reader skips hydrogen atoms.\nConditions: The radius classifier or unknown-atom policy must handle the hydrogen atoms.\nExample: Enable --hydrogen.",
          "taffish:cli": {
            "origin": "local",
            "long": "--hydrogen",
            "short": "-Y"
          }
        },
        {
          "id": "unknown",
          "label": "Unknown atoms",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "guess",
                "skip",
                "halt"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--unknown"
          },
          "doc": "Purpose: Choose the action when the classifier lacks an atom.\nValue: guess infers a radius when possible, skip drops the atom and halt ends the run with an error.\nIf omitted: FreeSASA attempts to guess.\nConditions: Inspect diagnostics and the atom count. Changing the admitted atoms can change the total area.\nExample: skip omits an unrecognized atom from the calculation.",
          "taffish:cli": {
            "origin": "local",
            "long": "--unknown"
          }
        },
        {
          "id": "cif",
          "label": "Read mmCIF coordinates",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--cif"
          },
          "doc": "Purpose: Select the mmCIF coordinate parser for all supplied structures.\nValue: A switch taking no extra argument.\nIf omitted: The native parser reads PDB records.\nConditions: Supply the matching content format for every input. File suffixes do not switch the parser.\nExample: Enable --cif.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cif"
          }
        },
        {
          "id": "split_models",
          "label": "Calculate each model separately",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--separate-models"
          },
          "doc": "Purpose: Return an independent accessible area for every input model.\nValue: A switch taking no extra argument.\nIf omitted: The first model is read unless models are explicitly joined.\nConditions: Use a named file for PDB splitting. The package also accepts a finite mmCIF stream.\nExample: Enable --separate-models.",
          "taffish:cli": {
            "origin": "local",
            "long": "--separate-models",
            "short": "-M"
          }
        },
        {
          "id": "join_models",
          "label": "Calculate all models together",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--join-models"
          },
          "doc": "Purpose: Combine model atoms into one coordinate structure for the calculation.\nValue: A switch taking no extra argument.\nIf omitted: The first model is read unless models are split.\nConditions: Choose either join or separate. Coincident coordinates in the test models gave NaN atom areas and no JSON total despite exit zero. Check finite results.\nExample: Enable --join-models.",
          "taffish:cli": {
            "origin": "local",
            "long": "--join-models",
            "short": "-m"
          }
        },
        {
          "id": "split_chains",
          "label": "Calculate each isolated chain",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--separate-chains"
          },
          "doc": "Purpose: Calculate each chain as a separate structure.\nValue: A switch taking no extra argument.\nIf omitted: Area is calculated with all included chains in the same structure.\nConditions: This changes exposed surfaces at interfaces. Named PDB files and finite mmCIF streams support chain splitting.\nExample: Enable --separate-chains.",
          "taffish:cli": {
            "origin": "local",
            "long": "--separate-chains",
            "short": "-C"
          }
        },
        {
          "id": "groups",
          "label": "Single-character chain groups",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "--chain-groups",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Append independent calculations for selected groups of chains.\nValue: One string. Consecutive one-character chain labels form one group and + separates groups.\nIf omitted: Only the requested ungrouped structures are reported.\nConditions: Labels use ASCII letters or digits and must exist. This option conflicts with --separate-chains.\nExample: A+B adds a separate result for A and a separate result for B after the whole structure.",
          "taffish:cli": {
            "origin": "local",
            "long": "--chain-groups",
            "short": "-g"
          }
        },
        {
          "id": "long_groups",
          "label": "Groups with longer chain labels",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "--long-chain-groups",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Append group calculations using complete chain labels.\nValue: One string. Separate chain labels by / and independent groups by +. This build accepts labels up to three characters.\nIf omitted: No groups are added through this spelling.\nConditions: Every requested label must exist in the structure being processed.\nExample: A/B adds a result calculated with chains A and B together.",
          "taffish:cli": {
            "origin": "local",
            "long": "--long-chain-groups",
            "short": "-G"
          }
        },
        {
          "id": "selection",
          "label": "First atom selection",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "--select",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Report the accessible area for a named atom selection in its current structure.\nValue: One name, a comma, then a FreeSASA selection expression. The complete string is one native argument.\nIf omitted: No selection is added by this field.\nConditions: The two fields each emit their own --select. For additional selections the native CLI accepts further occurrences.\nExample: alpha, chain A selects the named chain.",
          "taffish:cli": {
            "origin": "local",
            "long": "--select"
          }
        },
        {
          "id": "selection_two",
          "label": "Second atom selection",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "--select",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Report the accessible area for a named atom selection in its current structure.\nValue: One name, a comma, then a FreeSASA selection expression. The complete string is one native argument.\nIf omitted: No selection is added by this field.\nConditions: The two fields each emit their own --select. For additional selections the native CLI accepts further occurrences.\nExample: beta, chain B selects the named chain.",
          "taffish:cli": {
            "origin": "local",
            "long": "--select"
          }
        },
        {
          "id": "depth",
          "label": "Structured report depth",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "structure",
                "chain",
                "residue",
                "atom"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--depth"
          },
          "doc": "Purpose: Choose the deepest level reported in JSON or XML.\nValue: structure reports the whole model, chain adds per-chain totals, residue adds residues and atom adds individual atom areas.\nIf omitted: The native output depth is chain.\nConditions: Use the long spelling. This version rejects the -d shown in its manual.\nExample: atom includes the atomic radius and accessible area in JSON.",
          "taffish:cli": {
            "origin": "local",
            "long": "--depth"
          }
        },
        {
          "id": "quiet",
          "label": "Suppress ordinary warnings",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "--no-warnings"
          },
          "doc": "Purpose: Silence ordinary warnings such as an inferred atom radius.\nValue: A switch taking no extra argument.\nIf omitted: FreeSASA reports its usual warnings.\nConditions: Errors can still terminate the calculation. Inspect the process exit status.\nExample: Enable --no-warnings.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-warnings",
            "short": "-w"
          }
        },
        {
          "id": "fmt_log",
          "label": "Summary log",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "--format=log"
          },
          "doc": "Purpose: Get calculation settings, atom count, the absolute total and amounts by class and chain.\nValue: A switch taking no extra argument.\nIf omitted: This format is omitted unless chosen elsewhere. With no format selection the native default is log.\nConditions: Multiple requested formats can share one output. Their native write order is fixed.\nExample: Enable --format=log.",
          "taffish:cli": {
            "origin": "local",
            "long": "--format",
            "short": "-f"
          }
        },
        {
          "id": "fmt_res",
          "label": "Residue-type totals",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "--format=res"
          },
          "doc": "Purpose: Sum accessible area in Å² for each residue type across the structure.\nValue: A switch taking no extra argument.\nIf omitted: This format is omitted unless chosen elsewhere. With no format selection the native default is log.\nConditions: Multiple requested formats can share one output. Their native write order is fixed.\nExample: Enable --format=res.",
          "taffish:cli": {
            "origin": "local",
            "long": "--format",
            "short": "-f"
          }
        },
        {
          "id": "fmt_seq",
          "label": "Residue-by-residue areas",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--format=seq"
          },
          "doc": "Purpose: List each chain, residue number, residue name and absolute area in sequence order.\nValue: A switch taking no extra argument.\nIf omitted: This format is omitted unless chosen elsewhere. With no format selection the native default is log.\nConditions: Multiple requested formats can share one output. Their native write order is fixed.\nExample: Enable --format=seq.",
          "taffish:cli": {
            "origin": "local",
            "long": "--format",
            "short": "-f"
          }
        },
        {
          "id": "fmt_pdb",
          "label": "Annotated PDB",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--format=pdb"
          },
          "doc": "Purpose: Write PDB coordinates with radius in occupancy and atomic area in the temperature-factor column.\nValue: A switch taking no extra argument.\nIf omitted: This format is omitted unless chosen elsewhere. With no format selection the native default is log.\nConditions: Use PDB input for a standalone PDB export. The output replaces occupancy and temperature-factor values.\nExample: Enable --format=pdb.",
          "taffish:cli": {
            "origin": "local",
            "long": "--format",
            "short": "-f"
          }
        },
        {
          "id": "fmt_rsa",
          "label": "Absolute and relative RSA",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "--format=rsa"
          },
          "doc": "Purpose: Write per-residue absolute areas in Å² and relative areas in percent, with chain and structure totals.\nValue: A switch taking no extra argument.\nIf omitted: This format is omitted unless chosen elsewhere. With no format selection the native default is log.\nConditions: With custom radii the relative columns may contain N/A. A standalone RSA cannot hold chain- or model-split results.\nExample: Enable --format=rsa.",
          "taffish:cli": {
            "origin": "local",
            "long": "--format",
            "short": "-f"
          }
        },
        {
          "id": "fmt_cif",
          "label": "Annotated mmCIF",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "--format=cif"
          },
          "doc": "Purpose: Add atomic areas and radii, per-residue areas, structure totals and parameters to the mmCIF data.\nValue: A switch taking no extra argument.\nIf omitted: This format is omitted unless chosen elsewhere. With no format selection the native default is log.\nConditions: Use mmCIF input. When combined with JSON in this release, the CIF exporter writes the mmCIF report.\nExample: Enable --format=cif.",
          "taffish:cli": {
            "origin": "local",
            "long": "--format",
            "short": "-f"
          }
        },
        {
          "id": "fmt_xml",
          "label": "Structured XML",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "--format=xml"
          },
          "doc": "Purpose: Write namespaced XML containing parameters, structure areas and the requested level of detail.\nValue: A switch taking no extra argument.\nIf omitted: This format is omitted unless chosen elsewhere. With no format selection the native default is log.\nConditions: Choose XML alone for an independently parseable XML document.\nExample: Enable --format=xml.",
          "taffish:cli": {
            "origin": "local",
            "long": "--format",
            "short": "-f"
          }
        },
        {
          "id": "fmt_json",
          "label": "Structured JSON",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 29,
            "prefix": "--format=json"
          },
          "doc": "Purpose: Write a results array with per-input parameters, structures, areas and the requested level of detail.\nValue: A switch taking no extra argument.\nIf omitted: This format is omitted unless chosen elsewhere. With no format selection the native default is log.\nConditions: Choose JSON alone for a standalone JSON document. Check finite values when combining coordinate models.\nExample: Enable --format=json.",
          "taffish:cli": {
            "origin": "local",
            "long": "--format",
            "short": "-f"
          }
        },
        {
          "id": "old_res",
          "label": "Residue-type totals (legacy spelling)",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--foreach-residue-type"
          },
          "doc": "Purpose: Request the same output mode as --format=res.\nValue: A switch taking no extra argument.\nIf omitted: No format is added by this older option.\nConditions: Other selected formats remain enabled. See the native compatibility query for the original spellings.\nExample: Enable --foreach-residue-type.",
          "taffish:cli": {
            "origin": "local",
            "long": "--foreach-residue-type",
            "short": "-r"
          }
        },
        {
          "id": "old_seq",
          "label": "Per-residue areas (legacy spelling)",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 31,
            "prefix": "--foreach-residue"
          },
          "doc": "Purpose: Request the same output mode as --format=seq.\nValue: A switch taking no extra argument.\nIf omitted: No format is added by this older option.\nConditions: Other selected formats remain enabled. See the native compatibility query for the original spellings.\nExample: Enable --foreach-residue.",
          "taffish:cli": {
            "origin": "local",
            "long": "--foreach-residue",
            "short": "-R"
          }
        },
        {
          "id": "old_pdb",
          "label": "Annotated PDB (legacy spelling)",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 32,
            "prefix": "--print-as-B-values"
          },
          "doc": "Purpose: Request the same output mode as --format=pdb.\nValue: A switch taking no extra argument.\nIf omitted: No format is added by this older option.\nConditions: Other selected formats remain enabled. See the native compatibility query for the original spellings.\nExample: Enable --print-as-B-values.",
          "taffish:cli": {
            "origin": "local",
            "long": "--print-as-B-values",
            "short": "-B"
          }
        },
        {
          "id": "old_rsa",
          "label": "RSA export (legacy spelling)",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "--rsa"
          },
          "doc": "Purpose: Request the same output mode as --format=rsa.\nValue: A switch taking no extra argument.\nIf omitted: No format is added by this older option.\nConditions: Other selected formats remain enabled. See the native compatibility query for the original spellings.\nExample: Enable --rsa.",
          "taffish:cli": {
            "origin": "local",
            "long": "--rsa"
          }
        },
        {
          "id": "old_nolog",
          "label": "Legacy no-log switch",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 34,
            "prefix": "--no-log"
          },
          "doc": "Purpose: Pass the compatibility switch. This release warns that it has no effect.\nValue: A switch taking no extra argument.\nIf omitted: The ordinary format selection applies.\nConditions: Select a specific non-log format to request another report.\nExample: Enable --no-log.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-log",
            "short": "-l"
          }
        },
        {
          "id": "output_name",
          "label": "Named surface report",
          "type": {
            "type": "array",
            "items": "string"
          },
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 35,
            "prefix": "--output",
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Write the chosen surface report directly to a named file.\nValue: Zero or one writable relative filename. Supply a one-element list to pass one native option.\nIf omitted: An empty list emits no native option. The report goes to standard output.\nConditions: Use a new plain filename, distinct from the other output and capture.stdout or capture.stderr. An existing file may be truncated.\nExample: [\"surface.json\"] gives the new file its name.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output",
            "short": "-o"
          },
          "default": []
        },
        {
          "id": "diagnostic_name",
          "label": "Named diagnostic file",
          "type": {
            "type": "array",
            "items": "string"
          },
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 36,
            "prefix": "--error-file",
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Write diagnostic messages and warnings to a separate file.\nValue: Zero or one writable relative filename. Supply a one-element list to pass one native option.\nIf omitted: An empty list emits no native option. Diagnostics go to standard error.\nConditions: Use a new plain filename, distinct from the other output and capture.stdout or capture.stderr. An existing file may be truncated.\nExample: [\"warnings.txt\"] gives the new file its name.",
          "taffish:cli": {
            "origin": "local",
            "long": "--error-file",
            "short": "-e"
          },
          "default": []
        },
        {
          "id": "source",
          "label": "Finite coordinate stream",
          "type": "File",
          "taffish:inputRole": "input-path-or-stdin",
          "doc": "Purpose: Supply the bytes the wrapper passes on stdin.\nValue: One file containing PDB records or a complete mmCIF dataset.\nIf omitted: This stream form requires a finite coordinate source.\nConditions: Pass no positional coordinates. For PDB chain or model splitting, use the named input form.\nExample: two-chains.pdb supplies a complete two-chain coordinate stream."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The report goes to standard output by default and CWL retains it in capture.stdout. Supplying a report filename directs the native output to that file.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Read capture.stderr for warnings and errors. Supplying a separate diagnostic filename redirects native diagnostics there. Check both locations for early failures.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "report_file",
          "label": "Named surface report",
          "type": [
            "null",
            "File"
          ],
          "doc": "Read the file at the exact supplied name. Its syntax follows the selected native format. Argument failure can leave a zero-byte file.",
          "outputBinding": {
            "glob": "$(inputs.output_name)"
          }
        },
        {
          "id": "diagnostic_file",
          "label": "Named diagnostic file",
          "type": [
            "null",
            "File"
          ],
          "doc": "Read the warnings or errors redirected by FreeSASA. With no diagnostic messages this file can be empty. Some library messages and early failures may still appear on stderr.",
          "outputBinding": {
            "glob": "$(inputs.diagnostic_name)"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Read one finite coordinate stream. The released container wrapper forwards these bytes through a pipe."
        },
        "stdout": {
          "role": "data",
          "doc": "The report goes to standard output by default and CWL retains it in capture.stdout. Supplying a report filename directs the native output to that file."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read capture.stderr for warnings and errors. Supplying a separate diagnostic filename redirects native diagnostics there. Check both locations for early failures."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "The form accepts two separate encoded --select expressions. The native option can be repeated further on the CLI. The two group fields each accept multiple groups in one value. Arbitrary interleaving of repeated group or selection options is left to the native command."
        ],
        "missingOutputs": [],
        "basis": "Fixed release source and outputs from the indexed ARM64 and AMD64 images."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-03",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf"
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
            "key": "sources",
            "label": "Coordinate inputs",
            "inputs": [
              {
                "input": "source"
              },
              {
                "input": "cif"
              }
            ]
          },
          {
            "key": "calculation",
            "label": "Algorithm and resolution",
            "inputs": [
              {
                "input": "lee"
              },
              {
                "input": "shrake"
              },
              {
                "input": "probe"
              },
              {
                "input": "resolution"
              },
              {
                "input": "threads"
              }
            ]
          },
          {
            "key": "atoms",
            "label": "Atoms and radii",
            "inputs": [
              {
                "input": "radii"
              },
              {
                "input": "config"
              },
              {
                "input": "occupancy"
              },
              {
                "input": "hetatm"
              },
              {
                "input": "hydrogen"
              },
              {
                "input": "unknown"
              }
            ]
          },
          {
            "key": "selection",
            "label": "Models, chains and atom selections",
            "inputs": [
              {
                "input": "split_models"
              },
              {
                "input": "join_models"
              },
              {
                "input": "split_chains"
              },
              {
                "input": "groups"
              },
              {
                "input": "long_groups"
              },
              {
                "input": "selection"
              },
              {
                "input": "selection_two"
              }
            ]
          },
          {
            "key": "reports",
            "label": "Reports and destinations",
            "inputs": [
              {
                "input": "fmt_log"
              },
              {
                "input": "fmt_res"
              },
              {
                "input": "fmt_seq"
              },
              {
                "input": "fmt_pdb"
              },
              {
                "input": "fmt_rsa"
              },
              {
                "input": "fmt_cif"
              },
              {
                "input": "fmt_xml"
              },
              {
                "input": "fmt_json"
              },
              {
                "input": "depth"
              },
              {
                "input": "output_name"
              },
              {
                "input": "diagnostic_name"
              },
              {
                "input": "quiet"
              }
            ]
          },
          {
            "key": "legacy",
            "label": "Compatibility switches",
            "inputs": [
              {
                "input": "old_res"
              },
              {
                "input": "old_seq"
              },
              {
                "input": "old_pdb"
              },
              {
                "input": "old_rsa"
              },
              {
                "input": "old_nolog"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "one-algorithm",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "shrake"
                    }
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "shrake"
                    },
                    "value": true
                  }
                ]
              }
            },
            "doc": "Choose only one of these native modes.",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "lee"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "lee"
                  },
                  "value": true
                }
              ]
            }
          },
          {
            "key": "one-model-mode",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "split_models"
                    }
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "split_models"
                    },
                    "value": true
                  }
                ]
              }
            },
            "doc": "Choose only one of these native modes.",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "join_models"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "join_models"
                  },
                  "value": true
                }
              ]
            }
          },
          {
            "key": "positive-probe",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "probe"
              },
              "value": 0
            },
            "doc": "The native value must be positive.",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "probe"
              }
            }
          },
          {
            "key": "positive-resolution",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "resolution"
              },
              "value": 0
            },
            "doc": "The native value must be positive.",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "resolution"
              }
            }
          },
          {
            "key": "positive-threads",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "threads"
              },
              "value": 0
            },
            "doc": "The native value must be positive.",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "threads"
              }
            }
          },
          {
            "key": "radii-or-config",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "config"
                }
              }
            },
            "doc": "Choose a built-in classifier or a custom classifier.",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "radii"
              }
            }
          },
          {
            "key": "occupancy-or-config",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "config"
                }
              }
            },
            "doc": "Choose occupancy radii or a custom classifier.",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "occupancy"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "occupancy"
                  },
                  "value": true
                }
              ]
            }
          },
          {
            "key": "occupancy-or-radii",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "radii"
                }
              }
            },
            "doc": "Choose occupancy radii or a built-in classifier.",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "occupancy"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "occupancy"
                  },
                  "value": true
                }
              ]
            }
          },
          {
            "key": "groups-or-split",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "split_chains"
                    }
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "split_chains"
                    },
                    "value": true
                  }
                ]
              }
            },
            "doc": "Native short chain-group syntax conflicts with separate chains.",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "groups"
              }
            }
          },
          {
            "key": "cif-export-input",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "cif"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "cif"
                  },
                  "value": true
                }
              ]
            },
            "doc": "The CIF exporter needs mmCIF input.",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "fmt_cif"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "fmt_cif"
                  },
                  "value": true
                }
              ]
            }
          },
          {
            "key": "pdb-export-input",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "cif"
                    }
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "cif"
                    },
                    "value": true
                  }
                ]
              }
            },
            "doc": "A standalone PDB export needs PDB input.",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "fmt_pdb"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "fmt_pdb"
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
                            "input": "old_pdb"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "old_pdb"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "fmt_log"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "fmt_log"
                        },
                        "value": true
                      }
                    ]
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "fmt_res"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "fmt_res"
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
                              "input": "old_res"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "old_res"
                            },
                            "value": true
                          }
                        ]
                      }
                    ]
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "fmt_seq"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "fmt_seq"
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
                              "input": "old_seq"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "old_seq"
                            },
                            "value": true
                          }
                        ]
                      }
                    ]
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "fmt_rsa"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "fmt_rsa"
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
                              "input": "old_rsa"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "old_rsa"
                            },
                            "value": true
                          }
                        ]
                      }
                    ]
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
                          "input": "fmt_cif"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "fmt_cif"
                        },
                        "value": true
                      }
                    ]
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
                          "input": "fmt_xml"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "fmt_xml"
                        },
                        "value": true
                      }
                    ]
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
                          "input": "fmt_json"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "fmt_json"
                        },
                        "value": true
                      }
                    ]
                  }
                }
              ]
            }
          },
          {
            "key": "rsa-splits",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "any",
                "args": [
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "split_chains"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "split_chains"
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
                          "input": "split_models"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "split_models"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "A standalone RSA file cannot contain these split results.",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "fmt_rsa"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "fmt_rsa"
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
                            "input": "old_rsa"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "old_rsa"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "fmt_log"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "fmt_log"
                        },
                        "value": true
                      }
                    ]
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "fmt_res"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "fmt_res"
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
                              "input": "old_res"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "old_res"
                            },
                            "value": true
                          }
                        ]
                      }
                    ]
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "fmt_seq"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "fmt_seq"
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
                              "input": "old_seq"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "old_seq"
                            },
                            "value": true
                          }
                        ]
                      }
                    ]
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "fmt_pdb"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "fmt_pdb"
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
                              "input": "old_pdb"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "old_pdb"
                            },
                            "value": true
                          }
                        ]
                      }
                    ]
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
                          "input": "fmt_cif"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "fmt_cif"
                        },
                        "value": true
                      }
                    ]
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
                          "input": "fmt_xml"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "fmt_xml"
                        },
                        "value": true
                      }
                    ]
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
                          "input": "fmt_json"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "fmt_json"
                        },
                        "value": true
                      }
                    ]
                  }
                }
              ]
            }
          },
          {
            "key": "pdb-splits",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "split_chains"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "split_chains"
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
                          "input": "split_models"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "split_models"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "A standalone PDB export cannot split both chains and models in one call.",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "fmt_pdb"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "fmt_pdb"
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
                            "input": "old_pdb"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "old_pdb"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "fmt_log"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "fmt_log"
                        },
                        "value": true
                      }
                    ]
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "fmt_res"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "fmt_res"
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
                              "input": "old_res"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "old_res"
                            },
                            "value": true
                          }
                        ]
                      }
                    ]
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "fmt_seq"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "fmt_seq"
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
                              "input": "old_seq"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "old_seq"
                            },
                            "value": true
                          }
                        ]
                      }
                    ]
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "fmt_rsa"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "fmt_rsa"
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
                              "input": "old_rsa"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "old_rsa"
                            },
                            "value": true
                          }
                        ]
                      }
                    ]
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
                          "input": "fmt_cif"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "fmt_cif"
                        },
                        "value": true
                      }
                    ]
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
                          "input": "fmt_xml"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "fmt_xml"
                        },
                        "value": true
                      }
                    ]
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
                          "input": "fmt_json"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "fmt_json"
                        },
                        "value": true
                      }
                    ]
                  }
                }
              ]
            }
          },
          {
            "key": "pipe-split-format",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "cif"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "cif"
                  },
                  "value": true
                }
              ]
            },
            "doc": "The PDB split reader seeks. Use a named PDB file or stream valid mmCIF coordinates.",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "any",
              "args": [
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "split_models"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "split_models"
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
                        "input": "split_chains"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "split_chains"
                      },
                      "value": true
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "usable-output_name",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "count",
                  "ref": {
                    "input": "output_name"
                  },
                  "max": 1
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "contains",
                    "ref": {
                      "input": "output_name"
                    },
                    "value": ""
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "contains",
                    "ref": {
                      "input": "output_name"
                    },
                    "value": "capture.stdout"
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "contains",
                    "ref": {
                      "input": "output_name"
                    },
                    "value": "capture.stderr"
                  }
                }
              ]
            },
            "doc": "Supply zero names or one nonempty name distinct from the two CWL stream captures.",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "usable-diagnostic_name",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "count",
                  "ref": {
                    "input": "diagnostic_name"
                  },
                  "max": 1
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "contains",
                    "ref": {
                      "input": "diagnostic_name"
                    },
                    "value": ""
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "contains",
                    "ref": {
                      "input": "diagnostic_name"
                    },
                    "value": "capture.stdout"
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "contains",
                    "ref": {
                      "input": "diagnostic_name"
                    },
                    "value": "capture.stderr"
                  }
                }
              ]
            },
            "doc": "Supply zero names or one nonempty name distinct from the two CWL stream captures.",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "total",
            "label": "Calculate total exposed area",
            "doc": "Use the default calculation for a coordinate structure. Read total, polar and apolar areas in the default log. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Read one finite coordinate stream. The released container wrapper forwards these bytes through a pipe."
            },
            "inputs": [
              {
                "input": "source"
              },
              {
                "input": "lee"
              },
              {
                "input": "shrake"
              },
              {
                "input": "probe"
              },
              {
                "input": "resolution"
              },
              {
                "input": "threads"
              },
              {
                "input": "radii"
              },
              {
                "input": "config"
              },
              {
                "input": "occupancy"
              },
              {
                "input": "hetatm"
              },
              {
                "input": "hydrogen"
              },
              {
                "input": "unknown"
              },
              {
                "input": "cif"
              },
              {
                "input": "split_models"
              },
              {
                "input": "join_models"
              },
              {
                "input": "split_chains"
              },
              {
                "input": "groups"
              },
              {
                "input": "long_groups"
              },
              {
                "input": "selection"
              },
              {
                "input": "selection_two"
              },
              {
                "input": "depth"
              },
              {
                "input": "quiet"
              },
              {
                "input": "fmt_log"
              },
              {
                "input": "fmt_res"
              },
              {
                "input": "fmt_seq"
              },
              {
                "input": "fmt_pdb"
              },
              {
                "input": "fmt_rsa"
              },
              {
                "input": "fmt_cif"
              },
              {
                "input": "fmt_xml"
              },
              {
                "input": "fmt_json"
              },
              {
                "input": "old_res"
              },
              {
                "input": "old_seq"
              },
              {
                "input": "old_pdb"
              },
              {
                "input": "old_rsa"
              },
              {
                "input": "old_nolog"
              },
              {
                "input": "output_name"
              },
              {
                "input": "diagnostic_name"
              }
            ],
            "common": [
              {
                "input": "source"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the default calculation for a coordinate structure. Read total, polar and apolar areas in the default log. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "two-chains.pdb"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "source"
                    },
                    "value": {
                      "class": "File",
                      "location": "two-chains.pdb"
                    }
                  }
                ]
              },
              {
                "key": "slices",
                "doc": "Calculate with a 1.2 Å probe, 32 slices and one thread.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "two-chains.pdb"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "source"
                    },
                    "value": {
                      "class": "File",
                      "location": "two-chains.pdb"
                    }
                  },
                  {
                    "ref": {
                      "input": "lee"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "probe"
                    },
                    "value": 1.2
                  },
                  {
                    "ref": {
                      "input": "resolution"
                    },
                    "value": 32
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
                "key": "points",
                "doc": "Use Shrake & Rupley with 180 points per atom and read the JSON parameters.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "two-chains.pdb"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "source"
                    },
                    "value": {
                      "class": "File",
                      "location": "two-chains.pdb"
                    }
                  },
                  {
                    "ref": {
                      "input": "shrake"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "resolution"
                    },
                    "value": 180
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "fmt_json"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "include",
                "doc": "Include hydrogen and HETATM coordinates. Compare the atom rows with a default run.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "additional-atoms.pdb"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "source"
                    },
                    "value": {
                      "class": "File",
                      "location": "additional-atoms.pdb"
                    }
                  },
                  {
                    "ref": {
                      "input": "hetatm"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "hydrogen"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "fmt_json"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "depth"
                    },
                    "value": "atom"
                  }
                ]
              },
              {
                "key": "skip",
                "doc": "Skip the unrecognized test atom, then inspect the diagnostic and the retained atom rows.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "unknown-atom.pdb"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "source"
                    },
                    "value": {
                      "class": "File",
                      "location": "unknown-atom.pdb"
                    }
                  },
                  {
                    "ref": {
                      "input": "unknown"
                    },
                    "value": "skip"
                  },
                  {
                    "ref": {
                      "input": "fmt_json"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "depth"
                    },
                    "value": "atom"
                  }
                ]
              },
              {
                "key": "quiet-guess",
                "doc": "Guess the unknown atom radius and suppress the ordinary warning.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "unknown-atom.pdb"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "source"
                    },
                    "value": {
                      "class": "File",
                      "location": "unknown-atom.pdb"
                    }
                  },
                  {
                    "ref": {
                      "input": "unknown"
                    },
                    "value": "guess"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "fmt_json"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "report_file",
              "diagnostic_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "save",
            "label": "Save the surface report to a named file",
            "doc": "Use a writable report filename when the next task needs the surface result as a separate file. A native failure can leave an empty file. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Read one finite coordinate stream. The released container wrapper forwards these bytes through a pipe."
            },
            "inputs": [
              {
                "input": "source"
              },
              {
                "input": "output_name"
              },
              {
                "input": "fmt_json"
              },
              {
                "input": "lee"
              },
              {
                "input": "shrake"
              },
              {
                "input": "probe"
              },
              {
                "input": "resolution"
              },
              {
                "input": "threads"
              },
              {
                "input": "radii"
              },
              {
                "input": "config"
              },
              {
                "input": "occupancy"
              },
              {
                "input": "hetatm"
              },
              {
                "input": "hydrogen"
              },
              {
                "input": "unknown"
              },
              {
                "input": "cif"
              },
              {
                "input": "split_models"
              },
              {
                "input": "join_models"
              },
              {
                "input": "split_chains"
              },
              {
                "input": "groups"
              },
              {
                "input": "long_groups"
              },
              {
                "input": "selection"
              },
              {
                "input": "selection_two"
              },
              {
                "input": "depth"
              },
              {
                "input": "quiet"
              },
              {
                "input": "fmt_log"
              },
              {
                "input": "fmt_res"
              },
              {
                "input": "fmt_seq"
              },
              {
                "input": "fmt_pdb"
              },
              {
                "input": "fmt_rsa"
              },
              {
                "input": "fmt_cif"
              },
              {
                "input": "fmt_xml"
              },
              {
                "input": "old_res"
              },
              {
                "input": "old_seq"
              },
              {
                "input": "old_pdb"
              },
              {
                "input": "old_rsa"
              },
              {
                "input": "old_nolog"
              },
              {
                "input": "diagnostic_name"
              }
            ],
            "common": [
              {
                "input": "source"
              },
              {
                "input": "output_name"
              },
              {
                "input": "fmt_json"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a writable report filename when the next task needs the surface result as a separate file. A native failure can leave an empty file. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "two-chains.pdb"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "source"
                    },
                    "value": {
                      "class": "File",
                      "location": "two-chains.pdb"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_name"
                    },
                    "value": [
                      "surface.json"
                    ]
                  },
                  {
                    "ref": {
                      "input": "fmt_json"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "both",
                "doc": "Keep a JSON report and the warning from an inferred atom radius in two different named files.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "unknown-atom.pdb"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "source"
                    },
                    "value": {
                      "class": "File",
                      "location": "unknown-atom.pdb"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_name"
                    },
                    "value": [
                      "surface.json"
                    ]
                  },
                  {
                    "ref": {
                      "input": "diagnostic_name"
                    },
                    "value": [
                      "warnings.txt"
                    ]
                  },
                  {
                    "ref": {
                      "input": "fmt_json"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "unknown"
                    },
                    "value": "guess"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-save",
                "severity": "error",
                "assert": {
                  "op": "count",
                  "ref": {
                    "input": "output_name"
                  },
                  "min": 1
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "report_file",
              "diagnostic_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "warnings",
            "label": "Save native warnings separately",
            "doc": "Capture diagnostics under a chosen name while keeping the primary report on stdout. The unknown-atom fixture produces a radius warning. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Read one finite coordinate stream. The released container wrapper forwards these bytes through a pipe."
            },
            "inputs": [
              {
                "input": "source"
              },
              {
                "input": "diagnostic_name"
              },
              {
                "input": "unknown"
              },
              {
                "input": "fmt_json"
              },
              {
                "input": "lee"
              },
              {
                "input": "shrake"
              },
              {
                "input": "probe"
              },
              {
                "input": "resolution"
              },
              {
                "input": "threads"
              },
              {
                "input": "radii"
              },
              {
                "input": "config"
              },
              {
                "input": "occupancy"
              },
              {
                "input": "hetatm"
              },
              {
                "input": "hydrogen"
              },
              {
                "input": "cif"
              },
              {
                "input": "split_models"
              },
              {
                "input": "join_models"
              },
              {
                "input": "split_chains"
              },
              {
                "input": "groups"
              },
              {
                "input": "long_groups"
              },
              {
                "input": "selection"
              },
              {
                "input": "selection_two"
              },
              {
                "input": "depth"
              },
              {
                "input": "quiet"
              },
              {
                "input": "fmt_log"
              },
              {
                "input": "fmt_res"
              },
              {
                "input": "fmt_seq"
              },
              {
                "input": "fmt_pdb"
              },
              {
                "input": "fmt_rsa"
              },
              {
                "input": "fmt_cif"
              },
              {
                "input": "fmt_xml"
              },
              {
                "input": "old_res"
              },
              {
                "input": "old_seq"
              },
              {
                "input": "old_pdb"
              },
              {
                "input": "old_rsa"
              },
              {
                "input": "old_nolog"
              },
              {
                "input": "output_name"
              }
            ],
            "common": [
              {
                "input": "source"
              },
              {
                "input": "diagnostic_name"
              },
              {
                "input": "unknown"
              },
              {
                "input": "fmt_json"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Capture diagnostics under a chosen name while keeping the primary report on stdout. The unknown-atom fixture produces a radius warning. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "unknown-atom.pdb"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "source"
                    },
                    "value": {
                      "class": "File",
                      "location": "unknown-atom.pdb"
                    }
                  },
                  {
                    "ref": {
                      "input": "diagnostic_name"
                    },
                    "value": [
                      "warnings.txt"
                    ]
                  },
                  {
                    "ref": {
                      "input": "unknown"
                    },
                    "value": "guess"
                  },
                  {
                    "ref": {
                      "input": "fmt_json"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-warnings",
                "severity": "error",
                "assert": {
                  "op": "count",
                  "ref": {
                    "input": "diagnostic_name"
                  },
                  "min": 1
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "report_file",
              "diagnostic_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "mmcif",
            "label": "Read mmCIF coordinates",
            "doc": "Enable the mmCIF reader for all the supplied coordinate content. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Read one finite coordinate stream. The released container wrapper forwards these bytes through a pipe."
            },
            "inputs": [
              {
                "input": "source"
              },
              {
                "input": "cif"
              },
              {
                "input": "fmt_json"
              },
              {
                "input": "lee"
              },
              {
                "input": "shrake"
              },
              {
                "input": "probe"
              },
              {
                "input": "resolution"
              },
              {
                "input": "threads"
              },
              {
                "input": "radii"
              },
              {
                "input": "config"
              },
              {
                "input": "occupancy"
              },
              {
                "input": "hetatm"
              },
              {
                "input": "hydrogen"
              },
              {
                "input": "unknown"
              },
              {
                "input": "split_models"
              },
              {
                "input": "join_models"
              },
              {
                "input": "split_chains"
              },
              {
                "input": "groups"
              },
              {
                "input": "long_groups"
              },
              {
                "input": "selection"
              },
              {
                "input": "selection_two"
              },
              {
                "input": "depth"
              },
              {
                "input": "quiet"
              },
              {
                "input": "fmt_log"
              },
              {
                "input": "fmt_res"
              },
              {
                "input": "fmt_seq"
              },
              {
                "input": "fmt_pdb"
              },
              {
                "input": "fmt_rsa"
              },
              {
                "input": "fmt_cif"
              },
              {
                "input": "fmt_xml"
              },
              {
                "input": "old_res"
              },
              {
                "input": "old_seq"
              },
              {
                "input": "old_pdb"
              },
              {
                "input": "old_rsa"
              },
              {
                "input": "old_nolog"
              },
              {
                "input": "output_name"
              },
              {
                "input": "diagnostic_name"
              }
            ],
            "common": [
              {
                "input": "source"
              },
              {
                "input": "cif"
              },
              {
                "input": "fmt_json"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Enable the mmCIF reader for all the supplied coordinate content. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "one.cif"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "source"
                    },
                    "value": {
                      "class": "File",
                      "location": "one.cif"
                    }
                  },
                  {
                    "ref": {
                      "input": "cif"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "fmt_json"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-mmcif",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "cif"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "cif"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "report_file",
              "diagnostic_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "detail",
            "label": "Read a structured surface report",
            "doc": "Select JSON or XML. Choose depth for whole structures, chains, residues or individual atoms. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Read one finite coordinate stream. The released container wrapper forwards these bytes through a pipe."
            },
            "inputs": [
              {
                "input": "source"
              },
              {
                "input": "fmt_json"
              },
              {
                "input": "depth"
              },
              {
                "input": "lee"
              },
              {
                "input": "shrake"
              },
              {
                "input": "probe"
              },
              {
                "input": "resolution"
              },
              {
                "input": "threads"
              },
              {
                "input": "radii"
              },
              {
                "input": "config"
              },
              {
                "input": "occupancy"
              },
              {
                "input": "hetatm"
              },
              {
                "input": "hydrogen"
              },
              {
                "input": "unknown"
              },
              {
                "input": "cif"
              },
              {
                "input": "split_models"
              },
              {
                "input": "join_models"
              },
              {
                "input": "split_chains"
              },
              {
                "input": "groups"
              },
              {
                "input": "long_groups"
              },
              {
                "input": "selection"
              },
              {
                "input": "selection_two"
              },
              {
                "input": "quiet"
              },
              {
                "input": "fmt_log"
              },
              {
                "input": "fmt_res"
              },
              {
                "input": "fmt_seq"
              },
              {
                "input": "fmt_pdb"
              },
              {
                "input": "fmt_rsa"
              },
              {
                "input": "fmt_cif"
              },
              {
                "input": "fmt_xml"
              },
              {
                "input": "old_res"
              },
              {
                "input": "old_seq"
              },
              {
                "input": "old_pdb"
              },
              {
                "input": "old_rsa"
              },
              {
                "input": "old_nolog"
              },
              {
                "input": "output_name"
              },
              {
                "input": "diagnostic_name"
              }
            ],
            "common": [
              {
                "input": "source"
              },
              {
                "input": "fmt_json"
              },
              {
                "input": "depth"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select JSON or XML. Choose depth for whole structures, chains, residues or individual atoms. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "two-chains.pdb"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "source"
                    },
                    "value": {
                      "class": "File",
                      "location": "two-chains.pdb"
                    }
                  },
                  {
                    "ref": {
                      "input": "fmt_json"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "depth"
                    },
                    "value": "atom"
                  }
                ]
              },
              {
                "key": "xml",
                "doc": "Read per-residue areas from the namespaced XML document.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "two-chains.pdb"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "source"
                    },
                    "value": {
                      "class": "File",
                      "location": "two-chains.pdb"
                    }
                  },
                  {
                    "ref": {
                      "input": "fmt_xml"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "depth"
                    },
                    "value": "residue"
                  }
                ]
              },
              {
                "key": "log-and-json",
                "doc": "Request a log and JSON in one output. The log precedes the JSON section.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "two-chains.pdb"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "source"
                    },
                    "value": {
                      "class": "File",
                      "location": "two-chains.pdb"
                    }
                  },
                  {
                    "ref": {
                      "input": "fmt_log"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "fmt_json"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-detail",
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
                            "input": "fmt_json"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "fmt_json"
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
                            "input": "fmt_xml"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "fmt_xml"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "report_file",
              "diagnostic_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "residues",
            "label": "Summarize residues in text",
            "doc": "Choose a row per residue or aggregate all residues of each amino-acid type. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Read one finite coordinate stream. The released container wrapper forwards these bytes through a pipe."
            },
            "inputs": [
              {
                "input": "source"
              },
              {
                "input": "fmt_seq"
              },
              {
                "input": "lee"
              },
              {
                "input": "shrake"
              },
              {
                "input": "probe"
              },
              {
                "input": "resolution"
              },
              {
                "input": "threads"
              },
              {
                "input": "radii"
              },
              {
                "input": "config"
              },
              {
                "input": "occupancy"
              },
              {
                "input": "hetatm"
              },
              {
                "input": "hydrogen"
              },
              {
                "input": "unknown"
              },
              {
                "input": "cif"
              },
              {
                "input": "split_models"
              },
              {
                "input": "join_models"
              },
              {
                "input": "split_chains"
              },
              {
                "input": "groups"
              },
              {
                "input": "long_groups"
              },
              {
                "input": "selection"
              },
              {
                "input": "selection_two"
              },
              {
                "input": "depth"
              },
              {
                "input": "quiet"
              },
              {
                "input": "fmt_log"
              },
              {
                "input": "fmt_res"
              },
              {
                "input": "fmt_pdb"
              },
              {
                "input": "fmt_rsa"
              },
              {
                "input": "fmt_cif"
              },
              {
                "input": "fmt_xml"
              },
              {
                "input": "fmt_json"
              },
              {
                "input": "old_res"
              },
              {
                "input": "old_seq"
              },
              {
                "input": "old_pdb"
              },
              {
                "input": "old_rsa"
              },
              {
                "input": "old_nolog"
              },
              {
                "input": "output_name"
              },
              {
                "input": "diagnostic_name"
              }
            ],
            "common": [
              {
                "input": "source"
              },
              {
                "input": "fmt_seq"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose a row per residue or aggregate all residues of each amino-acid type. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "two-chains.pdb"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "source"
                    },
                    "value": {
                      "class": "File",
                      "location": "two-chains.pdb"
                    }
                  },
                  {
                    "ref": {
                      "input": "fmt_seq"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "residue-types",
                "doc": "Sum exposed area by residue type.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "two-chains.pdb"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "source"
                    },
                    "value": {
                      "class": "File",
                      "location": "two-chains.pdb"
                    }
                  },
                  {
                    "ref": {
                      "input": "fmt_res"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-residues",
                "severity": "error",
                "assert": {
                  "op": "any",
                  "args": [
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "fmt_seq"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "fmt_seq"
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
                                "input": "old_seq"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "old_seq"
                              },
                              "value": true
                            }
                          ]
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
                                "input": "fmt_res"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "fmt_res"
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
                                "input": "old_res"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "old_res"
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
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "report_file",
              "diagnostic_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "classify",
            "label": "Choose the source of atom radii",
            "doc": "Select a built-in classifier, supply a custom file, or use radii stored in PDB occupancies. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Read one finite coordinate stream. The released container wrapper forwards these bytes through a pipe."
            },
            "inputs": [
              {
                "input": "source"
              },
              {
                "input": "radii"
              },
              {
                "input": "fmt_json"
              },
              {
                "input": "lee"
              },
              {
                "input": "shrake"
              },
              {
                "input": "probe"
              },
              {
                "input": "resolution"
              },
              {
                "input": "threads"
              },
              {
                "input": "config"
              },
              {
                "input": "occupancy"
              },
              {
                "input": "hetatm"
              },
              {
                "input": "hydrogen"
              },
              {
                "input": "unknown"
              },
              {
                "input": "cif"
              },
              {
                "input": "split_models"
              },
              {
                "input": "join_models"
              },
              {
                "input": "split_chains"
              },
              {
                "input": "groups"
              },
              {
                "input": "long_groups"
              },
              {
                "input": "selection"
              },
              {
                "input": "selection_two"
              },
              {
                "input": "depth"
              },
              {
                "input": "quiet"
              },
              {
                "input": "fmt_log"
              },
              {
                "input": "fmt_res"
              },
              {
                "input": "fmt_seq"
              },
              {
                "input": "fmt_pdb"
              },
              {
                "input": "fmt_rsa"
              },
              {
                "input": "fmt_cif"
              },
              {
                "input": "fmt_xml"
              },
              {
                "input": "old_res"
              },
              {
                "input": "old_seq"
              },
              {
                "input": "old_pdb"
              },
              {
                "input": "old_rsa"
              },
              {
                "input": "old_nolog"
              },
              {
                "input": "output_name"
              },
              {
                "input": "diagnostic_name"
              }
            ],
            "common": [
              {
                "input": "source"
              },
              {
                "input": "radii"
              },
              {
                "input": "fmt_json"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select a built-in classifier, supply a custom file, or use radii stored in PDB occupancies. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "two-chains.pdb"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "source"
                    },
                    "value": {
                      "class": "File",
                      "location": "two-chains.pdb"
                    }
                  },
                  {
                    "ref": {
                      "input": "radii"
                    },
                    "value": "naccess"
                  },
                  {
                    "ref": {
                      "input": "fmt_json"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "custom",
                "doc": "Request an RSA table with custom radii. Relative columns contain N/A.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "two-chains.pdb"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "source"
                    },
                    "value": {
                      "class": "File",
                      "location": "two-chains.pdb"
                    }
                  },
                  {
                    "ref": {
                      "input": "config"
                    },
                    "value": {
                      "class": "File",
                      "location": "classifier.config"
                    }
                  },
                  {
                    "ref": {
                      "input": "fmt_rsa"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "occupancy",
                "doc": "Use the 1.70 Å values stored in the artificial PDB occupancy column. Read the atomic radii from JSON.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "two-chains.pdb"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "source"
                    },
                    "value": {
                      "class": "File",
                      "location": "two-chains.pdb"
                    }
                  },
                  {
                    "ref": {
                      "input": "occupancy"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "fmt_json"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "depth"
                    },
                    "value": "atom"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-classify",
                "severity": "error",
                "assert": {
                  "op": "any",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "radii"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "config"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "occupancy"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "occupancy"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "report_file",
              "diagnostic_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "select",
            "label": "Measure selected atoms in their structure",
            "doc": "Read selection names and areas from the JSON structure. Neighbouring atoms remain present in the calculation. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Read one finite coordinate stream. The released container wrapper forwards these bytes through a pipe."
            },
            "inputs": [
              {
                "input": "source"
              },
              {
                "input": "selection"
              },
              {
                "input": "fmt_json"
              },
              {
                "input": "lee"
              },
              {
                "input": "shrake"
              },
              {
                "input": "probe"
              },
              {
                "input": "resolution"
              },
              {
                "input": "threads"
              },
              {
                "input": "radii"
              },
              {
                "input": "config"
              },
              {
                "input": "occupancy"
              },
              {
                "input": "hetatm"
              },
              {
                "input": "hydrogen"
              },
              {
                "input": "unknown"
              },
              {
                "input": "cif"
              },
              {
                "input": "split_models"
              },
              {
                "input": "join_models"
              },
              {
                "input": "split_chains"
              },
              {
                "input": "groups"
              },
              {
                "input": "long_groups"
              },
              {
                "input": "selection_two"
              },
              {
                "input": "depth"
              },
              {
                "input": "quiet"
              },
              {
                "input": "fmt_log"
              },
              {
                "input": "fmt_res"
              },
              {
                "input": "fmt_seq"
              },
              {
                "input": "fmt_pdb"
              },
              {
                "input": "fmt_rsa"
              },
              {
                "input": "fmt_cif"
              },
              {
                "input": "fmt_xml"
              },
              {
                "input": "old_res"
              },
              {
                "input": "old_seq"
              },
              {
                "input": "old_pdb"
              },
              {
                "input": "old_rsa"
              },
              {
                "input": "old_nolog"
              },
              {
                "input": "output_name"
              },
              {
                "input": "diagnostic_name"
              }
            ],
            "common": [
              {
                "input": "source"
              },
              {
                "input": "selection"
              },
              {
                "input": "fmt_json"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read selection names and areas from the JSON structure. Neighbouring atoms remain present in the calculation. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "two-chains.pdb"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "source"
                    },
                    "value": {
                      "class": "File",
                      "location": "two-chains.pdb"
                    }
                  },
                  {
                    "ref": {
                      "input": "selection"
                    },
                    "value": "alpha, chain A"
                  },
                  {
                    "ref": {
                      "input": "fmt_json"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "two",
                "doc": "Keep two expressions as independent repeated options and read both named selection areas.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "two-chains.pdb"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "source"
                    },
                    "value": {
                      "class": "File",
                      "location": "two-chains.pdb"
                    }
                  },
                  {
                    "ref": {
                      "input": "selection"
                    },
                    "value": "alpha, chain A"
                  },
                  {
                    "ref": {
                      "input": "selection_two"
                    },
                    "value": "beta, chain B"
                  },
                  {
                    "ref": {
                      "input": "fmt_json"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-select",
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
                            "input": "selection"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "selection"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "fmt_json"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "fmt_json"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "report_file",
              "diagnostic_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "groups",
            "label": "Calculate separate chain groups",
            "doc": "The output includes the initial structure followed by each requested group. Joining chain names in one group retains their mutual shielding. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Read one finite coordinate stream. The released container wrapper forwards these bytes through a pipe."
            },
            "inputs": [
              {
                "input": "source"
              },
              {
                "input": "groups"
              },
              {
                "input": "fmt_json"
              },
              {
                "input": "lee"
              },
              {
                "input": "shrake"
              },
              {
                "input": "probe"
              },
              {
                "input": "resolution"
              },
              {
                "input": "threads"
              },
              {
                "input": "radii"
              },
              {
                "input": "config"
              },
              {
                "input": "occupancy"
              },
              {
                "input": "hetatm"
              },
              {
                "input": "hydrogen"
              },
              {
                "input": "unknown"
              },
              {
                "input": "cif"
              },
              {
                "input": "split_models"
              },
              {
                "input": "join_models"
              },
              {
                "input": "split_chains"
              },
              {
                "input": "long_groups"
              },
              {
                "input": "selection"
              },
              {
                "input": "selection_two"
              },
              {
                "input": "depth"
              },
              {
                "input": "quiet"
              },
              {
                "input": "fmt_log"
              },
              {
                "input": "fmt_res"
              },
              {
                "input": "fmt_seq"
              },
              {
                "input": "fmt_pdb"
              },
              {
                "input": "fmt_rsa"
              },
              {
                "input": "fmt_cif"
              },
              {
                "input": "fmt_xml"
              },
              {
                "input": "old_res"
              },
              {
                "input": "old_seq"
              },
              {
                "input": "old_pdb"
              },
              {
                "input": "old_rsa"
              },
              {
                "input": "old_nolog"
              },
              {
                "input": "output_name"
              },
              {
                "input": "diagnostic_name"
              }
            ],
            "common": [
              {
                "input": "source"
              },
              {
                "input": "groups"
              },
              {
                "input": "fmt_json"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The output includes the initial structure followed by each requested group. Joining chain names in one group retains their mutual shielding. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "two-chains.pdb"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "source"
                    },
                    "value": {
                      "class": "File",
                      "location": "two-chains.pdb"
                    }
                  },
                  {
                    "ref": {
                      "input": "groups"
                    },
                    "value": "A+B"
                  },
                  {
                    "ref": {
                      "input": "fmt_json"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "long",
                "doc": "Request a single group comprising chains A and B using slash-separated labels.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "two-chains.pdb"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "source"
                    },
                    "value": {
                      "class": "File",
                      "location": "two-chains.pdb"
                    }
                  },
                  {
                    "ref": {
                      "input": "long_groups"
                    },
                    "value": "A/B"
                  },
                  {
                    "ref": {
                      "input": "fmt_json"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-groups",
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
                            "input": "groups"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "groups"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "long_groups"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "long_groups"
                          },
                          "value": ""
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "report_file",
              "diagnostic_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "chains",
            "label": "Calculate isolated chains",
            "doc": "Calculate each chain on its own and read one structure result per chain. Choose a named PDB file or a finite mmCIF stream. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Read one finite coordinate stream. The released container wrapper forwards these bytes through a pipe."
            },
            "inputs": [
              {
                "input": "source"
              },
              {
                "input": "split_chains"
              },
              {
                "input": "fmt_json"
              },
              {
                "input": "cif"
              },
              {
                "input": "lee"
              },
              {
                "input": "shrake"
              },
              {
                "input": "probe"
              },
              {
                "input": "resolution"
              },
              {
                "input": "threads"
              },
              {
                "input": "radii"
              },
              {
                "input": "config"
              },
              {
                "input": "occupancy"
              },
              {
                "input": "hetatm"
              },
              {
                "input": "hydrogen"
              },
              {
                "input": "unknown"
              },
              {
                "input": "split_models"
              },
              {
                "input": "join_models"
              },
              {
                "input": "groups"
              },
              {
                "input": "long_groups"
              },
              {
                "input": "selection"
              },
              {
                "input": "selection_two"
              },
              {
                "input": "depth"
              },
              {
                "input": "quiet"
              },
              {
                "input": "fmt_log"
              },
              {
                "input": "fmt_res"
              },
              {
                "input": "fmt_seq"
              },
              {
                "input": "fmt_pdb"
              },
              {
                "input": "fmt_rsa"
              },
              {
                "input": "fmt_cif"
              },
              {
                "input": "fmt_xml"
              },
              {
                "input": "old_res"
              },
              {
                "input": "old_seq"
              },
              {
                "input": "old_pdb"
              },
              {
                "input": "old_rsa"
              },
              {
                "input": "old_nolog"
              },
              {
                "input": "output_name"
              },
              {
                "input": "diagnostic_name"
              }
            ],
            "common": [
              {
                "input": "source"
              },
              {
                "input": "split_chains"
              },
              {
                "input": "fmt_json"
              },
              {
                "input": "cif"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Calculate each chain on its own and read one structure result per chain. Choose a named PDB file or a finite mmCIF stream. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "one.cif"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "source"
                    },
                    "value": {
                      "class": "File",
                      "location": "one.cif"
                    }
                  },
                  {
                    "ref": {
                      "input": "split_chains"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "fmt_json"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "cif"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-chains",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "split_chains"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "split_chains"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "report_file",
              "diagnostic_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "models",
            "label": "Calculate each coordinate model",
            "doc": "Obtain one independent result per model. Named PDB input allows the reader to seek. The mmCIF reader also accepts a pipe. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Read one finite coordinate stream. The released container wrapper forwards these bytes through a pipe."
            },
            "inputs": [
              {
                "input": "source"
              },
              {
                "input": "split_models"
              },
              {
                "input": "fmt_json"
              },
              {
                "input": "cif"
              },
              {
                "input": "lee"
              },
              {
                "input": "shrake"
              },
              {
                "input": "probe"
              },
              {
                "input": "resolution"
              },
              {
                "input": "threads"
              },
              {
                "input": "radii"
              },
              {
                "input": "config"
              },
              {
                "input": "occupancy"
              },
              {
                "input": "hetatm"
              },
              {
                "input": "hydrogen"
              },
              {
                "input": "unknown"
              },
              {
                "input": "join_models"
              },
              {
                "input": "split_chains"
              },
              {
                "input": "groups"
              },
              {
                "input": "long_groups"
              },
              {
                "input": "selection"
              },
              {
                "input": "selection_two"
              },
              {
                "input": "depth"
              },
              {
                "input": "quiet"
              },
              {
                "input": "fmt_log"
              },
              {
                "input": "fmt_res"
              },
              {
                "input": "fmt_seq"
              },
              {
                "input": "fmt_pdb"
              },
              {
                "input": "fmt_rsa"
              },
              {
                "input": "fmt_cif"
              },
              {
                "input": "fmt_xml"
              },
              {
                "input": "old_res"
              },
              {
                "input": "old_seq"
              },
              {
                "input": "old_pdb"
              },
              {
                "input": "old_rsa"
              },
              {
                "input": "old_nolog"
              },
              {
                "input": "output_name"
              },
              {
                "input": "diagnostic_name"
              }
            ],
            "common": [
              {
                "input": "source"
              },
              {
                "input": "split_models"
              },
              {
                "input": "fmt_json"
              },
              {
                "input": "cif"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Obtain one independent result per model. Named PDB input allows the reader to seek. The mmCIF reader also accepts a pipe. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "one.cif"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "source"
                    },
                    "value": {
                      "class": "File",
                      "location": "one.cif"
                    }
                  },
                  {
                    "ref": {
                      "input": "split_models"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "fmt_json"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "cif"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-models",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "split_models"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "split_models"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "report_file",
              "diagnostic_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "join",
            "label": "Calculate a combined model assembly",
            "doc": "Join model coordinates for one calculation. The example has two spatially separated models. Inspect atom areas and total for finite values when input models overlap. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Read one finite coordinate stream. The released container wrapper forwards these bytes through a pipe."
            },
            "inputs": [
              {
                "input": "source"
              },
              {
                "input": "join_models"
              },
              {
                "input": "fmt_json"
              },
              {
                "input": "depth"
              },
              {
                "input": "lee"
              },
              {
                "input": "shrake"
              },
              {
                "input": "probe"
              },
              {
                "input": "resolution"
              },
              {
                "input": "threads"
              },
              {
                "input": "radii"
              },
              {
                "input": "config"
              },
              {
                "input": "occupancy"
              },
              {
                "input": "hetatm"
              },
              {
                "input": "hydrogen"
              },
              {
                "input": "unknown"
              },
              {
                "input": "cif"
              },
              {
                "input": "split_models"
              },
              {
                "input": "split_chains"
              },
              {
                "input": "groups"
              },
              {
                "input": "long_groups"
              },
              {
                "input": "selection"
              },
              {
                "input": "selection_two"
              },
              {
                "input": "quiet"
              },
              {
                "input": "fmt_log"
              },
              {
                "input": "fmt_res"
              },
              {
                "input": "fmt_seq"
              },
              {
                "input": "fmt_pdb"
              },
              {
                "input": "fmt_rsa"
              },
              {
                "input": "fmt_cif"
              },
              {
                "input": "fmt_xml"
              },
              {
                "input": "old_res"
              },
              {
                "input": "old_seq"
              },
              {
                "input": "old_pdb"
              },
              {
                "input": "old_rsa"
              },
              {
                "input": "old_nolog"
              },
              {
                "input": "output_name"
              },
              {
                "input": "diagnostic_name"
              }
            ],
            "common": [
              {
                "input": "source"
              },
              {
                "input": "join_models"
              },
              {
                "input": "fmt_json"
              },
              {
                "input": "depth"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Join model coordinates for one calculation. The example has two spatially separated models. Inspect atom areas and total for finite values when input models overlap. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "shifted-models.pdb"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "source"
                    },
                    "value": {
                      "class": "File",
                      "location": "shifted-models.pdb"
                    }
                  },
                  {
                    "ref": {
                      "input": "join_models"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "fmt_json"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "depth"
                    },
                    "value": "atom"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-join",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "join_models"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "join_models"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "report_file",
              "diagnostic_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "coordinates",
            "label": "Export coordinates annotated with surface areas",
            "doc": "Write the selected coordinate format. PDB uses the temperature-factor column for area. mmCIF adds FreeSASA fields. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Read one finite coordinate stream. The released container wrapper forwards these bytes through a pipe."
            },
            "inputs": [
              {
                "input": "source"
              },
              {
                "input": "fmt_pdb"
              },
              {
                "input": "lee"
              },
              {
                "input": "shrake"
              },
              {
                "input": "probe"
              },
              {
                "input": "resolution"
              },
              {
                "input": "threads"
              },
              {
                "input": "radii"
              },
              {
                "input": "config"
              },
              {
                "input": "occupancy"
              },
              {
                "input": "hetatm"
              },
              {
                "input": "hydrogen"
              },
              {
                "input": "unknown"
              },
              {
                "input": "cif"
              },
              {
                "input": "split_models"
              },
              {
                "input": "join_models"
              },
              {
                "input": "split_chains"
              },
              {
                "input": "groups"
              },
              {
                "input": "long_groups"
              },
              {
                "input": "selection"
              },
              {
                "input": "selection_two"
              },
              {
                "input": "depth"
              },
              {
                "input": "quiet"
              },
              {
                "input": "fmt_log"
              },
              {
                "input": "fmt_res"
              },
              {
                "input": "fmt_seq"
              },
              {
                "input": "fmt_rsa"
              },
              {
                "input": "fmt_cif"
              },
              {
                "input": "fmt_xml"
              },
              {
                "input": "fmt_json"
              },
              {
                "input": "old_res"
              },
              {
                "input": "old_seq"
              },
              {
                "input": "old_pdb"
              },
              {
                "input": "old_rsa"
              },
              {
                "input": "old_nolog"
              },
              {
                "input": "output_name"
              },
              {
                "input": "diagnostic_name"
              }
            ],
            "common": [
              {
                "input": "source"
              },
              {
                "input": "fmt_pdb"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Write the selected coordinate format. PDB uses the temperature-factor column for area. mmCIF adds FreeSASA fields. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "one.pdb"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "source"
                    },
                    "value": {
                      "class": "File",
                      "location": "one.pdb"
                    }
                  },
                  {
                    "ref": {
                      "input": "fmt_pdb"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "cif",
                "doc": "Add radii and areas to the mmCIF structure and write the updated data block.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "one.cif"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "source"
                    },
                    "value": {
                      "class": "File",
                      "location": "one.cif"
                    }
                  },
                  {
                    "ref": {
                      "input": "cif"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "fmt_cif"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-coordinates",
                "severity": "error",
                "assert": {
                  "op": "any",
                  "args": [
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "fmt_pdb"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "fmt_pdb"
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
                                "input": "old_pdb"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "old_pdb"
                              },
                              "value": true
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
                            "input": "fmt_cif"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "fmt_cif"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "report_file",
              "diagnostic_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "rsa",
            "label": "Write absolute and relative residue areas",
            "doc": "Use the RSA table for per-residue absolute area and relative percentage. Read the TOTAL row for the whole structure. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Read one finite coordinate stream. The released container wrapper forwards these bytes through a pipe."
            },
            "inputs": [
              {
                "input": "source"
              },
              {
                "input": "fmt_rsa"
              },
              {
                "input": "lee"
              },
              {
                "input": "shrake"
              },
              {
                "input": "probe"
              },
              {
                "input": "resolution"
              },
              {
                "input": "threads"
              },
              {
                "input": "radii"
              },
              {
                "input": "config"
              },
              {
                "input": "occupancy"
              },
              {
                "input": "hetatm"
              },
              {
                "input": "hydrogen"
              },
              {
                "input": "unknown"
              },
              {
                "input": "cif"
              },
              {
                "input": "split_models"
              },
              {
                "input": "join_models"
              },
              {
                "input": "split_chains"
              },
              {
                "input": "groups"
              },
              {
                "input": "long_groups"
              },
              {
                "input": "selection"
              },
              {
                "input": "selection_two"
              },
              {
                "input": "depth"
              },
              {
                "input": "quiet"
              },
              {
                "input": "fmt_log"
              },
              {
                "input": "fmt_res"
              },
              {
                "input": "fmt_seq"
              },
              {
                "input": "fmt_pdb"
              },
              {
                "input": "fmt_cif"
              },
              {
                "input": "fmt_xml"
              },
              {
                "input": "fmt_json"
              },
              {
                "input": "old_res"
              },
              {
                "input": "old_seq"
              },
              {
                "input": "old_pdb"
              },
              {
                "input": "old_rsa"
              },
              {
                "input": "old_nolog"
              },
              {
                "input": "output_name"
              },
              {
                "input": "diagnostic_name"
              }
            ],
            "common": [
              {
                "input": "source"
              },
              {
                "input": "fmt_rsa"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the RSA table for per-residue absolute area and relative percentage. Read the TOTAL row for the whole structure. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "two-chains.pdb"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "source"
                    },
                    "value": {
                      "class": "File",
                      "location": "two-chains.pdb"
                    }
                  },
                  {
                    "ref": {
                      "input": "fmt_rsa"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-rsa",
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
                            "input": "fmt_rsa"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "fmt_rsa"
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
                            "input": "old_rsa"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "old_rsa"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "report_file",
              "diagnostic_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "compatibility",
            "label": "Read output from an older command line",
            "doc": "Use this task when interpreting older FreeSASA flags. Read the current format descriptions for the equivalent outputs. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Read one finite coordinate stream. The released container wrapper forwards these bytes through a pipe."
            },
            "inputs": [
              {
                "input": "source"
              },
              {
                "input": "old_seq"
              },
              {
                "input": "lee"
              },
              {
                "input": "shrake"
              },
              {
                "input": "probe"
              },
              {
                "input": "resolution"
              },
              {
                "input": "threads"
              },
              {
                "input": "radii"
              },
              {
                "input": "config"
              },
              {
                "input": "occupancy"
              },
              {
                "input": "hetatm"
              },
              {
                "input": "hydrogen"
              },
              {
                "input": "unknown"
              },
              {
                "input": "cif"
              },
              {
                "input": "split_models"
              },
              {
                "input": "join_models"
              },
              {
                "input": "split_chains"
              },
              {
                "input": "groups"
              },
              {
                "input": "long_groups"
              },
              {
                "input": "selection"
              },
              {
                "input": "selection_two"
              },
              {
                "input": "depth"
              },
              {
                "input": "quiet"
              },
              {
                "input": "fmt_log"
              },
              {
                "input": "fmt_res"
              },
              {
                "input": "fmt_seq"
              },
              {
                "input": "fmt_pdb"
              },
              {
                "input": "fmt_rsa"
              },
              {
                "input": "fmt_cif"
              },
              {
                "input": "fmt_xml"
              },
              {
                "input": "fmt_json"
              },
              {
                "input": "old_res"
              },
              {
                "input": "old_pdb"
              },
              {
                "input": "old_rsa"
              },
              {
                "input": "old_nolog"
              },
              {
                "input": "output_name"
              },
              {
                "input": "diagnostic_name"
              }
            ],
            "common": [
              {
                "input": "source"
              },
              {
                "input": "old_seq"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use this task when interpreting older FreeSASA flags. Read the current format descriptions for the equivalent outputs. Read capture.stdout or the named surface report. Warnings go to capture.stderr or the requested diagnostic file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "two-chains.pdb"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "source"
                    },
                    "value": {
                      "class": "File",
                      "location": "two-chains.pdb"
                    }
                  },
                  {
                    "ref": {
                      "input": "old_seq"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "types",
                "doc": "Use the old residue-type report switch.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "two-chains.pdb"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "source"
                    },
                    "value": {
                      "class": "File",
                      "location": "two-chains.pdb"
                    }
                  },
                  {
                    "ref": {
                      "input": "old_res"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "pdb",
                "doc": "Use the old B-value export spelling.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "one.pdb"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "source"
                    },
                    "value": {
                      "class": "File",
                      "location": "one.pdb"
                    }
                  },
                  {
                    "ref": {
                      "input": "old_pdb"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "rsa",
                "doc": "Use the legacy RSA spelling.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "two-chains.pdb"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "source"
                    },
                    "value": {
                      "class": "File",
                      "location": "two-chains.pdb"
                    }
                  },
                  {
                    "ref": {
                      "input": "old_rsa"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "no-log",
                "doc": "The obsolete log switch still produces the default log and emits a warning.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "two-chains.pdb"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "source"
                    },
                    "value": {
                      "class": "File",
                      "location": "two-chains.pdb"
                    }
                  },
                  {
                    "ref": {
                      "input": "old_nolog"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-compatibility",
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
                            "input": "old_res"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "old_res"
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
                            "input": "old_seq"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "old_seq"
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
                            "input": "old_pdb"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "old_pdb"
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
                            "input": "old_rsa"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "old_rsa"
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
                            "input": "old_nolog"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "old_nolog"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
                  "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "report_file",
              "diagnostic_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The report goes to standard output by default and CWL retains it in capture.stdout. Supplying a report filename directs the native output to that file.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read capture.stderr for warnings and errors. Supplying a separate diagnostic filename redirects native diagnostics there. Check both locations for early failures.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "report_file",
            "label": "Named surface report",
            "doc": "Read the file at the exact supplied name. Its syntax follows the selected native format. Argument failure can leave a zero-byte file.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "count",
              "ref": {
                "input": "output_name"
              },
              "min": 1
            },
            "output": "report_file"
          },
          {
            "key": "diagnostic_file",
            "label": "Named diagnostic file",
            "doc": "Read the warnings or errors redirected by FreeSASA. With no diagnostic messages this file can be empty. Some library messages and early failures may still appear on stderr.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/src/main.cc",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/wrapper-03/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/binding-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/models-02/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/streams-01/result.json",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/source/upstream/doc/man/freesasa.1.in",
              "../../../../../../logs/bio/tools/freesasa/2.1.3-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "count",
              "ref": {
                "input": "diagnostic_name"
              },
              "min": 1
            },
            "output": "diagnostic_file"
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the declared native inputs, output destinations and tasks. The input contents and runtime filesystem are checked by FreeSASA."
        }
      },
      "stderr": "capture.stderr",
      "stdin": "$(inputs.source.path)",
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
