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
  "taffish:entryBasis": "Flye provides its Python command flye and the native flye-modules dispatcher with assemble, repeat, contigger and polisher. The release's TAFFISH queries and the native help paths are included. Bundled Minimap2 and Samtools are separate projects.",
  "taffish:app": {
    "repository": "https://github.com/taffish/flye",
    "name": "flye",
    "version": "2.9.6-r1",
    "command": "taf-flye"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a Flye task",
      "doc": "Read the package guide with --help or -h. Choose assembly for a fresh run or checkpoint, a polishing form for an existing target, or the matching native module for prepared intermediate files.",
      "baseCommand": [
        "taf-flye",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The packaged TAFFISH guide is printed to stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "The host-side help normally leaves stderr empty.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. All data inputs are named resources."
        },
        "stdout": {
          "role": "data",
          "doc": "The packaged TAFFISH guide is printed to stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The host-side help normally leaves stderr empty."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Both command streams and the stated job-relative products are accounted for.",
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
          "evidence": "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf"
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
            "#module-menu",
            "#help-assemble",
            "#help-repeat",
            "#help-contigger",
            "#help-polisher",
            "#assemble",
            "#polish-reads",
            "#polish-bam",
            "#module-assemble",
            "#module-repeat",
            "#module-contigger",
            "#module-polisher"
          ]
        },
        "aliases": [],
        "groups": [],
        "rules": [],
        "scenarios": [
          {
            "key": "show",
            "label": "Choose a Flye task",
            "doc": "Read the package guide with --help or -h. Choose assembly for a fresh run or checkpoint, a polishing form for an existing target, or the matching native module for prepared intermediate files.",
            "kind": "navigation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This query takes no input data."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the package guide with --help or -h. Choose assembly for a fresh run or checkpoint, a polishing form for an existing target, or the matching native module for prepared intermediate files.",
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
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/wrapper/wrapper---help/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The packaged TAFFISH guide is printed to stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/wrapper/wrapper---help/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The host-side help normally leaves stderr empty.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/wrapper/wrapper---help/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "This form describes its named tasks. Resource contents, permissions and staging require runtime verification."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#release",
      "class": "CommandLineTool",
      "label": "Identify the TAFFISH release",
      "doc": "Read the package identity using --version or -v. The native Flye build has a separate version query.",
      "baseCommand": [
        "taf-flye",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read flye, the packaging version 2.9.6-r1 and the repository identifier.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "The host version query normally leaves stderr empty.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. All data inputs are named resources."
        },
        "stdout": {
          "role": "data",
          "doc": "Read flye, the packaging version 2.9.6-r1 and the repository identifier."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The host version query normally leaves stderr empty."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Both command streams and the stated job-relative products are accounted for.",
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
          "evidence": "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf"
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
            "label": "Identify the TAFFISH release",
            "doc": "Read the package identity using --version or -v. The native Flye build has a separate version query.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This query takes no input data."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the package identity using --version or -v. The native Flye build has a separate version query.",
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
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/wrapper/wrapper---version/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read flye, the packaging version 2.9.6-r1 and the repository identifier.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/wrapper/wrapper---version/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The host version query normally leaves stderr empty.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/wrapper/wrapper---version/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "This form describes its named tasks. Resource contents, permissions and staging require runtime verification."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#preview",
      "class": "CommandLineTool",
      "label": "Preview the default launch command",
      "doc": "Print the backend command without starting Flye. For a manual preview of a native help query, append flye --help after --compile. The tagged wrapper's --compile branch retains a following literal --.",
      "baseCommand": [
        "taf-flye",
        "--compile"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The generated shell command includes the image and flye executable.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "An unavailable forced backend can report its error on stderr.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. All data inputs are named resources."
        },
        "stdout": {
          "role": "data",
          "doc": "The generated shell command includes the image and flye executable."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "An unavailable forced backend can report its error on stderr."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Both command streams and the stated job-relative products are accounted for.",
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
          "evidence": "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf"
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
            "label": "Preview the default launch command",
            "doc": "Print the backend command without starting Flye. For a manual preview of a native help query, append flye --help after --compile. The tagged wrapper's --compile branch retains a following literal --.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This query takes no input data."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the backend command without starting Flye. For a manual preview of a native help query, append flye --help after --compile. The tagged wrapper's --compile branch retains a following literal --.",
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
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/wrapper/docker-default/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The generated shell command includes the image and flye executable.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/wrapper/docker-default/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "An unavailable forced backend can report its error on stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/wrapper/docker-default/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "This form describes its named tasks. Resource contents, permissions and staging require runtime verification."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#native-help",
      "class": "CommandLineTool",
      "label": "Read the upstream Flye help",
      "doc": "Use the explicit program with --help or -h to see its read modes, main options and polishing usage. A bare invocation lacks required arguments.",
      "baseCommand": [
        "taf-flye",
        "flye",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The full upstream options and usage text are printed to stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "The help query normally leaves stderr empty.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. All data inputs are named resources."
        },
        "stdout": {
          "role": "data",
          "doc": "The full upstream options and usage text are printed to stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The help query normally leaves stderr empty."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Both command streams and the stated job-relative products are accounted for.",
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
          "evidence": "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf"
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
            "label": "Read the upstream Flye help",
            "doc": "Use the explicit program with --help or -h to see its read modes, main options and polishing usage. A bare invocation lacks required arguments.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This query takes no input data."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the explicit program with --help or -h to see its read modes, main options and polishing usage. A bare invocation lacks required arguments.",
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
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/arm64/flye---help/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The full upstream options and usage text are printed to stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/arm64/flye---help/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The help query normally leaves stderr empty.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/arm64/flye---help/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "This form describes its named tasks. Resource contents, permissions and staging require runtime verification."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#native-version",
      "class": "CommandLineTool",
      "label": "Identify the upstream build",
      "doc": "Select flye --version or flye -v to query the installed upstream executable.",
      "baseCommand": [
        "taf-flye",
        "flye",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read 2.9.6-b1802 on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "The version query normally leaves stderr empty.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. All data inputs are named resources."
        },
        "stdout": {
          "role": "data",
          "doc": "Read 2.9.6-b1802 on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The version query normally leaves stderr empty."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Both command streams and the stated job-relative products are accounted for.",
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
          "evidence": "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf"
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
            "label": "Identify the upstream build",
            "doc": "Select flye --version or flye -v to query the installed upstream executable.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This query takes no input data."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select flye --version or flye -v to query the installed upstream executable.",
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
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/arm64/flye---version/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read 2.9.6-b1802 on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/arm64/flye---version/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The version query normally leaves stderr empty.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/arm64/flye---version/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "This form describes its named tasks. Resource contents, permissions and staging require runtime verification."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#module-menu",
      "class": "CommandLineTool",
      "label": "List Flye's native modules",
      "doc": "With no module name the dispatcher writes its four choices and returns 1. To request a successful module help query choose its short -h form.",
      "baseCommand": [
        "taf-flye",
        "flye-modules"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The dispatcher leaves stdout empty.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Read the module names on stderr. The bare dispatcher returns status 1.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. All data inputs are named resources."
        },
        "stdout": {
          "role": "diagnostic",
          "doc": "The dispatcher leaves stdout empty."
        },
        "stderr": {
          "role": "data",
          "doc": "Read the module names on stderr. The bare dispatcher returns status 1."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Both command streams and the stated job-relative products are accounted for.",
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
          "evidence": "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf"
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
            "label": "List Flye's native modules",
            "doc": "With no module name the dispatcher writes its four choices and returns 1. To request a successful module help query choose its short -h form.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This query takes no input data."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "With no module name the dispatcher writes its four choices and returns 1. To request a successful module help query choose its short -h form.",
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
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/arm64/dispatch-bare/stderr"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The dispatcher leaves stdout empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/arm64/dispatch-bare/stderr"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read the module names on stderr. The bare dispatcher returns status 1.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/arm64/dispatch-bare/stderr"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "This form describes its named tasks. Resource contents, permissions and staging require runtime verification."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#help-assemble",
      "class": "CommandLineTool",
      "label": "Read the native assemble help",
      "doc": "Use the short -h after the module name. With no other operands, the unrecognized --help spelling prints a diagnostic and exits 1.",
      "baseCommand": [
        "taf-flye",
        "flye-modules",
        "assemble",
        "-h"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The short help query leaves stdout empty.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Read the module's required and optional arguments on stderr. The short query exits zero.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. All data inputs are named resources."
        },
        "stdout": {
          "role": "diagnostic",
          "doc": "The short help query leaves stdout empty."
        },
        "stderr": {
          "role": "data",
          "doc": "Read the module's required and optional arguments on stderr. The short query exits zero."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Both command streams and the stated job-relative products are accounted for.",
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
          "evidence": "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf"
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
            "label": "Read the native assemble help",
            "doc": "Use the short -h after the module name. With no other operands, the unrecognized --help spelling prints a diagnostic and exits 1.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This query takes no input data."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the short -h after the module name. With no other operands, the unrecognized --help spelling prints a diagnostic and exits 1.",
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
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/arm64/assemble-help/stderr"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The short help query leaves stdout empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/arm64/assemble-help/stderr"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read the module's required and optional arguments on stderr. The short query exits zero.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/arm64/assemble-help/stderr"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "This form describes its named tasks. Resource contents, permissions and staging require runtime verification."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#help-repeat",
      "class": "CommandLineTool",
      "label": "Read the native repeat help",
      "doc": "Use the short -h after the module name. With no other operands, the unrecognized --help spelling prints a diagnostic and exits 1.",
      "baseCommand": [
        "taf-flye",
        "flye-modules",
        "repeat",
        "-h"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The short help query leaves stdout empty.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Read the module's required and optional arguments on stderr. The short query exits zero.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. All data inputs are named resources."
        },
        "stdout": {
          "role": "diagnostic",
          "doc": "The short help query leaves stdout empty."
        },
        "stderr": {
          "role": "data",
          "doc": "Read the module's required and optional arguments on stderr. The short query exits zero."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Both command streams and the stated job-relative products are accounted for.",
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
          "evidence": "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf"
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
            "label": "Read the native repeat help",
            "doc": "Use the short -h after the module name. With no other operands, the unrecognized --help spelling prints a diagnostic and exits 1.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This query takes no input data."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the short -h after the module name. With no other operands, the unrecognized --help spelling prints a diagnostic and exits 1.",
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
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/arm64/repeat-help/stderr"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The short help query leaves stdout empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/arm64/repeat-help/stderr"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read the module's required and optional arguments on stderr. The short query exits zero.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/arm64/repeat-help/stderr"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "This form describes its named tasks. Resource contents, permissions and staging require runtime verification."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#help-contigger",
      "class": "CommandLineTool",
      "label": "Read the native contigger help",
      "doc": "Use the short -h after the module name. With no other operands, the unrecognized --help spelling prints a diagnostic and exits 1.",
      "baseCommand": [
        "taf-flye",
        "flye-modules",
        "contigger",
        "-h"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The short help query leaves stdout empty.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Read the module's required and optional arguments on stderr. The short query exits zero.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. All data inputs are named resources."
        },
        "stdout": {
          "role": "diagnostic",
          "doc": "The short help query leaves stdout empty."
        },
        "stderr": {
          "role": "data",
          "doc": "Read the module's required and optional arguments on stderr. The short query exits zero."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Both command streams and the stated job-relative products are accounted for.",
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
          "evidence": "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf"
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
            "label": "Read the native contigger help",
            "doc": "Use the short -h after the module name. With no other operands, the unrecognized --help spelling prints a diagnostic and exits 1.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This query takes no input data."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the short -h after the module name. With no other operands, the unrecognized --help spelling prints a diagnostic and exits 1.",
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
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/arm64/contigger-help/stderr"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The short help query leaves stdout empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/arm64/contigger-help/stderr"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read the module's required and optional arguments on stderr. The short query exits zero.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/arm64/contigger-help/stderr"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "This form describes its named tasks. Resource contents, permissions and staging require runtime verification."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#help-polisher",
      "class": "CommandLineTool",
      "label": "Read the native polisher help",
      "doc": "Use the short -h after the module name. With no other operands, the unrecognized --help spelling prints a diagnostic and exits 1.",
      "baseCommand": [
        "taf-flye",
        "flye-modules",
        "polisher",
        "-h"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The short help query leaves stdout empty.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Read the module's required and optional arguments on stderr. The short query exits zero.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. All data inputs are named resources."
        },
        "stdout": {
          "role": "diagnostic",
          "doc": "The short help query leaves stdout empty."
        },
        "stderr": {
          "role": "data",
          "doc": "Read the module's required and optional arguments on stderr. The short query exits zero."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Both command streams and the stated job-relative products are accounted for.",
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
          "evidence": "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf"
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
            "label": "Read the native polisher help",
            "doc": "Use the short -h after the module name. With no other operands, the unrecognized --help spelling prints a diagnostic and exits 1.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This query takes no input data."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the short -h after the module name. With no other operands, the unrecognized --help spelling prints a diagnostic and exits 1.",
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
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/arm64/polisher-help/stderr"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The short help query leaves stdout empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/arm64/polisher-help/stderr"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read the module's required and optional arguments on stderr. The short query exits zero.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/arm64/polisher-help/stderr"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "This form describes its named tasks. Resource contents, permissions and staging require runtime verification."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#assemble",
      "class": "CommandLineTool",
      "label": "Assemble or resume long-read files",
      "doc": "Choose one read technology and an output directory. Start from scratch, stop at a stage, or resume a writable compatible directory. A fresh CWL job needs its prior-run directory made available explicitly for resume. Use a polishing entry when the primary input is an existing target.",
      "baseCommand": [
        "taf-flye",
        "flye"
      ],
      "inputs": [
        {
          "id": "pacbio_raw",
          "label": "PacBio CLR reads",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--pacbio-raw",
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Interpret the input as uncorrected PacBio CLR reads.\nValue: An ordered list of one or more FASTA or FASTQ files (.fa, .fasta, .fq or .fastq), optionally gzip compressed. Each is a separate command argument.\nIf omitted: Choose one matching input mode. An omitted selector supplies no files.\nConditions: Choose one input technology for the call. Use paths without spaces or commas. All files must be readable in the container.\nExample: Select tiles-a.fq.gz and tiles-b.fq.gz in that order.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pacbio-raw"
          }
        },
        {
          "id": "pacbio_corr",
          "label": "Corrected PacBio reads",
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
            "prefix": "--pacbio-corr",
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Interpret the input as PacBio reads corrected before this run.\nValue: An ordered list of one or more FASTA or FASTQ files (.fa, .fasta, .fq or .fastq), optionally gzip compressed. Each is a separate command argument.\nIf omitted: Choose one matching input mode. An omitted selector supplies no files.\nConditions: Choose one input technology for the call. Use paths without spaces or commas. All files must be readable in the container.\nExample: Select tiles-a.fq.gz and tiles-b.fq.gz in that order.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pacbio-corr"
          }
        },
        {
          "id": "pacbio_hifi",
          "label": "PacBio HiFi reads",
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
            "prefix": "--pacbio-hifi",
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Interpret the input as PacBio high-fidelity reads.\nValue: An ordered list of one or more FASTA or FASTQ files (.fa, .fasta, .fq or .fastq), optionally gzip compressed. Each is a separate command argument.\nIf omitted: Choose one matching input mode. An omitted selector supplies no files.\nConditions: Choose one input technology for the call. Use paths without spaces or commas. All files must be readable in the container.\nExample: Select tiles-a.fq.gz and tiles-b.fq.gz in that order.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pacbio-hifi"
          }
        },
        {
          "id": "nano_raw",
          "label": "Raw ONT reads",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--nano-raw",
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Interpret the input as older, higher-error Oxford Nanopore reads.\nValue: An ordered list of one or more FASTA or FASTQ files (.fa, .fasta, .fq or .fastq), optionally gzip compressed. Each is a separate command argument.\nIf omitted: Choose one matching input mode. An omitted selector supplies no files.\nConditions: Choose one input technology for the call. Use paths without spaces or commas. All files must be readable in the container.\nExample: Select tiles-a.fq.gz and tiles-b.fq.gz in that order.",
          "taffish:cli": {
            "origin": "local",
            "long": "--nano-raw"
          }
        },
        {
          "id": "nano_corr",
          "label": "Corrected ONT reads",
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
            "prefix": "--nano-corr",
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Interpret the input as Oxford Nanopore reads corrected before this run.\nValue: An ordered list of one or more FASTA or FASTQ files (.fa, .fasta, .fq or .fastq), optionally gzip compressed. Each is a separate command argument.\nIf omitted: Choose one matching input mode. An omitted selector supplies no files.\nConditions: Choose one input technology for the call. Use paths without spaces or commas. All files must be readable in the container.\nExample: Select tiles-a.fq.gz and tiles-b.fq.gz in that order.",
          "taffish:cli": {
            "origin": "local",
            "long": "--nano-corr"
          }
        },
        {
          "id": "nano_hq",
          "label": "High-quality ONT reads",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 6,
            "prefix": "--nano-hq",
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Interpret the input as high-quality Oxford Nanopore reads.\nValue: An ordered list of one or more FASTA or FASTQ files (.fa, .fasta, .fq or .fastq), optionally gzip compressed. Each is a separate command argument.\nIf omitted: Choose one matching input mode. An omitted selector supplies no files.\nConditions: Choose one input technology for the call. Use paths without spaces or commas. All files must be readable in the container.\nExample: Select tiles-a.fq.gz and tiles-b.fq.gz in that order.",
          "taffish:cli": {
            "origin": "local",
            "long": "--nano-hq"
          }
        },
        {
          "id": "subassemblies",
          "label": "Previously assembled sequences",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 7,
            "prefix": "--subassemblies",
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Interpret the input as preassembled high-quality contigs in the deprecated compatibility mode.\nValue: An ordered list of one or more FASTA or FASTQ files (.fa, .fasta, .fq or .fastq), optionally gzip compressed. Each is a separate command argument.\nIf omitted: Choose one matching input mode. An omitted selector supplies no files.\nConditions: Choose one input technology for the call. Use paths without spaces or commas. All files must be readable in the container.\nExample: Select tiles-a.fq.gz and tiles-b.fq.gz in that order.",
          "taffish:cli": {
            "origin": "local",
            "long": "--subassemblies"
          }
        },
        {
          "id": "out_dir",
          "label": "Writable result directory",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 12,
            "prefix": "--out-dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Keep this invocation's files together and give subsequent commands a checkpoint location.\nValue: One writable directory path. Flye creates the last component when its parent already exists.\nIf omitted: Supply the output directory for every run.\nConditions: Use a fresh relative name for CWL collection. Reusing a directory appends flye.log and may replace existing result files. Resuming needs the existing stage files.\nExample: Use results in a fresh job directory.",
          "taffish:cli": {
            "origin": "local",
            "long": "--out-dir",
            "short": "-o"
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
            "position": 15,
            "prefix": "--threads"
          },
          "doc": "Purpose: Set the number of workers for the stages which support parallel work.\nValue: Integer from 1 through 128.\nIf omitted: Flye requests one thread.\nConditions: During assembly --deterministic forces one worker for the initial disjointig stage.\nExample: Pass --threads 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--threads",
            "short": "-t"
          }
        },
        {
          "id": "iterations",
          "label": "Polishing iterations",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "--iterations"
          },
          "doc": "Purpose: Set the number of polishing passes after the contigger stage.\nValue: An integer count of passes.\nIf omitted: Flye uses one pass.\nConditions: Zero skips the polishing stage. A polishing checkpoint then does not exist.\nExample: Pass --iterations 0 to finalize without polishing.",
          "taffish:cli": {
            "origin": "local",
            "long": "--iterations",
            "short": "-i"
          }
        },
        {
          "id": "debug",
          "label": "Detailed terminal diagnostics",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "--debug"
          },
          "doc": "Purpose: Include debug-level messages on stderr. The named log already contains detailed messages.\nValue: A switch with no value.\nIf omitted: The terminal receives ordinary progress and errors.\nConditions: The output directory must be writable for flye.log.\nExample: Enable --debug.",
          "taffish:cli": {
            "origin": "local",
            "long": "--debug"
          }
        },
        {
          "id": "genome_size",
          "label": "Estimated genome length",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "--genome-size",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Use a size estimate to report coverage and, when requested, choose a subset for initial assembly.\nValue: Number of bases as digits or a decimal mantissa and scale such as 48k. The packaged converter uses powers of 1000.\nIf omitted: Flye configures from the supplied reads without an explicit size estimate.\nConditions: A nonzero --asm-coverage needs an estimate. Use a positive size for coverage calculations.\nExample: Pass --genome-size 48k for the 48,000-base artificial fixture.",
          "taffish:cli": {
            "origin": "local",
            "long": "--genome-size",
            "short": "-g"
          }
        },
        {
          "id": "min_overlap",
          "label": "Minimum read overlap",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "--min-overlap"
          },
          "doc": "Purpose: Set the overlap threshold used to configure the assembly stages.\nValue: An integer number of bases from 1000 through 10000.\nIf omitted: Flye rounds the read N90 to a multiple of 1000 and clamps it to the mode's limits.\nConditions: At least one input read must be strictly longer than the applicable lower threshold.\nExample: Pass --min-overlap 6000.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-overlap",
            "short": "-m"
          }
        },
        {
          "id": "asm_coverage",
          "label": "Coverage budget for initial assembly",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--asm-coverage"
          },
          "doc": "Purpose: Use only the longest reads up to the requested coverage for the initial disjointig stage.\nValue: Integer coverage in multiples of the estimated genome length.\nIf omitted: Flye does not request downsampling.\nConditions: A nonzero request needs --genome-size and conflicts with --meta. Zero requests no limit. A request at or above estimated coverage does not downsample.\nExample: Pass --asm-coverage 20 with --genome-size 48k.",
          "taffish:cli": {
            "origin": "local",
            "long": "--asm-coverage"
          }
        },
        {
          "id": "read_error",
          "label": "Read error fraction",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "--read-error"
          },
          "doc": "Purpose: Override the overlap divergence settings used in the initial and repeat-graph stages.\nValue: Decimal fraction; 0.01 denotes one percent.\nIf omitted: Use the selected technology's configuration.\nConditions: A nonzero effective override conflicts with raw modes. Values above 1 are rejected. Zero has no override effect. A nonzero --read-error takes precedence over --hifi-error.\nExample: Pass --read-error 0.01 with --pacbio-hifi.",
          "taffish:cli": {
            "origin": "local",
            "long": "--read-error"
          }
        },
        {
          "id": "hifi_error",
          "label": "Legacy error fraction",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "--hifi-error"
          },
          "doc": "Purpose: Supply the deprecated fallback for --read-error.\nValue: Decimal fraction; 0.01 denotes one percent.\nIf omitted: No legacy override is supplied.\nConditions: A nonzero effective override conflicts with raw modes. Values above 1 are rejected. Zero has no override effect. A nonzero --read-error takes precedence over --hifi-error.\nExample: Pass --hifi-error 0.01 with --pacbio-hifi.",
          "taffish:cli": {
            "origin": "local",
            "long": "--hifi-error"
          }
        },
        {
          "id": "extra_params",
          "label": "Additional configuration settings",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "--extra-params",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Override named settings in the native assembly and repeat-graph configuration.\nValue: One comma-separated string of name=value assignments from this build's configuration.\nIf omitted: Flye starts with the settings for the selected read mode.\nConditions: Use names supported by this version. The frontend may append settings for other selected flags.\nExample: Pass --extra-params low_cutoff_warning=0.",
          "taffish:cli": {
            "origin": "local",
            "long": "--extra-params"
          }
        },
        {
          "id": "meta",
          "label": "Uneven coverage",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--meta"
          },
          "doc": "Purpose: Use the assembly and graph settings for uneven input coverage.\nValue: A switch with no argument.\nIf omitted: The regular coverage mode applies.\nConditions: A nonzero --asm-coverage conflicts with this mode.\nExample: Enable --meta.",
          "taffish:cli": {
            "origin": "local",
            "long": "--meta"
          }
        },
        {
          "id": "keep_haplotypes",
          "label": "Keep alternative haplotypes",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--keep-haplotypes"
          },
          "doc": "Purpose: Reduce duplicate filtering and ask repeat-graph processing to retain alternative haplotypes.\nValue: A switch with no argument.\nIf omitted: Flye applies its standard collapse settings.\nConditions: Resulting alternatives depend on the input.\nExample: Enable --keep-haplotypes.",
          "taffish:cli": {
            "origin": "local",
            "long": "--keep-haplotypes"
          }
        },
        {
          "id": "no_alt_contigs",
          "label": "Remove alternative contigs",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "--no-alt-contigs"
          },
          "doc": "Purpose: Append the setting to remove alternate graph edges from the output.\nValue: A switch with no argument.\nIf omitted: Flye keeps the selected mode's native behavior for alternate edges.\nConditions: The number of reported contigs depends on the resolved graph.\nExample: Enable --no-alt-contigs.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-alt-contigs"
          }
        },
        {
          "id": "scaffold",
          "label": "Use graph links for scaffolding",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "--scaffold"
          },
          "doc": "Purpose: Use available graph links to connect contigs in the final assembly.\nValue: A switch with no argument.\nIf omitted: Final output contains the unscaffolded contigs.\nConditions: With no suitable links, output can be identical.\nExample: Enable --scaffold.",
          "taffish:cli": {
            "origin": "local",
            "long": "--scaffold"
          }
        },
        {
          "id": "deterministic",
          "label": "Single-thread initial assembly",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "--deterministic"
          },
          "doc": "Purpose: Force one worker for the disjointig assembly stage.\nValue: A switch with no argument.\nIf omitted: The initial stage uses the requested thread count.\nConditions: Later stages keep their own thread settings.\nExample: Enable --deterministic.",
          "taffish:cli": {
            "origin": "local",
            "long": "--deterministic"
          }
        },
        {
          "id": "trestle",
          "label": "Legacy Trestle switch",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 29,
            "prefix": "--trestle"
          },
          "doc": "Purpose: Print the deprecation warning for the retired Trestle mode.\nValue: A switch with no argument.\nIf omitted: Flye prints no Trestle warning.\nConditions: The pipeline in this release schedules no Trestle stage.\nExample: Enable --trestle.",
          "taffish:cli": {
            "origin": "local",
            "long": "--trestle"
          }
        },
        {
          "id": "plasmids",
          "label": "Legacy compatibility switch",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--plasmids"
          },
          "doc": "Purpose: Print the warning that the old plasmids mode is no longer available.\nValue: A switch with no argument.\nIf omitted: Flye prints no warning for this flag.\nConditions: This retained switch schedules no extra stage.\nExample: Enable --plasmids.",
          "taffish:cli": {
            "origin": "local",
            "long": "--plasmids"
          }
        },
        {
          "id": "resume",
          "label": "Resume recorded stage",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 31,
            "prefix": "--resume"
          },
          "doc": "Purpose: Read the previous params.json and resume at the recorded stage.\nValue: A switch with no argument.\nIf omitted: Flye starts at configuration unless --resume-from supplies a stage.\nConditions: Supply the existing writable output directory and compatible intermediate files. An explicit --resume-from takes precedence.\nExample: Enable --resume.",
          "taffish:cli": {
            "origin": "local",
            "long": "--resume"
          }
        },
        {
          "id": "resume_from",
          "label": "Restart at a named stage",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "configure",
                "assembly",
                "consensus",
                "repeat",
                "contigger",
                "polishing",
                "finalize"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "--resume-from"
          },
          "doc": "Purpose: Begin at this stage using the existing checkpoint and preceding outputs.\nValue: Choose configure, assembly, consensus, repeat, contigger, polishing or finalize.\nIf omitted: Use the stage recorded by --resume, or start a fresh run.\nConditions: Only scheduled stages are valid. Subassemblies skip consensus; zero assembly polishing passes omit polishing. The release checks the preceding stage's files on restart, including final outputs when explicitly restarting at configure.\nExample: Pass --resume-from assembly after stopping at configure.",
          "taffish:cli": {
            "origin": "local",
            "long": "--resume-from"
          }
        },
        {
          "id": "stop_after",
          "label": "Stop after a stage",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "configure",
                "assembly",
                "consensus",
                "repeat",
                "contigger",
                "polishing",
                "finalize"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 34,
            "prefix": "--stop-after"
          },
          "doc": "Purpose: Stop cleanly after this stage and save the next stage in params.json when one exists.\nValue: Choose configure, assembly, consensus, repeat, contigger, polishing or finalize.\nIf omitted: Continue through finalization.\nConditions: Only scheduled stages are valid. Subassemblies skip consensus; zero assembly polishing passes omit polishing. The release checks the preceding stage's files on restart, including final outputs when explicitly restarting at configure.\nExample: Pass --stop-after configure.",
          "taffish:cli": {
            "origin": "local",
            "long": "--stop-after"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The primary products are files in the chosen output directory. The tested jobs left stdout empty.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Follow progress, warnings and errors here. The directory also contains flye.log.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "result_directory",
          "type": "Directory",
          "label": "Flye result directory",
          "doc": "The selected directory including the stage files and reports actually produced. A job-relative directory name is needed for CWL output collection.",
          "outputBinding": {
            "glob": "$(inputs.out_dir)"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. All data inputs are named resources."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The primary products are files in the chosen output directory. The tested jobs left stdout empty."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Follow progress, warnings and errors here. The directory also contains flye.log."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "All options of this task and its returned job-relative directory were checked against the fixed program. Outputs vary by stage and input."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf"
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
            "key": "technology",
            "label": "Input technology",
            "inputs": [
              {
                "input": "pacbio_raw"
              },
              {
                "input": "pacbio_corr"
              },
              {
                "input": "pacbio_hifi"
              },
              {
                "input": "nano_raw"
              },
              {
                "input": "nano_corr"
              },
              {
                "input": "nano_hq"
              },
              {
                "input": "subassemblies"
              }
            ]
          },
          {
            "key": "paths",
            "label": "Target and result directory",
            "inputs": [
              {
                "input": "out_dir"
              }
            ]
          },
          {
            "key": "stages",
            "label": "Checkpoints and logging",
            "inputs": [
              {
                "input": "debug"
              },
              {
                "input": "resume"
              },
              {
                "input": "resume_from"
              },
              {
                "input": "stop_after"
              }
            ]
          },
          {
            "key": "settings",
            "label": "Processing settings",
            "inputs": [
              {
                "input": "threads"
              },
              {
                "input": "iterations"
              },
              {
                "input": "genome_size"
              },
              {
                "input": "min_overlap"
              },
              {
                "input": "asm_coverage"
              },
              {
                "input": "read_error"
              },
              {
                "input": "hifi_error"
              },
              {
                "input": "extra_params"
              },
              {
                "input": "meta"
              },
              {
                "input": "keep_haplotypes"
              },
              {
                "input": "no_alt_contigs"
              },
              {
                "input": "scaffold"
              },
              {
                "input": "deterministic"
              },
              {
                "input": "trestle"
              },
              {
                "input": "plasmids"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "choose-input",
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
                        "input": "pacbio_raw"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "pacbio_raw"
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
                        "input": "pacbio_corr"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "pacbio_corr"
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
                        "input": "pacbio_hifi"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "pacbio_hifi"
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
                        "input": "nano_raw"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "nano_raw"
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
                        "input": "nano_corr"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "nano_corr"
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
                        "input": "nano_hq"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "nano_hq"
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
                        "input": "subassemblies"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "subassemblies"
                      },
                      "min": 1
                    }
                  ]
                }
              ]
            },
            "doc": "Select a technology with at least one input file.",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/main.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/configurator.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/py_cfg.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/bytes2human.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/polishing/polish.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/sam_parser.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-02/result.json"
            ]
          },
          {
            "key": "single-technology",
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
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "pacbio_raw"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "pacbio_raw"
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
                              "input": "pacbio_corr"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "pacbio_corr"
                            },
                            "min": 1
                          }
                        ]
                      }
                    ]
                  },
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "pacbio_raw"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "pacbio_raw"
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
                              "input": "pacbio_hifi"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "pacbio_hifi"
                            },
                            "min": 1
                          }
                        ]
                      }
                    ]
                  },
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "pacbio_raw"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "pacbio_raw"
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
                              "input": "nano_raw"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "nano_raw"
                            },
                            "min": 1
                          }
                        ]
                      }
                    ]
                  },
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "pacbio_raw"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "pacbio_raw"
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
                              "input": "nano_corr"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "nano_corr"
                            },
                            "min": 1
                          }
                        ]
                      }
                    ]
                  },
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "pacbio_raw"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "pacbio_raw"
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
                              "input": "nano_hq"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "nano_hq"
                            },
                            "min": 1
                          }
                        ]
                      }
                    ]
                  },
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "pacbio_raw"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "pacbio_raw"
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
                              "input": "subassemblies"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "subassemblies"
                            },
                            "min": 1
                          }
                        ]
                      }
                    ]
                  },
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "pacbio_corr"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "pacbio_corr"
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
                              "input": "pacbio_hifi"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "pacbio_hifi"
                            },
                            "min": 1
                          }
                        ]
                      }
                    ]
                  },
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "pacbio_corr"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "pacbio_corr"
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
                              "input": "nano_raw"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "nano_raw"
                            },
                            "min": 1
                          }
                        ]
                      }
                    ]
                  },
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "pacbio_corr"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "pacbio_corr"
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
                              "input": "nano_corr"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "nano_corr"
                            },
                            "min": 1
                          }
                        ]
                      }
                    ]
                  },
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "pacbio_corr"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "pacbio_corr"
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
                              "input": "nano_hq"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "nano_hq"
                            },
                            "min": 1
                          }
                        ]
                      }
                    ]
                  },
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "pacbio_corr"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "pacbio_corr"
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
                              "input": "subassemblies"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "subassemblies"
                            },
                            "min": 1
                          }
                        ]
                      }
                    ]
                  },
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "pacbio_hifi"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "pacbio_hifi"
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
                              "input": "nano_raw"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "nano_raw"
                            },
                            "min": 1
                          }
                        ]
                      }
                    ]
                  },
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "pacbio_hifi"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "pacbio_hifi"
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
                              "input": "nano_corr"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "nano_corr"
                            },
                            "min": 1
                          }
                        ]
                      }
                    ]
                  },
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "pacbio_hifi"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "pacbio_hifi"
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
                              "input": "nano_hq"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "nano_hq"
                            },
                            "min": 1
                          }
                        ]
                      }
                    ]
                  },
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "pacbio_hifi"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "pacbio_hifi"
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
                              "input": "subassemblies"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "subassemblies"
                            },
                            "min": 1
                          }
                        ]
                      }
                    ]
                  },
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "nano_raw"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "nano_raw"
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
                              "input": "nano_corr"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "nano_corr"
                            },
                            "min": 1
                          }
                        ]
                      }
                    ]
                  },
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "nano_raw"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "nano_raw"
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
                              "input": "nano_hq"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "nano_hq"
                            },
                            "min": 1
                          }
                        ]
                      }
                    ]
                  },
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "nano_raw"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "nano_raw"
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
                              "input": "subassemblies"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "subassemblies"
                            },
                            "min": 1
                          }
                        ]
                      }
                    ]
                  },
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "nano_corr"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "nano_corr"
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
                              "input": "nano_hq"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "nano_hq"
                            },
                            "min": 1
                          }
                        ]
                      }
                    ]
                  },
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "nano_corr"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "nano_corr"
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
                              "input": "subassemblies"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "subassemblies"
                            },
                            "min": 1
                          }
                        ]
                      }
                    ]
                  },
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "nano_hq"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "nano_hq"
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
                              "input": "subassemblies"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "subassemblies"
                            },
                            "min": 1
                          }
                        ]
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "Use one technology selector for the invocation.",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/main.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/configurator.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/py_cfg.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/bytes2human.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/polishing/polish.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/sam_parser.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-02/result.json"
            ]
          },
          {
            "key": "threads-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "threads"
                  },
                  "value": 1
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "threads"
                  },
                  "value": 128
                }
              ]
            },
            "doc": "Use a value in the supported range for this invocation.",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/main.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/configurator.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/py_cfg.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/bytes2human.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/polishing/polish.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/sam_parser.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "threads"
              }
            }
          },
          {
            "key": "iterations-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "iterations"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "iterations"
                  },
                  "value": 10
                }
              ]
            },
            "doc": "Use a value in the supported range for this invocation.",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/main.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/configurator.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/py_cfg.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/bytes2human.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/polishing/polish.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/sam_parser.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "iterations"
              }
            }
          },
          {
            "key": "min_overlap-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "min_overlap"
                  },
                  "value": 1000
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "min_overlap"
                  },
                  "value": 10000
                }
              ]
            },
            "doc": "Use a value in the supported range for this invocation.",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/main.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/configurator.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/py_cfg.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/bytes2human.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/polishing/polish.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/sam_parser.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "min_overlap"
              }
            }
          },
          {
            "key": "coverage-estimate",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "genome_size"
              }
            },
            "doc": "Supply the size estimate with a nonzero assembly coverage budget.",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/main.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/configurator.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/py_cfg.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/bytes2human.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/polishing/polish.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/sam_parser.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-02/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "asm_coverage"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "asm_coverage"
                  },
                  "value": 0
                }
              ]
            }
          },
          {
            "key": "coverage-mode",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "emitted",
                "ref": {
                  "input": "meta"
                }
              }
            },
            "doc": "Uneven coverage and a nonzero assembly coverage budget cannot be combined.",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/main.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/configurator.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/py_cfg.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/bytes2human.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/polishing/polish.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/sam_parser.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-02/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "asm_coverage"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "asm_coverage"
                  },
                  "value": 0
                }
              ]
            }
          },
          {
            "key": "error-mode",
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
                          "input": "pacbio_raw"
                        }
                      },
                      {
                        "op": "count",
                        "ref": {
                          "input": "pacbio_raw"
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
                          "input": "nano_raw"
                        }
                      },
                      {
                        "op": "count",
                        "ref": {
                          "input": "nano_raw"
                        },
                        "min": 1
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "The effective nonzero error override requires a non-raw mode.",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/main.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/configurator.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/py_cfg.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/bytes2human.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/polishing/polish.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/sam_parser.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-02/result.json"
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
                        "input": "read_error"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "read_error"
                      },
                      "value": 0
                    }
                  ]
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "read_error"
                            }
                          },
                          {
                            "op": "ne",
                            "ref": {
                              "input": "read_error"
                            },
                            "value": 0
                          }
                        ]
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "hifi_error"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "hifi_error"
                          },
                          "value": 0
                        }
                      ]
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "error-fraction",
            "severity": "error",
            "assert": {
              "op": "le",
              "ref": {
                "input": "read_error"
              },
              "value": 1
            },
            "doc": "An effective error fraction is at most one.",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/main.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/configurator.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/py_cfg.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/bytes2human.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/polishing/polish.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/sam_parser.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-02/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "read_error"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "read_error"
                  },
                  "value": 0
                }
              ]
            }
          },
          {
            "key": "legacy-error-fraction",
            "severity": "error",
            "assert": {
              "op": "le",
              "ref": {
                "input": "hifi_error"
              },
              "value": 1
            },
            "doc": "When it supplies the effective error fraction the legacy field is at most one.",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/main.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/configurator.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/py_cfg.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/bytes2human.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/polishing/polish.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/sam_parser.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-02/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "read_error"
                        }
                      },
                      {
                        "op": "ne",
                        "ref": {
                          "input": "read_error"
                        },
                        "value": 0
                      }
                    ]
                  }
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "hifi_error"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "hifi_error"
                      },
                      "value": 0
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "stop_after-consensus",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "eq",
                "ref": {
                  "input": "stop_after"
                },
                "value": "consensus"
              }
            },
            "doc": "Subassembly input has no consensus stage.",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/main.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/configurator.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/py_cfg.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/bytes2human.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/polishing/polish.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/sam_parser.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-02/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "subassemblies"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "subassemblies"
                      },
                      "min": 1
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "stop_after"
                  }
                }
              ]
            }
          },
          {
            "key": "stop_after-polishing",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "eq",
                "ref": {
                  "input": "stop_after"
                },
                "value": "polishing"
              }
            },
            "doc": "An assembly with zero polishing passes has no polishing stage.",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/main.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/configurator.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/py_cfg.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/bytes2human.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/polishing/polish.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/sam_parser.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-02/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "iterations"
                  },
                  "value": 0
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "stop_after"
                  }
                }
              ]
            }
          },
          {
            "key": "resume_from-consensus",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "eq",
                "ref": {
                  "input": "resume_from"
                },
                "value": "consensus"
              }
            },
            "doc": "Subassembly input has no consensus stage.",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/main.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/configurator.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/py_cfg.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/bytes2human.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/polishing/polish.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/sam_parser.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-02/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "subassemblies"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "subassemblies"
                      },
                      "min": 1
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "resume_from"
                  }
                }
              ]
            }
          },
          {
            "key": "resume_from-polishing",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "eq",
                "ref": {
                  "input": "resume_from"
                },
                "value": "polishing"
              }
            },
            "doc": "An assembly with zero polishing passes has no polishing stage.",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/main.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/configurator.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/py_cfg.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/bytes2human.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/polishing/polish.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/sam_parser.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-02/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "iterations"
                  },
                  "value": 0
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "resume_from"
                  }
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "fresh",
            "label": "Assemble read files",
            "doc": "Select one technology and one or more read files of that type. Supply a fresh output directory. Finalization writes assembly.fasta, the GFA and DOT graphs and assembly_info.txt.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "pacbio_hifi"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "pacbio_raw"
              },
              {
                "input": "pacbio_corr"
              },
              {
                "input": "nano_raw"
              },
              {
                "input": "nano_corr"
              },
              {
                "input": "nano_hq"
              },
              {
                "input": "subassemblies"
              },
              {
                "input": "threads"
              },
              {
                "input": "iterations"
              },
              {
                "input": "debug"
              },
              {
                "input": "genome_size"
              },
              {
                "input": "min_overlap"
              },
              {
                "input": "asm_coverage"
              },
              {
                "input": "read_error"
              },
              {
                "input": "hifi_error"
              },
              {
                "input": "extra_params"
              },
              {
                "input": "meta"
              },
              {
                "input": "keep_haplotypes"
              },
              {
                "input": "no_alt_contigs"
              },
              {
                "input": "scaffold"
              },
              {
                "input": "deterministic"
              },
              {
                "input": "trestle"
              },
              {
                "input": "plasmids"
              },
              {
                "input": "resume"
              },
              {
                "input": "resume_from"
              },
              {
                "input": "stop_after"
              }
            ],
            "common": [
              {
                "input": "pacbio_hifi"
              },
              {
                "input": "out_dir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select one technology and one or more read files of that type. Supply a fresh output directory. Finalization writes assembly.fasta, the GFA and DOT graphs and assembly_info.txt.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "pacbio_hifi"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "tiles-a.fq.gz"
                      },
                      {
                        "class": "File",
                        "location": "tiles-b.fq.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "assembly"
                  }
                ]
              },
              {
                "key": "without-polishing",
                "doc": "Skip the polishing stage and read the final assembly and graph in assembly-unpolished.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "pacbio_hifi"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "tiles-a.fq.gz"
                      },
                      {
                        "class": "File",
                        "location": "tiles-b.fq.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "assembly-unpolished"
                  },
                  {
                    "ref": {
                      "input": "iterations"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "deterministic"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  }
                ]
              },
              {
                "key": "graph-scaffolding",
                "doc": "Allow graph-supported scaffold links and retain alternative paths when present. This one-contig fixture has no inter-contig links.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "pacbio_hifi"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "tiles-a.fq.gz"
                      },
                      {
                        "class": "File",
                        "location": "tiles-b.fq.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "scaffolds"
                  },
                  {
                    "ref": {
                      "input": "scaffold"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "keep_haplotypes"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "genome_size"
                    },
                    "value": "48k"
                  },
                  {
                    "ref": {
                      "input": "min_overlap"
                    },
                    "value": 6000
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-fresh",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "resume"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "resume_from"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "stop_after"
                            }
                          }
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "meta"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/main.py",
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/configurator.py",
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/py_cfg.py",
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/bytes2human.py",
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/polishing/polish.py",
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/sam_parser.py",
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-01/result.json",
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "assembly-products",
              "checkpoint"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/main.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/configurator.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/py_cfg.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/bytes2human.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/polishing/polish.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/sam_parser.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-02/result.json"
            ]
          },
          {
            "key": "uneven",
            "label": "Assemble reads with uneven coverage",
            "doc": "Select one input mode, its read files and an output directory. Enable --meta to use the uneven-coverage assembly and repeat-graph settings.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "nano_hq"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "meta"
              },
              {
                "input": "pacbio_raw"
              },
              {
                "input": "pacbio_corr"
              },
              {
                "input": "pacbio_hifi"
              },
              {
                "input": "nano_raw"
              },
              {
                "input": "nano_corr"
              },
              {
                "input": "subassemblies"
              },
              {
                "input": "threads"
              },
              {
                "input": "iterations"
              },
              {
                "input": "debug"
              },
              {
                "input": "genome_size"
              },
              {
                "input": "min_overlap"
              },
              {
                "input": "asm_coverage"
              },
              {
                "input": "read_error"
              },
              {
                "input": "hifi_error"
              },
              {
                "input": "extra_params"
              },
              {
                "input": "keep_haplotypes"
              },
              {
                "input": "no_alt_contigs"
              },
              {
                "input": "scaffold"
              },
              {
                "input": "deterministic"
              },
              {
                "input": "trestle"
              },
              {
                "input": "plasmids"
              },
              {
                "input": "resume"
              },
              {
                "input": "resume_from"
              },
              {
                "input": "stop_after"
              }
            ],
            "common": [
              {
                "input": "nano_hq"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "meta"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select one input mode, its read files and an output directory. Enable --meta to use the uneven-coverage assembly and repeat-graph settings.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "nano_hq"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "tiles.fq.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "uneven"
                  },
                  {
                    "ref": {
                      "input": "meta"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-uneven",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "resume"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "resume_from"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "stop_after"
                            }
                          }
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "meta"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/main.py",
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/configurator.py",
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/py_cfg.py",
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/bytes2human.py",
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/polishing/polish.py",
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/sam_parser.py",
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-01/result.json",
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "assembly-products",
              "checkpoint"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/main.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/configurator.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/py_cfg.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/bytes2human.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/polishing/polish.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/sam_parser.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-02/result.json"
            ]
          },
          {
            "key": "checkpoint",
            "label": "Stop after a pipeline stage",
            "doc": "Use --stop-after to retain intermediate files. Stopping at configure writes flye.log and params.json. The stored stage name is assembly, ready for the next run.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "pacbio_hifi"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "stop_after"
              },
              {
                "input": "pacbio_raw"
              },
              {
                "input": "pacbio_corr"
              },
              {
                "input": "nano_raw"
              },
              {
                "input": "nano_corr"
              },
              {
                "input": "nano_hq"
              },
              {
                "input": "subassemblies"
              },
              {
                "input": "threads"
              },
              {
                "input": "iterations"
              },
              {
                "input": "debug"
              },
              {
                "input": "genome_size"
              },
              {
                "input": "min_overlap"
              },
              {
                "input": "asm_coverage"
              },
              {
                "input": "read_error"
              },
              {
                "input": "hifi_error"
              },
              {
                "input": "extra_params"
              },
              {
                "input": "meta"
              },
              {
                "input": "keep_haplotypes"
              },
              {
                "input": "no_alt_contigs"
              },
              {
                "input": "scaffold"
              },
              {
                "input": "deterministic"
              },
              {
                "input": "trestle"
              },
              {
                "input": "plasmids"
              },
              {
                "input": "resume"
              },
              {
                "input": "resume_from"
              }
            ],
            "common": [
              {
                "input": "pacbio_hifi"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "stop_after"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use --stop-after to retain intermediate files. Stopping at configure writes flye.log and params.json. The stored stage name is assembly, ready for the next run.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "pacbio_hifi"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "tiles-a.fq.gz"
                      },
                      {
                        "class": "File",
                        "location": "tiles-b.fq.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "checkpoint"
                  },
                  {
                    "ref": {
                      "input": "stop_after"
                    },
                    "value": "configure"
                  }
                ]
              },
              {
                "key": "raw-pacbio",
                "doc": "Configure uncorrected PacBio input using the artificial read file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "checkpoint"
                  },
                  {
                    "ref": {
                      "input": "stop_after"
                    },
                    "value": "configure"
                  },
                  {
                    "ref": {
                      "input": "pacbio_raw"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "tiles.fq.gz"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "corrected-pacbio",
                "doc": "Configure corrected PacBio input with a nonzero error override.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "checkpoint"
                  },
                  {
                    "ref": {
                      "input": "stop_after"
                    },
                    "value": "configure"
                  },
                  {
                    "ref": {
                      "input": "pacbio_corr"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "tiles.fq.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "read_error"
                    },
                    "value": 0.01
                  }
                ]
              },
              {
                "key": "raw-ont",
                "doc": "Configure older raw ONT input. A zero error setting leaves the native mode in effect.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "checkpoint"
                  },
                  {
                    "ref": {
                      "input": "stop_after"
                    },
                    "value": "configure"
                  },
                  {
                    "ref": {
                      "input": "nano_raw"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "tiles.fq.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "read_error"
                    },
                    "value": 0.0
                  }
                ]
              },
              {
                "key": "corrected-ont",
                "doc": "Configure externally corrected ONT input.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "checkpoint"
                  },
                  {
                    "ref": {
                      "input": "stop_after"
                    },
                    "value": "configure"
                  },
                  {
                    "ref": {
                      "input": "nano_corr"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "tiles.fq.gz"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "hq-ont",
                "doc": "Configure high-quality ONT input using the release's legacy fallback setting.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "checkpoint"
                  },
                  {
                    "ref": {
                      "input": "stop_after"
                    },
                    "value": "configure"
                  },
                  {
                    "ref": {
                      "input": "nano_hq"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "tiles.fq.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "hifi_error"
                    },
                    "value": 0.01
                  }
                ]
              },
              {
                "key": "legacy-contigs",
                "doc": "Read a high-quality contig in deprecated subassembly mode. Stop in configuration before any attempt to build or resolve a graph.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "checkpoint"
                  },
                  {
                    "ref": {
                      "input": "stop_after"
                    },
                    "value": "configure"
                  },
                  {
                    "ref": {
                      "input": "subassemblies"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "target.fa"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "coverage",
                "doc": "Report the size estimate and calculate the read-length cutoff for the initial coverage budget.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "checkpoint"
                  },
                  {
                    "ref": {
                      "input": "stop_after"
                    },
                    "value": "configure"
                  },
                  {
                    "ref": {
                      "input": "pacbio_hifi"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "tiles-a.fq.gz"
                      },
                      {
                        "class": "File",
                        "location": "tiles-b.fq.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "asm_coverage"
                    },
                    "value": 20
                  },
                  {
                    "ref": {
                      "input": "genome_size"
                    },
                    "value": "48k"
                  }
                ]
              },
              {
                "key": "compatibility",
                "doc": "Inspect the two compatibility warnings in flye.log and stderr.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "checkpoint"
                  },
                  {
                    "ref": {
                      "input": "stop_after"
                    },
                    "value": "configure"
                  },
                  {
                    "ref": {
                      "input": "pacbio_hifi"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "tiles-a.fq.gz"
                      },
                      {
                        "class": "File",
                        "location": "tiles-b.fq.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "plasmids"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "trestle"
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
              },
              {
                "key": "after-disjointigs",
                "doc": "Keep the draft from the assembly stage. Inspect the recorded module invocation for additional settings.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "pacbio_hifi"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "tiles-a.fq.gz"
                      },
                      {
                        "class": "File",
                        "location": "tiles-b.fq.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "draft-stage"
                  },
                  {
                    "ref": {
                      "input": "stop_after"
                    },
                    "value": "assembly"
                  },
                  {
                    "ref": {
                      "input": "extra_params"
                    },
                    "value": "low_cutoff_warning=0"
                  },
                  {
                    "ref": {
                      "input": "no_alt_contigs"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "read_error"
                    },
                    "value": 0.01
                  },
                  {
                    "ref": {
                      "input": "hifi_error"
                    },
                    "value": 0.02
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "deterministic"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-checkpoint",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "stop_after"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "resume"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "resume_from"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/main.py",
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/configurator.py",
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/py_cfg.py",
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/bytes2human.py",
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/polishing/polish.py",
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/sam_parser.py",
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-01/result.json",
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "assembly-products",
              "checkpoint"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/main.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/configurator.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/py_cfg.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/bytes2human.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/polishing/polish.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/sam_parser.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-02/result.json"
            ]
          },
          {
            "key": "resume",
            "label": "Continue from the saved checkpoint",
            "doc": "Provide the original read files and an existing writable output directory from a compatible run. For this example copy the directory saved after configure to prior-run before invocation. Flye appends to flye.log and continues at the stage named in params.json.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "pacbio_hifi"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "resume"
              },
              {
                "input": "pacbio_raw"
              },
              {
                "input": "pacbio_corr"
              },
              {
                "input": "nano_raw"
              },
              {
                "input": "nano_corr"
              },
              {
                "input": "nano_hq"
              },
              {
                "input": "subassemblies"
              },
              {
                "input": "threads"
              },
              {
                "input": "iterations"
              },
              {
                "input": "debug"
              },
              {
                "input": "genome_size"
              },
              {
                "input": "min_overlap"
              },
              {
                "input": "asm_coverage"
              },
              {
                "input": "read_error"
              },
              {
                "input": "hifi_error"
              },
              {
                "input": "extra_params"
              },
              {
                "input": "meta"
              },
              {
                "input": "keep_haplotypes"
              },
              {
                "input": "no_alt_contigs"
              },
              {
                "input": "scaffold"
              },
              {
                "input": "deterministic"
              },
              {
                "input": "trestle"
              },
              {
                "input": "plasmids"
              },
              {
                "input": "resume_from"
              },
              {
                "input": "stop_after"
              }
            ],
            "common": [
              {
                "input": "pacbio_hifi"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "resume"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide the original read files and an existing writable output directory from a compatible run. For this example copy the directory saved after configure to prior-run before invocation. Flye appends to flye.log and continues at the stage named in params.json.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "pacbio_hifi"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "tiles-a.fq.gz"
                      },
                      {
                        "class": "File",
                        "location": "tiles-b.fq.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "prior-run"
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
                "key": "select-resume",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "resume"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "resume_from"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/main.py",
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/configurator.py",
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/py_cfg.py",
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/bytes2human.py",
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/polishing/polish.py",
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/sam_parser.py",
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-01/result.json",
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "assembly-products",
              "checkpoint"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/main.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/configurator.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/py_cfg.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/bytes2human.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/polishing/polish.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/sam_parser.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-02/result.json"
            ]
          },
          {
            "key": "restart",
            "label": "Restart a named stage",
            "doc": "Use an existing writable prior-run directory with params.json and the preceding stage's outputs. This example restarts finalize from the complete artificial run, overwriting its final reports.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "pacbio_hifi"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "resume_from"
              },
              {
                "input": "pacbio_raw"
              },
              {
                "input": "pacbio_corr"
              },
              {
                "input": "nano_raw"
              },
              {
                "input": "nano_corr"
              },
              {
                "input": "nano_hq"
              },
              {
                "input": "subassemblies"
              },
              {
                "input": "threads"
              },
              {
                "input": "iterations"
              },
              {
                "input": "debug"
              },
              {
                "input": "genome_size"
              },
              {
                "input": "min_overlap"
              },
              {
                "input": "asm_coverage"
              },
              {
                "input": "read_error"
              },
              {
                "input": "hifi_error"
              },
              {
                "input": "extra_params"
              },
              {
                "input": "meta"
              },
              {
                "input": "keep_haplotypes"
              },
              {
                "input": "no_alt_contigs"
              },
              {
                "input": "scaffold"
              },
              {
                "input": "deterministic"
              },
              {
                "input": "trestle"
              },
              {
                "input": "plasmids"
              },
              {
                "input": "resume"
              },
              {
                "input": "stop_after"
              }
            ],
            "common": [
              {
                "input": "pacbio_hifi"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "resume_from"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use an existing writable prior-run directory with params.json and the preceding stage's outputs. This example restarts finalize from the complete artificial run, overwriting its final reports.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "pacbio_hifi"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "tiles-a.fq.gz"
                      },
                      {
                        "class": "File",
                        "location": "tiles-b.fq.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "prior-run"
                  },
                  {
                    "ref": {
                      "input": "resume_from"
                    },
                    "value": "finalize"
                  }
                ]
              },
              {
                "key": "explicit-stage",
                "doc": "An explicit stage takes precedence when both resume controls are supplied.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "pacbio_hifi"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "tiles-a.fq.gz"
                      },
                      {
                        "class": "File",
                        "location": "tiles-b.fq.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "prior-run"
                  },
                  {
                    "ref": {
                      "input": "resume"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "resume_from"
                    },
                    "value": "finalize"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-restart",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "resume_from"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/main.py",
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/configurator.py",
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/py_cfg.py",
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/bytes2human.py",
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/polishing/polish.py",
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/sam_parser.py",
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-01/result.json",
                  "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "assembly-products",
              "checkpoint"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/main.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/configurator.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/py_cfg.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/bytes2human.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/polishing/polish.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/sam_parser.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-02/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The primary products are files in the chosen output directory. The tested jobs left stdout empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/main.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/configurator.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/py_cfg.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/bytes2human.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/polishing/polish.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/sam_parser.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Follow progress, warnings and errors here. The directory also contains flye.log.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/main.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/configurator.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/py_cfg.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/bytes2human.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/polishing/polish.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/sam_parser.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-02/result.json"
            ]
          },
          {
            "key": "assembly-products",
            "label": "Final sequence, graphs and statistics",
            "doc": "After finalize inspect assembly.fasta, assembly_graph.gfa, assembly_graph.gv and assembly_info.txt. Match FASTA IDs and lengths to the TSV rows. Results are absent when stopped at an earlier stage.",
            "kind": "directory",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/main.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/configurator.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/py_cfg.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/bytes2human.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/polishing/polish.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/sam_parser.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-02/result.json"
            ]
          },
          {
            "key": "checkpoint",
            "label": "Saved stage and log",
            "doc": "Read params.json for the saved stage and flye.log for stage progress, read lengths and coverage. Stage directories hold the files required to resume.",
            "kind": "directory",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/main.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/configurator.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/py_cfg.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/bytes2human.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/polishing/polish.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/sam_parser.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-02/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "This form describes its named tasks. Resource contents, permissions and staging require runtime verification."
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
      "id": "#polish-reads",
      "class": "CommandLineTool",
      "label": "Polish a target using read files",
      "doc": "Use the same upstream flye executable with --polish-target. Select one or more files from the same read technology. Flye maps the reads, polishes and writes results to the chosen directory. The standalone branch bypasses assembly checkpoints and assembly-stage settings.",
      "baseCommand": [
        "taf-flye",
        "flye"
      ],
      "inputs": [
        {
          "id": "pacbio_raw",
          "label": "PacBio CLR reads",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--pacbio-raw",
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Interpret the input as uncorrected PacBio CLR reads.\nValue: An ordered list of one or more FASTA or FASTQ files (.fa, .fasta, .fq or .fastq), optionally gzip compressed. Each is a separate command argument.\nIf omitted: Choose one matching input mode. An omitted selector supplies no files.\nConditions: Choose one input technology for the call. Use paths without spaces or commas. All files must be readable in the container.\nExample: Select tiles-a.fq.gz and tiles-b.fq.gz in that order.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pacbio-raw"
          }
        },
        {
          "id": "pacbio_corr",
          "label": "Corrected PacBio reads",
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
            "prefix": "--pacbio-corr",
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Interpret the input as PacBio reads corrected before this run.\nValue: An ordered list of one or more FASTA or FASTQ files (.fa, .fasta, .fq or .fastq), optionally gzip compressed. Each is a separate command argument.\nIf omitted: Choose one matching input mode. An omitted selector supplies no files.\nConditions: Choose one input technology for the call. Use paths without spaces or commas. All files must be readable in the container.\nExample: Select tiles-a.fq.gz and tiles-b.fq.gz in that order.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pacbio-corr"
          }
        },
        {
          "id": "pacbio_hifi",
          "label": "PacBio HiFi reads",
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
            "prefix": "--pacbio-hifi",
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Interpret the input as PacBio high-fidelity reads.\nValue: An ordered list of one or more FASTA or FASTQ files (.fa, .fasta, .fq or .fastq), optionally gzip compressed. Each is a separate command argument.\nIf omitted: Choose one matching input mode. An omitted selector supplies no files.\nConditions: Choose one input technology for the call. Use paths without spaces or commas. All files must be readable in the container.\nExample: Select tiles-a.fq.gz and tiles-b.fq.gz in that order.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pacbio-hifi"
          }
        },
        {
          "id": "nano_raw",
          "label": "Raw ONT reads",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--nano-raw",
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Interpret the input as older, higher-error Oxford Nanopore reads.\nValue: An ordered list of one or more FASTA or FASTQ files (.fa, .fasta, .fq or .fastq), optionally gzip compressed. Each is a separate command argument.\nIf omitted: Choose one matching input mode. An omitted selector supplies no files.\nConditions: Choose one input technology for the call. Use paths without spaces or commas. All files must be readable in the container.\nExample: Select tiles-a.fq.gz and tiles-b.fq.gz in that order.",
          "taffish:cli": {
            "origin": "local",
            "long": "--nano-raw"
          }
        },
        {
          "id": "nano_corr",
          "label": "Corrected ONT reads",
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
            "prefix": "--nano-corr",
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Interpret the input as Oxford Nanopore reads corrected before this run.\nValue: An ordered list of one or more FASTA or FASTQ files (.fa, .fasta, .fq or .fastq), optionally gzip compressed. Each is a separate command argument.\nIf omitted: Choose one matching input mode. An omitted selector supplies no files.\nConditions: Choose one input technology for the call. Use paths without spaces or commas. All files must be readable in the container.\nExample: Select tiles-a.fq.gz and tiles-b.fq.gz in that order.",
          "taffish:cli": {
            "origin": "local",
            "long": "--nano-corr"
          }
        },
        {
          "id": "nano_hq",
          "label": "High-quality ONT reads",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 6,
            "prefix": "--nano-hq",
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Interpret the input as high-quality Oxford Nanopore reads.\nValue: An ordered list of one or more FASTA or FASTQ files (.fa, .fasta, .fq or .fastq), optionally gzip compressed. Each is a separate command argument.\nIf omitted: Choose one matching input mode. An omitted selector supplies no files.\nConditions: Choose one input technology for the call. Use paths without spaces or commas. All files must be readable in the container.\nExample: Select tiles-a.fq.gz and tiles-b.fq.gz in that order.",
          "taffish:cli": {
            "origin": "local",
            "long": "--nano-hq"
          }
        },
        {
          "id": "subassemblies",
          "label": "Previously assembled sequences",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 7,
            "prefix": "--subassemblies",
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Interpret the input as preassembled high-quality contigs in the deprecated compatibility mode.\nValue: An ordered list of one or more FASTA or FASTQ files (.fa, .fasta, .fq or .fastq), optionally gzip compressed. Each is a separate command argument.\nIf omitted: Choose one matching input mode. An omitted selector supplies no files.\nConditions: Choose one input technology for the call. Use paths without spaces or commas. All files must be readable in the container.\nExample: Select tiles-a.fq.gz and tiles-b.fq.gz in that order.",
          "taffish:cli": {
            "origin": "local",
            "long": "--subassemblies"
          }
        },
        {
          "id": "out_dir",
          "label": "Writable result directory",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 12,
            "prefix": "--out-dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Keep this invocation's files together and give subsequent commands a checkpoint location.\nValue: One writable directory path. Flye creates the last component when its parent already exists.\nIf omitted: Supply the output directory for every run.\nConditions: Use a fresh relative name for CWL collection. Reusing a directory appends flye.log and may replace existing result files. Resuming needs the existing stage files.\nExample: Use results in a fresh job directory.",
          "taffish:cli": {
            "origin": "local",
            "long": "--out-dir",
            "short": "-o"
          }
        },
        {
          "id": "polish_target",
          "label": "Target sequence to polish",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 13,
            "prefix": "--polish-target",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Polish these named target contigs with the selected reads or their existing alignment.\nValue: A readable target FASTA with unique sequence names.\nIf omitted: This form requires a target. Without the native flag Flye starts its assembly pipeline.\nConditions: For a BAM input the reference names and coordinates must match this file.\nExample: Select target.fa.",
          "taffish:cli": {
            "origin": "local",
            "long": "--polish-target"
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
            "position": 15,
            "prefix": "--threads"
          },
          "doc": "Purpose: Set the number of workers for the stages which support parallel work.\nValue: Integer from 1 through 128.\nIf omitted: Flye requests one thread.\nConditions: During assembly --deterministic forces one worker for the initial disjointig stage.\nExample: Pass --threads 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--threads",
            "short": "-t"
          }
        },
        {
          "id": "iterations",
          "label": "Polishing iterations",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "--iterations"
          },
          "doc": "Purpose: Set how many times to polish the supplied target.\nValue: An integer count of passes.\nIf omitted: Flye uses one pass.\nConditions: For read-file polishing use 1 through 10. This release's standalone zero-pass path exits with a TypeError and creates no polished FASTA.\nExample: Pass --iterations 1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--iterations",
            "short": "-i"
          }
        },
        {
          "id": "debug",
          "label": "Detailed terminal diagnostics",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "--debug"
          },
          "doc": "Purpose: Include debug-level messages on stderr. The named log already contains detailed messages.\nValue: A switch with no value.\nIf omitted: The terminal receives ordinary progress and errors.\nConditions: The output directory must be writable for flye.log.\nExample: Enable --debug.",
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
          "doc": "The primary products are files in the chosen output directory. The tested jobs left stdout empty.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Follow progress, warnings and errors here. The directory also contains flye.log.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "result_directory",
          "type": "Directory",
          "label": "Flye result directory",
          "doc": "The selected directory including the stage files and reports actually produced. A job-relative directory name is needed for CWL output collection.",
          "outputBinding": {
            "glob": "$(inputs.out_dir)"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. All data inputs are named resources."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The primary products are files in the chosen output directory. The tested jobs left stdout empty."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Follow progress, warnings and errors here. The directory also contains flye.log."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "Shared frontend switches for assembly-only settings and their argument validation are documented in the assembly entry. The standalone polishing form exposes its operative settings."
        ],
        "missingOutputs": [],
        "basis": "Read or BAM polishing, target, worker count, passes and verbosity are bound. The same Python parser also accepts shared assembly switches."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf"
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
            "key": "technology",
            "label": "Input technology",
            "inputs": [
              {
                "input": "pacbio_raw"
              },
              {
                "input": "pacbio_corr"
              },
              {
                "input": "pacbio_hifi"
              },
              {
                "input": "nano_raw"
              },
              {
                "input": "nano_corr"
              },
              {
                "input": "nano_hq"
              },
              {
                "input": "subassemblies"
              }
            ]
          },
          {
            "key": "paths",
            "label": "Target and result directory",
            "inputs": [
              {
                "input": "out_dir"
              },
              {
                "input": "polish_target"
              }
            ]
          },
          {
            "key": "stages",
            "label": "Checkpoints and logging",
            "inputs": [
              {
                "input": "debug"
              }
            ]
          },
          {
            "key": "settings",
            "label": "Processing settings",
            "inputs": [
              {
                "input": "threads"
              },
              {
                "input": "iterations"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "choose-input",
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
                        "input": "pacbio_raw"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "pacbio_raw"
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
                        "input": "pacbio_corr"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "pacbio_corr"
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
                        "input": "pacbio_hifi"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "pacbio_hifi"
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
                        "input": "nano_raw"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "nano_raw"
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
                        "input": "nano_corr"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "nano_corr"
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
                        "input": "nano_hq"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "nano_hq"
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
                        "input": "subassemblies"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "subassemblies"
                      },
                      "min": 1
                    }
                  ]
                }
              ]
            },
            "doc": "Select a technology with at least one input file.",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/main.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/configurator.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/py_cfg.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/bytes2human.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/polishing/polish.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/sam_parser.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-02/result.json"
            ]
          },
          {
            "key": "single-technology",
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
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "pacbio_raw"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "pacbio_raw"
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
                              "input": "pacbio_corr"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "pacbio_corr"
                            },
                            "min": 1
                          }
                        ]
                      }
                    ]
                  },
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "pacbio_raw"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "pacbio_raw"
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
                              "input": "pacbio_hifi"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "pacbio_hifi"
                            },
                            "min": 1
                          }
                        ]
                      }
                    ]
                  },
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "pacbio_raw"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "pacbio_raw"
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
                              "input": "nano_raw"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "nano_raw"
                            },
                            "min": 1
                          }
                        ]
                      }
                    ]
                  },
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "pacbio_raw"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "pacbio_raw"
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
                              "input": "nano_corr"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "nano_corr"
                            },
                            "min": 1
                          }
                        ]
                      }
                    ]
                  },
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "pacbio_raw"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "pacbio_raw"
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
                              "input": "nano_hq"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "nano_hq"
                            },
                            "min": 1
                          }
                        ]
                      }
                    ]
                  },
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "pacbio_raw"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "pacbio_raw"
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
                              "input": "subassemblies"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "subassemblies"
                            },
                            "min": 1
                          }
                        ]
                      }
                    ]
                  },
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "pacbio_corr"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "pacbio_corr"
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
                              "input": "pacbio_hifi"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "pacbio_hifi"
                            },
                            "min": 1
                          }
                        ]
                      }
                    ]
                  },
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "pacbio_corr"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "pacbio_corr"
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
                              "input": "nano_raw"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "nano_raw"
                            },
                            "min": 1
                          }
                        ]
                      }
                    ]
                  },
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "pacbio_corr"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "pacbio_corr"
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
                              "input": "nano_corr"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "nano_corr"
                            },
                            "min": 1
                          }
                        ]
                      }
                    ]
                  },
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "pacbio_corr"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "pacbio_corr"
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
                              "input": "nano_hq"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "nano_hq"
                            },
                            "min": 1
                          }
                        ]
                      }
                    ]
                  },
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "pacbio_corr"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "pacbio_corr"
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
                              "input": "subassemblies"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "subassemblies"
                            },
                            "min": 1
                          }
                        ]
                      }
                    ]
                  },
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "pacbio_hifi"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "pacbio_hifi"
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
                              "input": "nano_raw"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "nano_raw"
                            },
                            "min": 1
                          }
                        ]
                      }
                    ]
                  },
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "pacbio_hifi"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "pacbio_hifi"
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
                              "input": "nano_corr"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "nano_corr"
                            },
                            "min": 1
                          }
                        ]
                      }
                    ]
                  },
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "pacbio_hifi"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "pacbio_hifi"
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
                              "input": "nano_hq"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "nano_hq"
                            },
                            "min": 1
                          }
                        ]
                      }
                    ]
                  },
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "pacbio_hifi"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "pacbio_hifi"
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
                              "input": "subassemblies"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "subassemblies"
                            },
                            "min": 1
                          }
                        ]
                      }
                    ]
                  },
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "nano_raw"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "nano_raw"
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
                              "input": "nano_corr"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "nano_corr"
                            },
                            "min": 1
                          }
                        ]
                      }
                    ]
                  },
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "nano_raw"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "nano_raw"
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
                              "input": "nano_hq"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "nano_hq"
                            },
                            "min": 1
                          }
                        ]
                      }
                    ]
                  },
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "nano_raw"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "nano_raw"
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
                              "input": "subassemblies"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "subassemblies"
                            },
                            "min": 1
                          }
                        ]
                      }
                    ]
                  },
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "nano_corr"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "nano_corr"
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
                              "input": "nano_hq"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "nano_hq"
                            },
                            "min": 1
                          }
                        ]
                      }
                    ]
                  },
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "nano_corr"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "nano_corr"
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
                              "input": "subassemblies"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "subassemblies"
                            },
                            "min": 1
                          }
                        ]
                      }
                    ]
                  },
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "nano_hq"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "nano_hq"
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
                              "input": "subassemblies"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "subassemblies"
                            },
                            "min": 1
                          }
                        ]
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "Use one technology selector for the invocation.",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/main.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/configurator.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/py_cfg.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/bytes2human.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/polishing/polish.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/sam_parser.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-02/result.json"
            ]
          },
          {
            "key": "threads-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "threads"
                  },
                  "value": 1
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "threads"
                  },
                  "value": 128
                }
              ]
            },
            "doc": "Use a value in the supported range for this invocation.",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/main.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/configurator.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/py_cfg.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/bytes2human.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/polishing/polish.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/sam_parser.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "threads"
              }
            }
          },
          {
            "key": "iterations-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "iterations"
                  },
                  "value": 1
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "iterations"
                  },
                  "value": 10
                }
              ]
            },
            "doc": "Use a value in the supported range for this invocation.",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/main.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/configurator.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/py_cfg.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/bytes2human.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/polishing/polish.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/sam_parser.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "iterations"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "polish",
            "label": "Polish a target from read files",
            "doc": "Select one read technology and pass one or more read files separately. Supply the target FASTA and a writable output directory. Flye maps the reads for each pass. Read polished_N.fasta, contigs_stats.txt and base_coverage.bed.gz in the output directory.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "nano_hq"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "polish_target"
              },
              {
                "input": "pacbio_raw"
              },
              {
                "input": "pacbio_corr"
              },
              {
                "input": "pacbio_hifi"
              },
              {
                "input": "nano_raw"
              },
              {
                "input": "nano_corr"
              },
              {
                "input": "subassemblies"
              },
              {
                "input": "threads"
              },
              {
                "input": "iterations"
              },
              {
                "input": "debug"
              }
            ],
            "common": [
              {
                "input": "nano_hq"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "polish_target"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select one read technology and pass one or more read files separately. Supply the target FASTA and a writable output directory. Flye maps the reads for each pass. Read polished_N.fasta, contigs_stats.txt and base_coverage.bed.gz in the output directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "nano_hq"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "tiles-a.fq.gz"
                      },
                      {
                        "class": "File",
                        "location": "tiles-b.fq.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "polished"
                  },
                  {
                    "ref": {
                      "input": "polish_target"
                    },
                    "value": {
                      "class": "File",
                      "location": "target.fa"
                    }
                  }
                ]
              },
              {
                "key": "explicit-pass",
                "doc": "Request one pass; use the job log to inspect alignment and bubble-polishing progress.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "nano_hq"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "tiles-a.fq.gz"
                      },
                      {
                        "class": "File",
                        "location": "tiles-b.fq.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "polished"
                  },
                  {
                    "ref": {
                      "input": "polish_target"
                    },
                    "value": {
                      "class": "File",
                      "location": "target.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "iterations"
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
              },
              {
                "key": "two-passes",
                "doc": "Polish the target twice. Read polished_2.fasta for the last pass and inspect the named coverage files.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "pacbio_hifi"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "tiles.fq.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "polished"
                  },
                  {
                    "ref": {
                      "input": "polish_target"
                    },
                    "value": {
                      "class": "File",
                      "location": "target.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "iterations"
                    },
                    "value": 2
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "polished-products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/main.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/configurator.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/py_cfg.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/bytes2human.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/polishing/polish.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/sam_parser.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-02/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The primary products are files in the chosen output directory. The tested jobs left stdout empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/main.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/configurator.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/py_cfg.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/bytes2human.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/polishing/polish.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/sam_parser.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Follow progress, warnings and errors here. The directory also contains flye.log.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/main.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/configurator.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/py_cfg.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/bytes2human.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/polishing/polish.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/sam_parser.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-02/result.json"
            ]
          },
          {
            "key": "polished-products",
            "label": "Polished target, statistics and coverage",
            "doc": "After a successful pass read polished_N.fasta (N is the pass number), contigs_stats.txt and base_coverage.bed.gz. The BED columns identify target, start, end and depth. Also inspect flye.log. With no aligned reads the FASTA can be empty.",
            "kind": "directory",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/main.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/configurator.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/py_cfg.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/bytes2human.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/polishing/polish.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/sam_parser.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-02/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "This form describes its named tasks. Resource contents, permissions and staging require runtime verification."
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
      "id": "#polish-bam",
      "class": "CommandLineTool",
      "label": "Polish a target from one indexed BAM",
      "doc": "Use the same upstream flye executable with --polish-target. Select one coordinate-sorted BAM for one iteration. The .bai or .csi index must be adjacent to that BAM. The standalone branch bypasses assembly checkpoints and assembly-stage settings.",
      "baseCommand": [
        "taf-flye",
        "flye"
      ],
      "inputs": [
        {
          "id": "pacbio_raw",
          "label": "PacBio CLR reads in BAM",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--pacbio-raw",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use the uncorrected PacBio CLR reads setting with alignments already mapped to the selected target.\nValue: One coordinate-sorted alignment file ending in .bam. Alignments must refer to the same target names and coordinates.\nIf omitted: Choose one matching input mode. An omitted selector supplies no files.\nConditions: Place a matching .bam.bai or .bam.csi beside the file. Select one technology and one BAM. This mode supports one polishing pass.\nExample: Select tiles.bam with its adjacent tiles.bam.bai.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pacbio-raw"
          },
          "secondaryFiles": [
            {
              "pattern": ".bai",
              "required": false
            },
            {
              "pattern": ".csi",
              "required": false
            }
          ]
        },
        {
          "id": "pacbio_corr",
          "label": "Corrected PacBio reads in BAM",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--pacbio-corr",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use the PacBio reads corrected before this run setting with alignments already mapped to the selected target.\nValue: One coordinate-sorted alignment file ending in .bam. Alignments must refer to the same target names and coordinates.\nIf omitted: Choose one matching input mode. An omitted selector supplies no files.\nConditions: Place a matching .bam.bai or .bam.csi beside the file. Select one technology and one BAM. This mode supports one polishing pass.\nExample: Select tiles.bam with its adjacent tiles.bam.bai.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pacbio-corr"
          },
          "secondaryFiles": [
            {
              "pattern": ".bai",
              "required": false
            },
            {
              "pattern": ".csi",
              "required": false
            }
          ]
        },
        {
          "id": "pacbio_hifi",
          "label": "PacBio HiFi reads in BAM",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "prefix": "--pacbio-hifi",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use the PacBio high-fidelity reads setting with alignments already mapped to the selected target.\nValue: One coordinate-sorted alignment file ending in .bam. Alignments must refer to the same target names and coordinates.\nIf omitted: Choose one matching input mode. An omitted selector supplies no files.\nConditions: Place a matching .bam.bai or .bam.csi beside the file. Select one technology and one BAM. This mode supports one polishing pass.\nExample: Select tiles.bam with its adjacent tiles.bam.bai.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pacbio-hifi"
          },
          "secondaryFiles": [
            {
              "pattern": ".bai",
              "required": false
            },
            {
              "pattern": ".csi",
              "required": false
            }
          ]
        },
        {
          "id": "nano_raw",
          "label": "Raw ONT reads in BAM",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--nano-raw",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use the older, higher-error Oxford Nanopore reads setting with alignments already mapped to the selected target.\nValue: One coordinate-sorted alignment file ending in .bam. Alignments must refer to the same target names and coordinates.\nIf omitted: Choose one matching input mode. An omitted selector supplies no files.\nConditions: Place a matching .bam.bai or .bam.csi beside the file. Select one technology and one BAM. This mode supports one polishing pass.\nExample: Select tiles.bam with its adjacent tiles.bam.bai.",
          "taffish:cli": {
            "origin": "local",
            "long": "--nano-raw"
          },
          "secondaryFiles": [
            {
              "pattern": ".bai",
              "required": false
            },
            {
              "pattern": ".csi",
              "required": false
            }
          ]
        },
        {
          "id": "nano_corr",
          "label": "Corrected ONT reads in BAM",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--nano-corr",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use the Oxford Nanopore reads corrected before this run setting with alignments already mapped to the selected target.\nValue: One coordinate-sorted alignment file ending in .bam. Alignments must refer to the same target names and coordinates.\nIf omitted: Choose one matching input mode. An omitted selector supplies no files.\nConditions: Place a matching .bam.bai or .bam.csi beside the file. Select one technology and one BAM. This mode supports one polishing pass.\nExample: Select tiles.bam with its adjacent tiles.bam.bai.",
          "taffish:cli": {
            "origin": "local",
            "long": "--nano-corr"
          },
          "secondaryFiles": [
            {
              "pattern": ".bai",
              "required": false
            },
            {
              "pattern": ".csi",
              "required": false
            }
          ]
        },
        {
          "id": "nano_hq",
          "label": "High-quality ONT reads in BAM",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 6,
            "prefix": "--nano-hq",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use the high-quality Oxford Nanopore reads setting with alignments already mapped to the selected target.\nValue: One coordinate-sorted alignment file ending in .bam. Alignments must refer to the same target names and coordinates.\nIf omitted: Choose one matching input mode. An omitted selector supplies no files.\nConditions: Place a matching .bam.bai or .bam.csi beside the file. Select one technology and one BAM. This mode supports one polishing pass.\nExample: Select tiles.bam with its adjacent tiles.bam.bai.",
          "taffish:cli": {
            "origin": "local",
            "long": "--nano-hq"
          },
          "secondaryFiles": [
            {
              "pattern": ".bai",
              "required": false
            },
            {
              "pattern": ".csi",
              "required": false
            }
          ]
        },
        {
          "id": "subassemblies",
          "label": "Previously assembled sequences in BAM",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 7,
            "prefix": "--subassemblies",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use the preassembled high-quality contigs in the deprecated compatibility mode setting with alignments already mapped to the selected target.\nValue: One coordinate-sorted alignment file ending in .bam. Alignments must refer to the same target names and coordinates.\nIf omitted: Choose one matching input mode. An omitted selector supplies no files.\nConditions: Place a matching .bam.bai or .bam.csi beside the file. Select one technology and one BAM. This mode supports one polishing pass.\nExample: Select tiles.bam with its adjacent tiles.bam.bai.",
          "taffish:cli": {
            "origin": "local",
            "long": "--subassemblies"
          },
          "secondaryFiles": [
            {
              "pattern": ".bai",
              "required": false
            },
            {
              "pattern": ".csi",
              "required": false
            }
          ]
        },
        {
          "id": "out_dir",
          "label": "Writable result directory",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 12,
            "prefix": "--out-dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Keep this invocation's files together and give subsequent commands a checkpoint location.\nValue: One writable directory path. Flye creates the last component when its parent already exists.\nIf omitted: Supply the output directory for every run.\nConditions: Use a fresh relative name for CWL collection. Reusing a directory appends flye.log and may replace existing result files. Resuming needs the existing stage files.\nExample: Use results in a fresh job directory.",
          "taffish:cli": {
            "origin": "local",
            "long": "--out-dir",
            "short": "-o"
          }
        },
        {
          "id": "polish_target",
          "label": "Target sequence to polish",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 13,
            "prefix": "--polish-target",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Polish these named target contigs with the selected reads or their existing alignment.\nValue: A readable target FASTA with unique sequence names.\nIf omitted: This form requires a target. Without the native flag Flye starts its assembly pipeline.\nConditions: For a BAM input the reference names and coordinates must match this file.\nExample: Select target.fa.",
          "taffish:cli": {
            "origin": "local",
            "long": "--polish-target"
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
            "position": 15,
            "prefix": "--threads"
          },
          "doc": "Purpose: Set the number of workers for the stages which support parallel work.\nValue: Integer from 1 through 128.\nIf omitted: Flye requests one thread.\nConditions: During assembly --deterministic forces one worker for the initial disjointig stage.\nExample: Pass --threads 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--threads",
            "short": "-t"
          }
        },
        {
          "id": "iterations",
          "label": "Polishing iterations",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "--iterations"
          },
          "doc": "Purpose: Set how many times to polish the supplied target.\nValue: An integer count of passes.\nIf omitted: Flye uses one pass.\nConditions: A supplied BAM is valid for one polishing pass. Larger counts are rejected; zero fails in the standalone implementation.\nExample: Pass --iterations 1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--iterations",
            "short": "-i"
          }
        },
        {
          "id": "debug",
          "label": "Detailed terminal diagnostics",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "--debug"
          },
          "doc": "Purpose: Include debug-level messages on stderr. The named log already contains detailed messages.\nValue: A switch with no value.\nIf omitted: The terminal receives ordinary progress and errors.\nConditions: The output directory must be writable for flye.log.\nExample: Enable --debug.",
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
          "doc": "The primary products are files in the chosen output directory. The tested jobs left stdout empty.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Follow progress, warnings and errors here. The directory also contains flye.log.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "result_directory",
          "type": "Directory",
          "label": "Flye result directory",
          "doc": "The selected directory including the stage files and reports actually produced. A job-relative directory name is needed for CWL output collection.",
          "outputBinding": {
            "glob": "$(inputs.out_dir)"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. All data inputs are named resources."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The primary products are files in the chosen output directory. The tested jobs left stdout empty."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Follow progress, warnings and errors here. The directory also contains flye.log."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "Shared frontend switches for assembly-only settings and their argument validation are documented in the assembly entry. The standalone polishing form exposes its operative settings."
        ],
        "missingOutputs": [],
        "basis": "Read or BAM polishing, target, worker count, passes and verbosity are bound. The same Python parser also accepts shared assembly switches."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf"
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
            "key": "technology",
            "label": "Input technology",
            "inputs": [
              {
                "input": "pacbio_raw"
              },
              {
                "input": "pacbio_corr"
              },
              {
                "input": "pacbio_hifi"
              },
              {
                "input": "nano_raw"
              },
              {
                "input": "nano_corr"
              },
              {
                "input": "nano_hq"
              },
              {
                "input": "subassemblies"
              }
            ]
          },
          {
            "key": "paths",
            "label": "Target and result directory",
            "inputs": [
              {
                "input": "out_dir"
              },
              {
                "input": "polish_target"
              }
            ]
          },
          {
            "key": "stages",
            "label": "Checkpoints and logging",
            "inputs": [
              {
                "input": "debug"
              }
            ]
          },
          {
            "key": "settings",
            "label": "Processing settings",
            "inputs": [
              {
                "input": "threads"
              },
              {
                "input": "iterations"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "choose-input",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "pacbio_raw"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "pacbio_corr"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "pacbio_hifi"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "nano_raw"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "nano_corr"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "nano_hq"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "subassemblies"
                  }
                }
              ]
            },
            "doc": "Select a technology with at least one input file.",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/main.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/configurator.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/py_cfg.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/bytes2human.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/polishing/polish.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/sam_parser.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-02/result.json"
            ]
          },
          {
            "key": "single-technology",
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
                          "input": "pacbio_raw"
                        }
                      },
                      {
                        "op": "defined",
                        "ref": {
                          "input": "pacbio_corr"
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
                          "input": "pacbio_raw"
                        }
                      },
                      {
                        "op": "defined",
                        "ref": {
                          "input": "pacbio_hifi"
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
                          "input": "pacbio_raw"
                        }
                      },
                      {
                        "op": "defined",
                        "ref": {
                          "input": "nano_raw"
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
                          "input": "pacbio_raw"
                        }
                      },
                      {
                        "op": "defined",
                        "ref": {
                          "input": "nano_corr"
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
                          "input": "pacbio_raw"
                        }
                      },
                      {
                        "op": "defined",
                        "ref": {
                          "input": "nano_hq"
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
                          "input": "pacbio_raw"
                        }
                      },
                      {
                        "op": "defined",
                        "ref": {
                          "input": "subassemblies"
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
                          "input": "pacbio_corr"
                        }
                      },
                      {
                        "op": "defined",
                        "ref": {
                          "input": "pacbio_hifi"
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
                          "input": "pacbio_corr"
                        }
                      },
                      {
                        "op": "defined",
                        "ref": {
                          "input": "nano_raw"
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
                          "input": "pacbio_corr"
                        }
                      },
                      {
                        "op": "defined",
                        "ref": {
                          "input": "nano_corr"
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
                          "input": "pacbio_corr"
                        }
                      },
                      {
                        "op": "defined",
                        "ref": {
                          "input": "nano_hq"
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
                          "input": "pacbio_corr"
                        }
                      },
                      {
                        "op": "defined",
                        "ref": {
                          "input": "subassemblies"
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
                          "input": "pacbio_hifi"
                        }
                      },
                      {
                        "op": "defined",
                        "ref": {
                          "input": "nano_raw"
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
                          "input": "pacbio_hifi"
                        }
                      },
                      {
                        "op": "defined",
                        "ref": {
                          "input": "nano_corr"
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
                          "input": "pacbio_hifi"
                        }
                      },
                      {
                        "op": "defined",
                        "ref": {
                          "input": "nano_hq"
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
                          "input": "pacbio_hifi"
                        }
                      },
                      {
                        "op": "defined",
                        "ref": {
                          "input": "subassemblies"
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
                          "input": "nano_raw"
                        }
                      },
                      {
                        "op": "defined",
                        "ref": {
                          "input": "nano_corr"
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
                          "input": "nano_raw"
                        }
                      },
                      {
                        "op": "defined",
                        "ref": {
                          "input": "nano_hq"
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
                          "input": "nano_raw"
                        }
                      },
                      {
                        "op": "defined",
                        "ref": {
                          "input": "subassemblies"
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
                          "input": "nano_corr"
                        }
                      },
                      {
                        "op": "defined",
                        "ref": {
                          "input": "nano_hq"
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
                          "input": "nano_corr"
                        }
                      },
                      {
                        "op": "defined",
                        "ref": {
                          "input": "subassemblies"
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
                          "input": "nano_hq"
                        }
                      },
                      {
                        "op": "defined",
                        "ref": {
                          "input": "subassemblies"
                        }
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "Use one technology selector for the invocation.",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/main.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/configurator.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/py_cfg.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/bytes2human.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/polishing/polish.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/sam_parser.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-02/result.json"
            ]
          },
          {
            "key": "threads-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "threads"
                  },
                  "value": 1
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "threads"
                  },
                  "value": 128
                }
              ]
            },
            "doc": "Use a value in the supported range for this invocation.",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/main.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/configurator.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/py_cfg.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/bytes2human.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/polishing/polish.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/sam_parser.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "threads"
              }
            }
          },
          {
            "key": "iterations-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "iterations"
                  },
                  "value": 1
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "iterations"
                  },
                  "value": 1
                }
              ]
            },
            "doc": "Use a value in the supported range for this invocation.",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/main.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/configurator.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/py_cfg.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/bytes2human.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/polishing/polish.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/sam_parser.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "iterations"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "polish",
            "label": "Polish a target from existing BAM alignments",
            "doc": "Select the technology of the reads in the single coordinate-sorted BAM. Stage its adjacent .bai or .csi and supply the target FASTA used for mapping. The module reuses the alignments for one polishing pass. Read polished_N.fasta, contigs_stats.txt and base_coverage.bed.gz in the output directory.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "pacbio_hifi"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "polish_target"
              },
              {
                "input": "pacbio_raw"
              },
              {
                "input": "pacbio_corr"
              },
              {
                "input": "nano_raw"
              },
              {
                "input": "nano_corr"
              },
              {
                "input": "nano_hq"
              },
              {
                "input": "subassemblies"
              },
              {
                "input": "threads"
              },
              {
                "input": "iterations"
              },
              {
                "input": "debug"
              }
            ],
            "common": [
              {
                "input": "pacbio_hifi"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "polish_target"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select the technology of the reads in the single coordinate-sorted BAM. Stage its adjacent .bai or .csi and supply the target FASTA used for mapping. The module reuses the alignments for one polishing pass. Read polished_N.fasta, contigs_stats.txt and base_coverage.bed.gz in the output directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "pacbio_hifi"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiles.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "polished"
                  },
                  {
                    "ref": {
                      "input": "polish_target"
                    },
                    "value": {
                      "class": "File",
                      "location": "target.fa"
                    }
                  }
                ]
              },
              {
                "key": "explicit-pass",
                "doc": "Request one pass; use the job log to inspect alignment and bubble-polishing progress.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "pacbio_hifi"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiles.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "polished"
                  },
                  {
                    "ref": {
                      "input": "polish_target"
                    },
                    "value": {
                      "class": "File",
                      "location": "target.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "iterations"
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
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "polished-products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/main.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/configurator.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/py_cfg.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/bytes2human.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/polishing/polish.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/sam_parser.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-02/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The primary products are files in the chosen output directory. The tested jobs left stdout empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/main.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/configurator.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/py_cfg.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/bytes2human.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/polishing/polish.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/sam_parser.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Follow progress, warnings and errors here. The directory also contains flye.log.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/main.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/configurator.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/py_cfg.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/bytes2human.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/polishing/polish.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/sam_parser.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-02/result.json"
            ]
          },
          {
            "key": "polished-products",
            "label": "Polished target, statistics and coverage",
            "doc": "After a successful pass read polished_N.fasta (N is the pass number), contigs_stats.txt and base_coverage.bed.gz. The BED columns identify target, start, end and depth. Also inspect flye.log. With no aligned reads the FASTA can be empty.",
            "kind": "directory",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/main.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/configurator.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/config/py_cfg.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/bytes2human.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/polishing/polish.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/flye/utils/sam_parser.py",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/metrics-02/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "This form describes its named tasks. Resource contents, permissions and staging require runtime verification."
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
      "id": "#module-assemble",
      "class": "CommandLineTool",
      "label": "Build draft disjointigs",
      "doc": "Select this native Flye module for prepared inputs. Use flye-modules assemble -h to inspect its help; the printed flye-* usage label is not a separate executable in this package.",
      "baseCommand": [
        "taf-flye",
        "flye-modules",
        "assemble"
      ],
      "inputs": [
        {
          "id": "reads",
          "label": "Read files for the native module",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--reads",
            "itemSeparator": ","
          },
          "doc": "Purpose: Read the original datasets used to build or support this graph.\nValue: An ordered list of one or more FASTA/FASTQ paths. The module receives one comma-joined argument.\nIf omitted: Supply the original reads.\nConditions: Keep the same files and order for matching graph dumps. Use paths without commas, spaces or shell metacharacters.\nExample: Select tiles-a.fq.gz followed by tiles-b.fq.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--reads"
          }
        },
        {
          "id": "config",
          "label": "Native assembly configuration",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--config",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load this build's settings before applying optional overrides.\nValue: One Flye key=value configuration file. Any %include file is resolved relative to the containing configuration.\nIf omitted: The module requires a configuration.\nConditions: Stage all include files at their expected names, or use a self-contained configuration such as the example.\nExample: Select settings.cfg.",
          "taffish:cli": {
            "origin": "local",
            "long": "--config"
          }
        },
        {
          "id": "destination",
          "label": "Named native output",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 8,
            "prefix": "--out-asm",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write draft disjointigs.\nValue: A writable output filename.\nIf omitted: The output filename is required.\nConditions: The parent directory must exist. An existing output can be replaced.\nExample: Write draft.fa.",
          "taffish:cli": {
            "origin": "local",
            "long": "--out-asm"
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
            "position": 9,
            "prefix": "--threads"
          },
          "doc": "Purpose: Set the number of native worker threads.\nValue: A count of workers as an integer.\nIf omitted: The module uses one thread.\nConditions: Use a positive count that the runtime can provide. The Python frontend's range check is separate.\nExample: Pass --threads 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--threads"
          }
        },
        {
          "id": "log",
          "label": "Append a module log",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--log",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Append native diagnostic messages to a named log file.\nValue: A writable file path.\nIf omitted: Diagnostics go to the active terminal stream.\nConditions: The parent directory must exist. An existing log is appended to.\nExample: Pass --log module.log.",
          "taffish:cli": {
            "origin": "local",
            "long": "--log"
          }
        },
        {
          "id": "kmer",
          "label": "Native k-mer length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--kmer"
          },
          "doc": "Purpose: Override the sequence word length taken from the assembly configuration.\nValue: Integer count of bases.\nIf omitted: Read kmer_size from the selected configuration. The HiFi example file specifies 17.\nConditions: Use a value supported by the configuration and compiled binary.\nExample: Pass --kmer 17 with settings.cfg.",
          "taffish:cli": {
            "origin": "local",
            "long": "--kmer"
          }
        },
        {
          "id": "min_ovlp",
          "label": "Native overlap threshold",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--min-ovlp"
          },
          "doc": "Purpose: Set the overlap length supplied to this module.\nValue: Integer number of bases.\nIf omitted: The direct invocation initializes it to 5000.\nConditions: The assemble module applies this cutoff when loading reads and when constructing disjointigs. It resets its internal minimum overlap to 1000 for another stage of that calculation.\nExample: Pass --min-ovlp 6000.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-ovlp"
          }
        },
        {
          "id": "extra_params",
          "label": "Native configuration overrides",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--extra-params",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Apply additional key=value settings after loading the configuration.\nValue: A comma-separated string of assignments, with no spaces around commas.\nIf omitted: Use the selected configuration as loaded.\nConditions: Keys and values must be appropriate for this release.\nExample: Pass --extra-params low_cutoff_warning=0.",
          "taffish:cli": {
            "origin": "local",
            "long": "--extra-params"
          }
        },
        {
          "id": "debug",
          "label": "Verbose native diagnostics",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--debug"
          },
          "doc": "Purpose: Include detailed native debugging messages.\nValue: A switch without an argument.\nIf omitted: Use normal console verbosity.\nConditions: A named --log can receive additional output.\nExample: Enable --debug.",
          "taffish:cli": {
            "origin": "local",
            "long": "--debug"
          }
        },
        {
          "id": "genome_size",
          "label": "Legacy size estimate in the direct module",
          "type": [
            "null",
            "long"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--genome-size"
          },
          "doc": "Purpose: Pass the size field accepted by this native parser. The calculation that used it for reporting estimated coverage is commented out in this build.\nValue: An integer number of bases; the native argument parser reads an integer prefix.\nIf omitted: The stored value starts at zero.\nConditions: The high-level flye --genome-size has its own size conversion and uses the estimate during configuration.\nExample: Pass --genome-size 48000.",
          "taffish:cli": {
            "origin": "local",
            "long": "--genome-size"
          }
        },
        {
          "id": "min_read",
          "label": "Read-length cutoff",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "--min-read"
          },
          "doc": "Purpose: Raise the minimum length for reads loaded by this assembly stage.\nValue: Integer number of bases.\nIf omitted: The explicit cutoff starts at zero; the module uses at least the overlap threshold.\nConditions: The effective loading cutoff is the larger of this setting and --min-ovlp.\nExample: Pass --min-read 6500.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-read"
          }
        },
        {
          "id": "meta",
          "label": "Uneven coverage",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--meta"
          },
          "doc": "Purpose: Select native processing for uneven coverage.\nValue: A switch with no argument.\nIf omitted: Use ordinary coverage settings.\nConditions: This setting applies only to the selected native module.\nExample: Enable --meta.",
          "taffish:cli": {
            "origin": "local",
            "long": "--meta"
          }
        },
        {
          "id": "short",
          "label": "Retain shorter sequences",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "--short"
          },
          "doc": "Purpose: Enable the native short-sequence mode during disjointig assembly.\nValue: A switch with no argument.\nIf omitted: Normal sequence-length handling applies.\nConditions: This setting applies only to the selected native module.\nExample: Enable --short.",
          "taffish:cli": {
            "origin": "local",
            "long": "--short"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The module writes its products to named paths. The tested runs left stdout empty.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Native progress, warnings or errors can appear here. Module help is also on this stream.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "native_product",
          "type": "File",
          "label": "Named native result",
          "doc": "The file named by the required output argument, relative to the job directory.",
          "outputBinding": {
            "glob": "$(inputs.destination)"
          }
        },
        {
          "id": "module_logs",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Module log files",
          "doc": "Collect .log files at the job root or one directory below it.",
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
          "doc": "Leave stdin unused. All data inputs are named resources."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The module writes its products to named paths. The tested runs left stdout empty."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Native progress, warnings or errors can appear here. Module help is also on this stream."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "A differently named log or nested/external destination must be retrieved at its actual path."
        ],
        "basis": "Default named products and streams are collected. Additional filesystem output is described at its native location."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf"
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
                "input": "reads"
              },
              {
                "input": "config"
              },
              {
                "input": "destination"
              },
              {
                "input": "threads"
              },
              {
                "input": "log"
              },
              {
                "input": "kmer"
              },
              {
                "input": "min_ovlp"
              },
              {
                "input": "extra_params"
              },
              {
                "input": "debug"
              },
              {
                "input": "genome_size"
              },
              {
                "input": "min_read"
              },
              {
                "input": "meta"
              },
              {
                "input": "short"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "nonempty-reads",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "reads"
              },
              "min": 1
            },
            "doc": "Supply at least one read file for the comma-joined native value.",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/assemble/main_assemble.cpp",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/modules-02/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/common/config.h",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/common/logger.h"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "run",
            "label": "Build draft disjointigs",
            "doc": "Supply the original reads and a self-contained configuration. Read the named FASTA for the draft disjointigs.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "reads"
              },
              {
                "input": "config"
              },
              {
                "input": "destination"
              },
              {
                "input": "min_read"
              },
              {
                "input": "min_ovlp"
              },
              {
                "input": "kmer"
              },
              {
                "input": "genome_size"
              },
              {
                "input": "log"
              },
              {
                "input": "threads"
              },
              {
                "input": "short"
              },
              {
                "input": "meta"
              },
              {
                "input": "debug"
              },
              {
                "input": "extra_params"
              }
            ],
            "common": [
              {
                "input": "reads"
              },
              {
                "input": "config"
              },
              {
                "input": "destination"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the original reads and a self-contained configuration. Read the named FASTA for the draft disjointigs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "tiles-a.fq.gz"
                      },
                      {
                        "class": "File",
                        "location": "tiles-b.fq.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "config"
                    },
                    "value": {
                      "class": "File",
                      "location": "settings.cfg"
                    }
                  },
                  {
                    "ref": {
                      "input": "destination"
                    },
                    "value": "draft.fa"
                  }
                ]
              },
              {
                "key": "read-cutoff",
                "doc": "Select longer tiles, record the direct module's log and set the integer size field.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "tiles-a.fq.gz"
                      },
                      {
                        "class": "File",
                        "location": "tiles-b.fq.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "config"
                    },
                    "value": {
                      "class": "File",
                      "location": "settings.cfg"
                    }
                  },
                  {
                    "ref": {
                      "input": "destination"
                    },
                    "value": "draft.fa"
                  },
                  {
                    "ref": {
                      "input": "min_read"
                    },
                    "value": 6500
                  },
                  {
                    "ref": {
                      "input": "min_ovlp"
                    },
                    "value": 6000
                  },
                  {
                    "ref": {
                      "input": "kmer"
                    },
                    "value": 17
                  },
                  {
                    "ref": {
                      "input": "genome_size"
                    },
                    "value": 48000
                  },
                  {
                    "ref": {
                      "input": "log"
                    },
                    "value": "module.log"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  }
                ]
              },
              {
                "key": "short-mode",
                "doc": "Use native short mode and uneven-coverage handling for the same artificial read files.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "tiles-a.fq.gz"
                      },
                      {
                        "class": "File",
                        "location": "tiles-b.fq.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "config"
                    },
                    "value": {
                      "class": "File",
                      "location": "settings.cfg"
                    }
                  },
                  {
                    "ref": {
                      "input": "destination"
                    },
                    "value": "draft.fa"
                  },
                  {
                    "ref": {
                      "input": "short"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "meta"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "debug"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "extra_params"
                    },
                    "value": "low_cutoff_warning=0"
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/assemble/main_assemble.cpp",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/modules-02/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/common/config.h",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/common/logger.h"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The module writes its products to named paths. The tested runs left stdout empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/assemble/main_assemble.cpp",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/modules-02/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/common/config.h",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/common/logger.h"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Native progress, warnings or errors can appear here. Module help is also on this stream.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/assemble/main_assemble.cpp",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/modules-02/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/common/config.h",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/common/logger.h"
            ]
          },
          {
            "key": "products",
            "label": "Native module products",
            "doc": "The requested FASTA contains the draft disjointigs.",
            "kind": "file",
            "quantity": "one-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/assemble/main_assemble.cpp",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/modules-02/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/common/config.h",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/common/logger.h"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "partial",
          "basis": "The named products and safe job-relative collection scope are documented; filesystem content is verified separately."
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
      "id": "#module-repeat",
      "class": "CommandLineTool",
      "label": "Build and resolve the repeat graph",
      "doc": "Select this native Flye module for prepared inputs. Use flye-modules repeat -h to inspect its help; the printed flye-* usage label is not a separate executable in this package.",
      "baseCommand": [
        "taf-flye",
        "flye-modules",
        "repeat"
      ],
      "inputs": [
        {
          "id": "reads",
          "label": "Read files for the native module",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--reads",
            "itemSeparator": ","
          },
          "doc": "Purpose: Read the original datasets used to build or support this graph.\nValue: An ordered list of one or more FASTA/FASTQ paths. The module receives one comma-joined argument.\nIf omitted: Supply the original reads.\nConditions: Keep the same files and order for matching graph dumps. Use paths without commas, spaces or shell metacharacters.\nExample: Select tiles-a.fq.gz followed by tiles-b.fq.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--reads"
          }
        },
        {
          "id": "config",
          "label": "Native assembly configuration",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--config",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load this build's settings before applying optional overrides.\nValue: One Flye key=value configuration file. Any %include file is resolved relative to the containing configuration.\nIf omitted: The module requires a configuration.\nConditions: Stage all include files at their expected names, or use a self-contained configuration such as the example.\nExample: Select settings.cfg.",
          "taffish:cli": {
            "origin": "local",
            "long": "--config"
          }
        },
        {
          "id": "disjointigs",
          "label": "Disjointig sequences",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "prefix": "--disjointigs",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Seed the repeat graph with the previous stage's disjointig or consensus sequences.\nValue: One readable FASTA from the matching assembly.\nIf omitted: Supply this file for the selected module.\nConditions: Use matching inputs from the same run or release.\nExample: Select disjointigs.fa.",
          "taffish:cli": {
            "origin": "local",
            "long": "--disjointigs"
          }
        },
        {
          "id": "destination",
          "label": "Existing output directory",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 8,
            "prefix": "--out-dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the module's named graph, alignment or contig files here.\nValue: An existing writable directory path. Use . for the private job working directory.\nIf omitted: The directory is required.\nConditions: The module opens files inside this directory. Existing result files with the same names can be replaced.\nExample: Pass --out-dir . in a fresh working directory.",
          "taffish:cli": {
            "origin": "local",
            "long": "--out-dir"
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
            "position": 9,
            "prefix": "--threads"
          },
          "doc": "Purpose: Set the number of native worker threads.\nValue: A count of workers as an integer.\nIf omitted: The module uses one thread.\nConditions: Use a positive count that the runtime can provide. The Python frontend's range check is separate.\nExample: Pass --threads 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--threads"
          }
        },
        {
          "id": "log",
          "label": "Append a module log",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--log",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Append native diagnostic messages to a named log file.\nValue: A writable file path.\nIf omitted: Diagnostics go to the active terminal stream.\nConditions: The parent directory must exist. An existing log is appended to.\nExample: Pass --log module.log.",
          "taffish:cli": {
            "origin": "local",
            "long": "--log"
          }
        },
        {
          "id": "kmer",
          "label": "Native k-mer length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--kmer"
          },
          "doc": "Purpose: Override the sequence word length taken from the assembly configuration.\nValue: Integer count of bases.\nIf omitted: Read kmer_size from the selected configuration. The HiFi example file specifies 17.\nConditions: Use a value supported by the configuration and compiled binary.\nExample: Pass --kmer 17 with settings.cfg.",
          "taffish:cli": {
            "origin": "local",
            "long": "--kmer"
          }
        },
        {
          "id": "min_ovlp",
          "label": "Native overlap threshold",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--min-ovlp"
          },
          "doc": "Purpose: Set the overlap length supplied to this module.\nValue: Integer number of bases.\nIf omitted: The direct invocation initializes it to 5000.\nConditions: Use values appropriate to the preceding graph inputs and configuration.\nExample: Pass --min-ovlp 6000.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-ovlp"
          }
        },
        {
          "id": "extra_params",
          "label": "Native configuration overrides",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--extra-params",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Apply additional key=value settings after loading the configuration.\nValue: A comma-separated string of assignments, with no spaces around commas.\nIf omitted: Use the selected configuration as loaded.\nConditions: Keys and values must be appropriate for this release.\nExample: Pass --extra-params low_cutoff_warning=0.",
          "taffish:cli": {
            "origin": "local",
            "long": "--extra-params"
          }
        },
        {
          "id": "debug",
          "label": "Verbose native diagnostics",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--debug"
          },
          "doc": "Purpose: Include detailed native debugging messages.\nValue: A switch without an argument.\nIf omitted: Use normal console verbosity.\nConditions: A named --log can receive additional output.\nExample: Enable --debug.",
          "taffish:cli": {
            "origin": "local",
            "long": "--debug"
          }
        },
        {
          "id": "meta",
          "label": "Uneven coverage",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--meta"
          },
          "doc": "Purpose: Select native processing for uneven coverage.\nValue: A switch with no argument.\nIf omitted: Use ordinary coverage settings.\nConditions: This setting applies only to the selected native module.\nExample: Enable --meta.",
          "taffish:cli": {
            "origin": "local",
            "long": "--meta"
          }
        },
        {
          "id": "keep_haplotypes",
          "label": "Retain alternative graph paths",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "--keep-haplotypes"
          },
          "doc": "Purpose: Retain alternative haplotype paths during repeat resolution.\nValue: A switch with no argument.\nIf omitted: Use the normal graph-collapse behavior.\nConditions: This setting applies only to the selected native module.\nExample: Enable --keep-haplotypes.",
          "taffish:cli": {
            "origin": "local",
            "long": "--keep-haplotypes"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The module writes its products to named paths. The tested runs left stdout empty.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Native progress, warnings or errors can appear here. Module help is also on this stream.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "module_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Named module products",
          "doc": "Collect the listed stage files at the job root or one directory below it. Some graph outputs depend on the configuration.",
          "outputBinding": {
            "glob": [
              "repeat_graph_dump",
              "*/repeat_graph_dump",
              "repeat_graph_edges.fasta",
              "*/repeat_graph_edges.fasta",
              "read_alignment_dump",
              "*/read_alignment_dump",
              "graph_before_rr.gv",
              "*/graph_before_rr.gv",
              "graph_before_rr.fasta",
              "*/graph_before_rr.fasta",
              "graph_before_rr.gfa",
              "*/graph_before_rr.gfa",
              "graph_after_rr.gv",
              "*/graph_after_rr.gv"
            ]
          }
        },
        {
          "id": "module_logs",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Module log files",
          "doc": "Collect .log files at the job root or one directory below it.",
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
          "doc": "Leave stdin unused. All data inputs are named resources."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The module writes its products to named paths. The tested runs left stdout empty."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Native progress, warnings or errors can appear here. Module help is also on this stream."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "A differently named log or nested/external destination must be retrieved at its actual path."
        ],
        "basis": "Default named products and streams are collected. Additional filesystem output is described at its native location."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf"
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
                "input": "reads"
              },
              {
                "input": "config"
              },
              {
                "input": "disjointigs"
              },
              {
                "input": "destination"
              },
              {
                "input": "threads"
              },
              {
                "input": "log"
              },
              {
                "input": "kmer"
              },
              {
                "input": "min_ovlp"
              },
              {
                "input": "extra_params"
              },
              {
                "input": "debug"
              },
              {
                "input": "meta"
              },
              {
                "input": "keep_haplotypes"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "nonempty-reads",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "reads"
              },
              "min": 1
            },
            "doc": "Supply at least one read file for the comma-joined native value.",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/repeat_graph/main_repeat.cpp",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/modules-02/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/common/config.h",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/common/logger.h"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "run",
            "label": "Build and resolve the repeat graph",
            "doc": "Supply the disjointigs and original reads. The named graph dump, edges and read alignment belong together for the next module.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "reads"
              },
              {
                "input": "config"
              },
              {
                "input": "disjointigs"
              },
              {
                "input": "destination"
              },
              {
                "input": "keep_haplotypes"
              },
              {
                "input": "meta"
              },
              {
                "input": "min_ovlp"
              },
              {
                "input": "kmer"
              },
              {
                "input": "threads"
              },
              {
                "input": "log"
              },
              {
                "input": "debug"
              },
              {
                "input": "extra_params"
              }
            ],
            "common": [
              {
                "input": "reads"
              },
              {
                "input": "config"
              },
              {
                "input": "disjointigs"
              },
              {
                "input": "destination"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the disjointigs and original reads. The named graph dump, edges and read alignment belong together for the next module.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "tiles-a.fq.gz"
                      },
                      {
                        "class": "File",
                        "location": "tiles-b.fq.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "config"
                    },
                    "value": {
                      "class": "File",
                      "location": "settings.cfg"
                    }
                  },
                  {
                    "ref": {
                      "input": "disjointigs"
                    },
                    "value": {
                      "class": "File",
                      "location": "disjointigs.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "destination"
                    },
                    "value": "."
                  }
                ]
              },
              {
                "key": "graph-options",
                "doc": "Retain alternate paths, set the overlap, and record the native messages.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "tiles-a.fq.gz"
                      },
                      {
                        "class": "File",
                        "location": "tiles-b.fq.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "config"
                    },
                    "value": {
                      "class": "File",
                      "location": "settings.cfg"
                    }
                  },
                  {
                    "ref": {
                      "input": "disjointigs"
                    },
                    "value": {
                      "class": "File",
                      "location": "disjointigs.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "destination"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "keep_haplotypes"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "meta"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "min_ovlp"
                    },
                    "value": 6000
                  },
                  {
                    "ref": {
                      "input": "kmer"
                    },
                    "value": 17
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "log"
                    },
                    "value": "module.log"
                  },
                  {
                    "ref": {
                      "input": "debug"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "extra_params"
                    },
                    "value": "low_cutoff_warning=0"
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/repeat_graph/main_repeat.cpp",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/modules-02/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/common/config.h",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/common/logger.h"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The module writes its products to named paths. The tested runs left stdout empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/repeat_graph/main_repeat.cpp",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/modules-02/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/common/config.h",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/common/logger.h"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Native progress, warnings or errors can appear here. Module help is also on this stream.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/repeat_graph/main_repeat.cpp",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/modules-02/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/common/config.h",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/common/logger.h"
            ]
          },
          {
            "key": "products",
            "label": "Native module products",
            "doc": "Inspect repeat_graph_dump, repeat_graph_edges.fasta, read_alignment_dump, graph_before_rr.gv, graph_before_rr.fasta, graph_before_rr.gfa, graph_after_rr.gv in the chosen existing output directory. Each dump and alignment belongs to that same run.",
            "kind": "file",
            "quantity": "one-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/repeat_graph/main_repeat.cpp",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/modules-02/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/common/config.h",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/common/logger.h"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "partial",
          "basis": "The named products and safe job-relative collection scope are documented; filesystem content is verified separately."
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
      "id": "#module-contigger",
      "class": "CommandLineTool",
      "label": "Generate contigs from a resolved graph",
      "doc": "Select this native Flye module for prepared inputs. Use flye-modules contigger -h to inspect its help; the printed flye-* usage label is not a separate executable in this package.",
      "baseCommand": [
        "taf-flye",
        "flye-modules",
        "contigger"
      ],
      "inputs": [
        {
          "id": "reads",
          "label": "Read files for the native module",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--reads",
            "itemSeparator": ","
          },
          "doc": "Purpose: Read the original datasets used to build or support this graph.\nValue: An ordered list of one or more FASTA/FASTQ paths. The module receives one comma-joined argument.\nIf omitted: Supply the original reads.\nConditions: Keep the same files and order for matching graph dumps. Use paths without commas, spaces or shell metacharacters.\nExample: Select tiles-a.fq.gz followed by tiles-b.fq.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--reads"
          }
        },
        {
          "id": "config",
          "label": "Native assembly configuration",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--config",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load this build's settings before applying optional overrides.\nValue: One Flye key=value configuration file. Any %include file is resolved relative to the containing configuration.\nIf omitted: The module requires a configuration.\nConditions: Stage all include files at their expected names, or use a self-contained configuration such as the example.\nExample: Select settings.cfg.",
          "taffish:cli": {
            "origin": "local",
            "long": "--config"
          }
        },
        {
          "id": "graph_edges",
          "label": "Graph edge sequences",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "prefix": "--graph-edges",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the edge sequences named by the repeat-graph dump.\nValue: One FASTA from the matching repeat stage.\nIf omitted: Supply this file for the selected module.\nConditions: Use matching inputs from the same run or release.\nExample: Select edges.fa.",
          "taffish:cli": {
            "origin": "local",
            "long": "--graph-edges"
          }
        },
        {
          "id": "repeat_graph",
          "label": "Serialized repeat graph",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--repeat-graph",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load the resolved graph topology for contig generation.\nValue: Flye repeat_graph_dump from the same repeat invocation.\nIf omitted: Supply this file for the selected module.\nConditions: Use matching inputs from the same run or release.\nExample: Select repeat_graph_dump.",
          "taffish:cli": {
            "origin": "local",
            "long": "--repeat-graph"
          }
        },
        {
          "id": "graph_aln",
          "label": "Read-to-graph alignments",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--graph-aln",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load the alignments used to resolve and traverse the supplied graph.\nValue: Flye read_alignment_dump from the same repeat invocation.\nIf omitted: Supply this file for the selected module.\nConditions: Use matching inputs from the same run or release.\nExample: Select read_alignment_dump.",
          "taffish:cli": {
            "origin": "local",
            "long": "--graph-aln"
          }
        },
        {
          "id": "destination",
          "label": "Existing output directory",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 8,
            "prefix": "--out-dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the module's named graph, alignment or contig files here.\nValue: An existing writable directory path. Use . for the private job working directory.\nIf omitted: The directory is required.\nConditions: The module opens files inside this directory. Existing result files with the same names can be replaced.\nExample: Pass --out-dir . in a fresh working directory.",
          "taffish:cli": {
            "origin": "local",
            "long": "--out-dir"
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
            "position": 9,
            "prefix": "--threads"
          },
          "doc": "Purpose: Set the number of native worker threads.\nValue: A count of workers as an integer.\nIf omitted: The module uses one thread.\nConditions: Use a positive count that the runtime can provide. The Python frontend's range check is separate.\nExample: Pass --threads 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--threads"
          }
        },
        {
          "id": "log",
          "label": "Append a module log",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--log",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Append native diagnostic messages to a named log file.\nValue: A writable file path.\nIf omitted: Diagnostics go to the active terminal stream.\nConditions: The parent directory must exist. An existing log is appended to.\nExample: Pass --log module.log.",
          "taffish:cli": {
            "origin": "local",
            "long": "--log"
          }
        },
        {
          "id": "kmer",
          "label": "Native k-mer length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--kmer"
          },
          "doc": "Purpose: Override the sequence word length taken from the assembly configuration.\nValue: Integer count of bases.\nIf omitted: Read kmer_size from the selected configuration. The HiFi example file specifies 17.\nConditions: Use a value supported by the configuration and compiled binary.\nExample: Pass --kmer 17 with settings.cfg.",
          "taffish:cli": {
            "origin": "local",
            "long": "--kmer"
          }
        },
        {
          "id": "min_ovlp",
          "label": "Native overlap threshold",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--min-ovlp"
          },
          "doc": "Purpose: Set the overlap length supplied to this module.\nValue: Integer number of bases.\nIf omitted: The direct invocation initializes it to 5000.\nConditions: Use values appropriate to the preceding graph inputs and configuration.\nExample: Pass --min-ovlp 6000.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-ovlp"
          }
        },
        {
          "id": "extra_params",
          "label": "Native configuration overrides",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--extra-params",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Apply additional key=value settings after loading the configuration.\nValue: A comma-separated string of assignments, with no spaces around commas.\nIf omitted: Use the selected configuration as loaded.\nConditions: Keys and values must be appropriate for this release.\nExample: Pass --extra-params low_cutoff_warning=0.",
          "taffish:cli": {
            "origin": "local",
            "long": "--extra-params"
          }
        },
        {
          "id": "debug",
          "label": "Verbose native diagnostics",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--debug"
          },
          "doc": "Purpose: Include detailed native debugging messages.\nValue: A switch without an argument.\nIf omitted: Use normal console verbosity.\nConditions: A named --log can receive additional output.\nExample: Enable --debug.",
          "taffish:cli": {
            "origin": "local",
            "long": "--debug"
          }
        },
        {
          "id": "no_scaffold",
          "label": "Disable scaffold links",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--no-scaffold"
          },
          "doc": "Purpose: Disable scaffold connection generation.\nValue: A switch with no argument.\nIf omitted: The module attempts to report available scaffold connections.\nConditions: This setting applies only to the selected native module.\nExample: Enable --no-scaffold.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-scaffold"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The module writes its products to named paths. The tested runs left stdout empty.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Native progress, warnings or errors can appear here. Module help is also on this stream.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "module_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Named module products",
          "doc": "Collect the listed stage files at the job root or one directory below it. Some graph outputs depend on the configuration.",
          "outputBinding": {
            "glob": [
              "contigs.fasta",
              "*/contigs.fasta",
              "contigs_stats.txt",
              "*/contigs_stats.txt",
              "graph_final.gv",
              "*/graph_final.gv",
              "graph_final.fasta",
              "*/graph_final.fasta",
              "graph_final.gfa",
              "*/graph_final.gfa",
              "scaffolds_links.txt",
              "*/scaffolds_links.txt"
            ]
          }
        },
        {
          "id": "module_logs",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Module log files",
          "doc": "Collect .log files at the job root or one directory below it.",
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
          "doc": "Leave stdin unused. All data inputs are named resources."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The module writes its products to named paths. The tested runs left stdout empty."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Native progress, warnings or errors can appear here. Module help is also on this stream."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "A differently named log or nested/external destination must be retrieved at its actual path."
        ],
        "basis": "Default named products and streams are collected. Additional filesystem output is described at its native location."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf"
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
                "input": "reads"
              },
              {
                "input": "config"
              },
              {
                "input": "graph_edges"
              },
              {
                "input": "repeat_graph"
              },
              {
                "input": "graph_aln"
              },
              {
                "input": "destination"
              },
              {
                "input": "threads"
              },
              {
                "input": "log"
              },
              {
                "input": "kmer"
              },
              {
                "input": "min_ovlp"
              },
              {
                "input": "extra_params"
              },
              {
                "input": "debug"
              },
              {
                "input": "no_scaffold"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "nonempty-reads",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "reads"
              },
              "min": 1
            },
            "doc": "Supply at least one read file for the comma-joined native value.",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/contigger/main_contigger.cpp",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/modules-02/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/common/config.h",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/common/logger.h"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "run",
            "label": "Generate contigs from a resolved graph",
            "doc": "Select the three files from the same repeat-stage run, original reads and matching configuration. Read contigs.fasta and contigs_stats.txt in the existing output directory.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "reads"
              },
              {
                "input": "config"
              },
              {
                "input": "graph_edges"
              },
              {
                "input": "repeat_graph"
              },
              {
                "input": "graph_aln"
              },
              {
                "input": "destination"
              },
              {
                "input": "no_scaffold"
              },
              {
                "input": "min_ovlp"
              },
              {
                "input": "kmer"
              },
              {
                "input": "threads"
              },
              {
                "input": "log"
              },
              {
                "input": "debug"
              },
              {
                "input": "extra_params"
              }
            ],
            "common": [
              {
                "input": "reads"
              },
              {
                "input": "config"
              },
              {
                "input": "graph_edges"
              },
              {
                "input": "repeat_graph"
              },
              {
                "input": "graph_aln"
              },
              {
                "input": "destination"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select the three files from the same repeat-stage run, original reads and matching configuration. Read contigs.fasta and contigs_stats.txt in the existing output directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "tiles-a.fq.gz"
                      },
                      {
                        "class": "File",
                        "location": "tiles-b.fq.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "config"
                    },
                    "value": {
                      "class": "File",
                      "location": "settings.cfg"
                    }
                  },
                  {
                    "ref": {
                      "input": "graph_edges"
                    },
                    "value": {
                      "class": "File",
                      "location": "edges.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "repeat_graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "repeat_graph_dump"
                    }
                  },
                  {
                    "ref": {
                      "input": "graph_aln"
                    },
                    "value": {
                      "class": "File",
                      "location": "read_alignment_dump"
                    }
                  },
                  {
                    "ref": {
                      "input": "destination"
                    },
                    "value": "."
                  }
                ]
              },
              {
                "key": "no-links",
                "doc": "Request an empty scaffold-links file alongside the contigs and graph.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "tiles-a.fq.gz"
                      },
                      {
                        "class": "File",
                        "location": "tiles-b.fq.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "config"
                    },
                    "value": {
                      "class": "File",
                      "location": "settings.cfg"
                    }
                  },
                  {
                    "ref": {
                      "input": "graph_edges"
                    },
                    "value": {
                      "class": "File",
                      "location": "edges.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "repeat_graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "repeat_graph_dump"
                    }
                  },
                  {
                    "ref": {
                      "input": "graph_aln"
                    },
                    "value": {
                      "class": "File",
                      "location": "read_alignment_dump"
                    }
                  },
                  {
                    "ref": {
                      "input": "destination"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "no_scaffold"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "min_ovlp"
                    },
                    "value": 6000
                  },
                  {
                    "ref": {
                      "input": "kmer"
                    },
                    "value": 17
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "log"
                    },
                    "value": "module.log"
                  },
                  {
                    "ref": {
                      "input": "debug"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "extra_params"
                    },
                    "value": "low_cutoff_warning=0"
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/contigger/main_contigger.cpp",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/modules-02/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/common/config.h",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/common/logger.h"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The module writes its products to named paths. The tested runs left stdout empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/contigger/main_contigger.cpp",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/modules-02/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/common/config.h",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/common/logger.h"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Native progress, warnings or errors can appear here. Module help is also on this stream.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/contigger/main_contigger.cpp",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/modules-02/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/common/config.h",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/common/logger.h"
            ]
          },
          {
            "key": "products",
            "label": "Native module products",
            "doc": "Inspect contigs.fasta, contigs_stats.txt, graph_final.gv, graph_final.fasta, graph_final.gfa, scaffolds_links.txt in the chosen existing output directory. Each dump and alignment belongs to that same run.",
            "kind": "file",
            "quantity": "one-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/contigger/main_contigger.cpp",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/modules-02/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/common/config.h",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/common/logger.h"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "partial",
          "basis": "The named products and safe job-relative collection scope are documented; filesystem content is verified separately."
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
      "id": "#module-polisher",
      "class": "CommandLineTool",
      "label": "Compute consensus for prepared bubbles",
      "doc": "Select this native Flye module for prepared inputs. Use flye-modules polisher -h to inspect its help; the printed flye-* usage label is not a separate executable in this package.",
      "baseCommand": [
        "taf-flye",
        "flye-modules",
        "polisher"
      ],
      "inputs": [
        {
          "id": "bubbles",
          "label": "Polishing bubbles",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "prefix": "--bubbles",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the target pieces and supporting branches used for native consensus.\nValue: Flye's internal bubble format with contig name, position, branch count, subposition, candidate and numbered branches.\nIf omitted: Supply this file for the selected module.\nConditions: Use matching inputs from the same run or release.\nExample: Select bubbles.fa.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bubbles"
          }
        },
        {
          "id": "subs_mat",
          "label": "Substitution scoring matrix",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--subs-mat",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Score candidate substitutions for this polishing run.\nValue: A readable Flye substitution matrix matching the intended platform.\nIf omitted: Supply this file for the selected module.\nConditions: Use matching inputs from the same run or release.\nExample: Select pacbio_chm13_substitutions.mat.",
          "taffish:cli": {
            "origin": "local",
            "long": "--subs-mat"
          }
        },
        {
          "id": "hopo_mat",
          "label": "Homopolymer scoring matrix",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--hopo-mat",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Provide the homopolymer error model loaded by the polishing module.\nValue: A readable Flye homopolymer matrix matching the substitution matrix.\nIf omitted: Supply this file for the selected module.\nConditions: Use matching inputs from the same run or release.\nExample: Select pacbio_chm13_homopolymers.mat.",
          "taffish:cli": {
            "origin": "local",
            "long": "--hopo-mat"
          }
        },
        {
          "id": "destination",
          "label": "Named native output",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 8,
            "prefix": "--out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the computed consensus for each bubble with its placement header.\nValue: A writable output filename.\nIf omitted: The output filename is required.\nConditions: The parent directory must exist. An existing output can be replaced.\nExample: Write bubble-consensus.fa.",
          "taffish:cli": {
            "origin": "local",
            "long": "--out"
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
            "position": 9,
            "prefix": "--threads"
          },
          "doc": "Purpose: Set the number of native worker threads.\nValue: A count of workers as an integer.\nIf omitted: The module uses one thread.\nConditions: Use a positive count that the runtime can provide. The Python frontend's range check is separate.\nExample: Pass --threads 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--threads"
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
            "position": 10,
            "prefix": "--quiet"
          },
          "doc": "Purpose: Suppress the native polishing progress indicator.\nValue: A switch without a value.\nIf omitted: Progress can appear on stderr.\nConditions: Diagnostics can still be produced.\nExample: Enable --quiet.",
          "taffish:cli": {
            "origin": "local",
            "long": "--quiet"
          }
        },
        {
          "id": "enable_hopo",
          "label": "Enable homopolymer scoring",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--enable-hopo"
          },
          "doc": "Purpose: Include the supplied homopolymer model in bubble polishing.\nValue: A switch without a value.\nIf omitted: The extra homopolymer model is disabled.\nConditions: The matrix arguments are required in either mode.\nExample: Enable --enable-hopo.",
          "taffish:cli": {
            "origin": "local",
            "long": "--enable-hopo"
          }
        },
        {
          "id": "debug",
          "label": "Write native polishing details",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--debug"
          },
          "doc": "Purpose: Write the native per-bubble details to a file in the working directory.\nValue: A switch without a value.\nIf omitted: The module produces no verbose side file.\nConditions: This binary uses a one-byte filename (hex 01). Use a private writable working directory. Ordinary output collection returns the named consensus.\nExample: Enable --debug.",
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
          "doc": "The module writes its products to named paths. The tested runs left stdout empty.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Native progress, warnings or errors can appear here. Module help is also on this stream.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "native_product",
          "type": "File",
          "label": "Named native result",
          "doc": "The file named by the required output argument, relative to the job directory.",
          "outputBinding": {
            "glob": "$(inputs.destination)"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. All data inputs are named resources."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The module writes its products to named paths. The tested runs left stdout empty."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Native progress, warnings or errors can appear here. Module help is also on this stream."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "The verbose side file with the one-byte name 0x01 is documented and kept outside ordinary CWL collection."
        ],
        "basis": "Default named products and streams are collected. Additional filesystem output is described at its native location."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf"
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
                "input": "bubbles"
              },
              {
                "input": "subs_mat"
              },
              {
                "input": "hopo_mat"
              },
              {
                "input": "destination"
              },
              {
                "input": "threads"
              },
              {
                "input": "quiet"
              },
              {
                "input": "enable_hopo"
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
            "key": "run",
            "label": "Compute consensus for prepared bubbles",
            "doc": "Read prepared bubble records and both scoring matrices. The named output contains each bubble's placement header and computed sequence.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "bubbles"
              },
              {
                "input": "subs_mat"
              },
              {
                "input": "hopo_mat"
              },
              {
                "input": "destination"
              },
              {
                "input": "quiet"
              },
              {
                "input": "enable_hopo"
              },
              {
                "input": "debug"
              },
              {
                "input": "threads"
              }
            ],
            "common": [
              {
                "input": "bubbles"
              },
              {
                "input": "subs_mat"
              },
              {
                "input": "hopo_mat"
              },
              {
                "input": "destination"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read prepared bubble records and both scoring matrices. The named output contains each bubble's placement header and computed sequence.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bubbles"
                    },
                    "value": {
                      "class": "File",
                      "location": "bubbles.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "subs_mat"
                    },
                    "value": {
                      "class": "File",
                      "location": "pacbio_chm13_substitutions.mat"
                    }
                  },
                  {
                    "ref": {
                      "input": "hopo_mat"
                    },
                    "value": {
                      "class": "File",
                      "location": "pacbio_chm13_homopolymers.mat"
                    }
                  },
                  {
                    "ref": {
                      "input": "destination"
                    },
                    "value": "bubble-consensus.fa"
                  }
                ]
              },
              {
                "key": "verbose",
                "doc": "Polish one artificial bubble with the homopolymer model. Read the consensus and the verbose side file; progress is suppressed.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bubbles"
                    },
                    "value": {
                      "class": "File",
                      "location": "bubbles.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "subs_mat"
                    },
                    "value": {
                      "class": "File",
                      "location": "pacbio_chm13_substitutions.mat"
                    }
                  },
                  {
                    "ref": {
                      "input": "hopo_mat"
                    },
                    "value": {
                      "class": "File",
                      "location": "pacbio_chm13_homopolymers.mat"
                    }
                  },
                  {
                    "ref": {
                      "input": "destination"
                    },
                    "value": "bubble-consensus.fa"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "enable_hopo"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "debug"
                    },
                    "value": true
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
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/polishing/main_polisher.cpp",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/modules-02/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/polishing/bubble_processor.cpp"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The module writes its products to named paths. The tested runs left stdout empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/polishing/main_polisher.cpp",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/modules-02/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/polishing/bubble_processor.cpp"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Native progress, warnings or errors can appear here. Module help is also on this stream.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/polishing/main_polisher.cpp",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/modules-02/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/polishing/bubble_processor.cpp"
            ]
          },
          {
            "key": "products",
            "label": "Native module products",
            "doc": "Each output record carries the original contig, position, branch count and subposition, followed by its polished bubble sequence.",
            "kind": "file",
            "quantity": "one-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/polishing/main_polisher.cpp",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/modules-02/result.json",
              "../../../../../../logs/bio/tools/flye/2.9.6-r1/rev-1/source/upstream/src/polishing/bubble_processor.cpp"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "partial",
          "basis": "The named products and safe job-relative collection scope are documented; filesystem content is verified separately."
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
