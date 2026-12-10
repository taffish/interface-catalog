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
  "taffish:entryBasis": "The release installs freebayes, bamleftalign and seven FreeBayes project scripts on PATH. All nine have task forms. A tenth user tool, split_ref_by_bai_datasize.py, is shipped under /opt/freebayes/share/freebayes/scripts and is recommended in the FreeBayes manual. Both indexed images lack its NumPy and SciPy dependencies. The Snakemake R fragment and build-time version writer are upstream source materials. Independently packaged dependencies have their own command help.",
  "taffish:app": {
    "repository": "https://github.com/taffish/freebayes",
    "name": "freebayes",
    "version": "1.3.10-r2",
    "command": "taf-freebayes"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a FreeBayes task",
      "doc": "Use the call forms for a FASTA and aligned files, a path list, or a finite BAM stream. Choose the named-output form to collect a VCF under a chosen filename. Use the parallel form and region helpers for indexed alignments split into intervals. Other forms left-align BAM, set SAM read groups, retain a VCF header, generate scripts or compress and index a VCF. The upstream BAI-based splitting script requires Python packages missing from this release.",
      "baseCommand": [
        "taf-freebayes",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The tagged wrapper prints its guide and example invocations on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "This query normally leaves stderr empty.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "This task reads named resources or takes no data. Leave stdin unused."
        },
        "stdout": {
          "role": "data",
          "doc": "The tagged wrapper prints its guide and example invocations on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "This query normally leaves stderr empty."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Tagged launcher, fixed upstream implementation and native products on both indexed platforms.",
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
          "evidence": "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#release",
            "#preview",
            "#help-caller",
            "#version-caller",
            "#help-leftalign",
            "#help-regions",
            "#call",
            "#call-named",
            "#call-stream",
            "#call-stream-named",
            "#parallel",
            "#left-align",
            "#region-list",
            "#region-beds",
            "#depth-regions",
            "#first-header",
            "#compress-index",
            "#region-scripts",
            "#add-read-group"
          ]
        },
        "aliases": [],
        "groups": [],
        "rules": [],
        "scenarios": [
          {
            "key": "show",
            "label": "Choose a FreeBayes task",
            "doc": "Use the call forms for a FASTA and aligned files, a path list, or a finite BAM stream. Choose the named-output form to collect a VCF under a chosen filename. Use the parallel form and region helpers for indexed alignments split into intervals. Other forms left-align BAM, set SAM read groups, retain a VCF header, generate scripts or compress and index a VCF. The upstream BAI-based splitting script requires Python packages missing from this release.",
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
                "doc": "Use the call forms for a FASTA and aligned files, a path list, or a finite BAM stream. Choose the named-output form to collect a VCF under a chosen filename. Use the parallel form and region helpers for indexed alignments split into intervals. Other forms left-align BAM, set SAM read groups, retain a VCF header, generate scripts or compress and index a VCF. The upstream BAI-based splitting script requires Python packages missing from this release.",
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
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The tagged wrapper prints its guide and example invocations on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "This query normally leaves stderr empty.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the listed tasks. File contents, shared paths and runtime availability need checks in the caller's environment."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#release",
      "class": "CommandLineTool",
      "label": "Identify the packaged release",
      "doc": "Query the outer launcher with --version or -v. No files or data stream are needed.",
      "baseCommand": [
        "taf-freebayes",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the packaged version, kind and repository on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "This query normally leaves stderr empty.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "This task reads named resources or takes no data. Leave stdin unused."
        },
        "stdout": {
          "role": "data",
          "doc": "Read the packaged version, kind and repository on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "This query normally leaves stderr empty."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Tagged launcher, fixed upstream implementation and native products on both indexed platforms.",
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
          "evidence": "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf"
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
            "label": "Identify the packaged release",
            "doc": "Query the outer launcher with --version or -v. No files or data stream are needed.",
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
                "doc": "Query the outer launcher with --version or -v. No files or data stream are needed.",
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
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/host---version/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the packaged version, kind and repository on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/host---version/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "This query normally leaves stderr empty.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/host---version/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the listed tasks. File contents, shared paths and runtime availability need checks in the caller's environment."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#preview",
      "class": "CommandLineTool",
      "label": "Preview the default launch",
      "doc": "Print the generated backend command for the default FreeBayes executable. A manual preview can append a real subcommand and its arguments after --compile.",
      "baseCommand": [
        "taf-freebayes",
        "--compile"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The compiled script names the package image and the native freebayes executable.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "This query normally leaves stderr empty.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "This task reads named resources or takes no data. Leave stdin unused."
        },
        "stdout": {
          "role": "data",
          "doc": "The compiled script names the package image and the native freebayes executable."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "This query normally leaves stderr empty."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Tagged launcher, fixed upstream implementation and native products on both indexed platforms.",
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
          "evidence": "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf"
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
            "label": "Preview the default launch",
            "doc": "Print the generated backend command for the default FreeBayes executable. A manual preview can append a real subcommand and its arguments after --compile.",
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
                "doc": "Print the generated backend command for the default FreeBayes executable. A manual preview can append a real subcommand and its arguments after --compile.",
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
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/docker/default/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The compiled script names the package image and the native freebayes executable.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/docker/default/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "This query normally leaves stderr empty.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/docker/default/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the listed tasks. File contents, shared paths and runtime availability need checks in the caller's environment."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#help-caller",
      "class": "CommandLineTool",
      "label": "Read the full native option reference",
      "doc": "Read the native caller's option reference and worked examples, including advanced controls beyond these forms.",
      "baseCommand": [
        "taf-freebayes",
        "freebayes",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "FreeBayes prints its help on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "This query normally leaves stderr empty.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "This task reads named resources or takes no data. Leave stdin unused."
        },
        "stdout": {
          "role": "data",
          "doc": "FreeBayes prints its help on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "This query normally leaves stderr empty."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Tagged launcher, fixed upstream implementation and native products on both indexed platforms.",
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
          "evidence": "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf"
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
            "label": "Read the full native option reference",
            "doc": "Read the native caller's option reference and worked examples, including advanced controls beyond these forms.",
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
                "doc": "Read the native caller's option reference and worked examples, including advanced controls beyond these forms.",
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
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "FreeBayes prints its help on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "This query normally leaves stderr empty.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the listed tasks. File contents, shared paths and runtime availability need checks in the caller's environment."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#version-caller",
      "class": "CommandLineTool",
      "label": "Read the upstream version",
      "doc": "Read the upstream FreeBayes version string inside the release image.",
      "baseCommand": [
        "taf-freebayes",
        "freebayes",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The native program prints version v1.3.10.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "This query normally leaves stderr empty.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "This task reads named resources or takes no data. Leave stdin unused."
        },
        "stdout": {
          "role": "data",
          "doc": "The native program prints version v1.3.10."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "This query normally leaves stderr empty."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Tagged launcher, fixed upstream implementation and native products on both indexed platforms.",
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
          "evidence": "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf"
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
            "doc": "Read the upstream FreeBayes version string inside the release image.",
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
                "doc": "Read the upstream FreeBayes version string inside the release image.",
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
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-version/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The native program prints version v1.3.10.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-version/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "This query normally leaves stderr empty.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-version/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the listed tasks. File contents, shared paths and runtime availability need checks in the caller's environment."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#help-leftalign",
      "class": "CommandLineTool",
      "label": "Read BAM left-alignment usage",
      "doc": "Open the native bamleftalign usage without reading BAM data. Read stderr for this query.",
      "baseCommand": [
        "taf-freebayes",
        "bamleftalign",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Standard output is empty.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "The bamleftalign arguments and usage are printed on standard error.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "This task reads named resources or takes no data. Leave stdin unused."
        },
        "stdout": {
          "role": "unknown",
          "doc": "Standard output is empty."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The bamleftalign arguments and usage are printed on standard error."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Tagged launcher, fixed upstream implementation and native products on both indexed platforms.",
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
          "evidence": "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf"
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
            "label": "Read BAM left-alignment usage",
            "doc": "Open the native bamleftalign usage without reading BAM data. Read stderr for this query.",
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
                "doc": "Open the native bamleftalign usage without reading BAM data. Read stderr for this query.",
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
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/bamleftalign-help/stderr"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Standard output is empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/bamleftalign-help/stderr"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The bamleftalign arguments and usage are printed on standard error.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/bamleftalign-help/stderr"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the listed tasks. File contents, shared paths and runtime availability need checks in the caller's environment."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#help-regions",
      "class": "CommandLineTool",
      "label": "Read the reference-splitting options",
      "doc": "Read the arguments for selecting contigs, using chunk counts and writing one BED per interval.",
      "baseCommand": [
        "taf-freebayes",
        "fasta_generate_regions.py",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The project's Python script prints its argparse usage.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "This query normally leaves stderr empty.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "This task reads named resources or takes no data. Leave stdin unused."
        },
        "stdout": {
          "role": "data",
          "doc": "The project's Python script prints its argparse usage."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "This query normally leaves stderr empty."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Tagged launcher, fixed upstream implementation and native products on both indexed platforms.",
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
          "evidence": "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf"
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
            "label": "Read the reference-splitting options",
            "doc": "Read the arguments for selecting contigs, using chunk counts and writing one BED per interval.",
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
                "doc": "Read the arguments for selecting contigs, using chunk counts and writing one BED per interval.",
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
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/index-regions-help/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The project's Python script prints its argparse usage.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/index-regions-help/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "This query normally leaves stderr empty.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/index-regions-help/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the listed tasks. File contents, shared paths and runtime availability need checks in the caller's environment."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#call",
      "class": "CommandLineTool",
      "label": "Call from alignment files",
      "doc": "Select one or more aligned files, one explicit --bam, or a text list. All alignments must use the supplied reference and matching read-group names. Whole-reference and interval calls have different index requirements.",
      "baseCommand": [
        "taf-freebayes",
        "freebayes"
      ],
      "inputs": [
        {
          "id": "reference",
          "label": "Reference FASTA",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--fasta-reference",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the sequence used to align the reads.\nValue: One FASTA with contig names and lengths matching the alignments. The index sidecar appends .fai.\nIf omitted: The caller requires this option.\nConditions: Provide the matching .fai when staging a read-only FASTA. FreeBayes tries to create it beside an unindexed reference.\nExample: reference.fa with reference.fa.fai.",
          "taffish:cli": {
            "origin": "local",
            "long": "--fasta-reference",
            "short": "-f"
          },
          "secondaryFiles": [
            {
              "pattern": ".fai",
              "required": false
            }
          ]
        },
        {
          "id": "alignments",
          "label": "Alignment files",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 300,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Call jointly from one or more aligned samples.\nValue: An ordered list of coordinate-sorted BAM or CRAM files, each passed as a separate positional argument.\nIf omitted: Supply alignments by list or by --bam when omitting positional files.\nConditions: Use distinct files and consistent reference and read-group sample names. Region access needs a discoverable index. This release sets the CRAM reference for names ending in cram.\nExample: Use sampleA.bam and sampleB.bam for a joint call.",
          "secondaryFiles": [
            {
              "pattern": ".bai",
              "required": false
            },
            {
              "pattern": "^.bai",
              "required": false
            },
            {
              "pattern": ".csi",
              "required": false
            },
            {
              "pattern": ".crai",
              "required": false
            }
          ]
        },
        {
          "id": "bam",
          "label": "One added alignment",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 50,
            "prefix": "--bam",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Add one explicit alignment to the input set.\nValue: One coordinate-sorted BAM or CRAM file passed with -b or --bam.\nIf omitted: The caller uses the positional files and any BAM list.\nConditions: The same path must not be repeated. For several files use positional alignments or a list.\nExample: sampleA.bam.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bam",
            "short": "-b"
          },
          "secondaryFiles": [
            {
              "pattern": ".bai",
              "required": false
            },
            {
              "pattern": "^.bai",
              "required": false
            },
            {
              "pattern": ".csi",
              "required": false
            },
            {
              "pattern": ".crai",
              "required": false
            }
          ]
        },
        {
          "id": "bam_list",
          "label": "List of alignment paths",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 51,
            "prefix": "--bam-list",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read alignment paths from a text file for joint calling.\nValue: One accessible BAM or CRAM path per line. The list itself is a File.\nIf omitted: The caller uses any positional files or --bam input.\nConditions: List members and their indexes must be visible inside the tool. Relative entries resolve from its working directory. Staging the list alone does not stage its members.\nExample: alignments.txt lists accessible paths to sampleA.bam and sampleB.bam.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bam-list",
            "short": "-L"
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
            "position": 64,
            "prefix": "--region",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Evaluate one interval in the reference.\nValue: Use contig:start-end or contig:start..end. Start is zero based and end is excluded.\nIf omitted: All available positions are considered unless a target BED is supplied.\nConditions: File-based region access requires the matching alignment index. Inspect stderr even after a zero exit.\nExample: chrToy:12-24 covers the seventeenth reference base.",
          "taffish:cli": {
            "origin": "local",
            "long": "--region",
            "short": "-r"
          }
        },
        {
          "id": "targets",
          "label": "BED target intervals",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 65,
            "prefix": "--targets",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Restrict analysis to listed intervals.\nValue: A BED interval table with matching contig names and zero-based half-open coordinates. BED columns 16 and 17 select VCF position 17.\nIf omitted: All available positions are considered unless a region is supplied.\nConditions: Prepare indexes for regional access and use reference contig order. This release reads BED columns here. Supply candidate VCF records through --variant-input.\nExample: target.bed contains chrToy, 12 and 24 in tab-separated columns.",
          "taffish:cli": {
            "origin": "local",
            "long": "--targets",
            "short": "-t"
          }
        },
        {
          "id": "samples",
          "label": "Sample-name subset",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 76,
            "prefix": "--samples",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Select the read-group samples to include.\nValue: One sample name per line from the alignment headers.\nIf omitted: All samples in the input are analyzed.\nConditions: The names must match SM fields.\nExample: samples.txt containing A.",
          "taffish:cli": {
            "origin": "local",
            "long": "--samples",
            "short": "-s"
          }
        },
        {
          "id": "populations",
          "label": "Sample populations",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 77,
            "prefix": "--populations",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Partition population-based inference by the supplied groups.\nValue: One sample and its population per line.\nIf omitted: The caller uses its usual population model without a supplied grouping.\nConditions: Use sample labels present in the input headers.\nExample: pop.tsv maps sample A to group1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--populations"
          }
        },
        {
          "id": "copy_map",
          "label": "Copy-number map",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 78,
            "prefix": "--cnv-map",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Set ploidy for selected samples or reference intervals.\nValue: Use sample and copy number, or contig, start, end, sample and copy number.\nIf omitted: The global ploidy applies.\nConditions: Identifiers must agree with the reference and sample headers.\nExample: copies.bed contains A and 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cnv-map",
            "short": "-A"
          }
        },
        {
          "id": "sites",
          "label": "Candidate alleles",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 79,
            "prefix": "--variant-input",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Include alleles from a supplied VCF in the candidate set.\nValue: A coordinate-sorted BGZF VCF and its matching tabix index for these forms.\nIf omitted: Candidates are discovered from alignments.\nConditions: Contigs and reference alleles must agree. Keep the .tbi beside the VCF.\nExample: sites.vcf.gz with sites.vcf.gz.tbi.",
          "taffish:cli": {
            "origin": "local",
            "long": "--variant-input",
            "short": "-@"
          },
          "secondaryFiles": [
            {
              "pattern": ".tbi",
              "required": true
            }
          ]
        },
        {
          "id": "basis",
          "label": "Haplotype basis VCF",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 80,
            "prefix": "--haplotype-basis-alleles",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use known alleles when constructing haplotype alleles.\nValue: A coordinate-sorted BGZF VCF with its tabix index.\nIf omitted: The caller builds haplotypes from the observed alleles.\nConditions: Supply the matching reference and .tbi.\nExample: sites.vcf.gz with sites.vcf.gz.tbi.",
          "taffish:cli": {
            "origin": "local",
            "long": "--haplotype-basis-alleles"
          },
          "secondaryFiles": [
            {
              "pattern": ".tbi",
              "required": true
            }
          ]
        },
        {
          "id": "ploidy",
          "label": "Default ploidy",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 100,
            "prefix": "--ploidy"
          },
          "doc": "Purpose: Set the number of chromosome copies used in the genotype model.\nValue: A positive integer copy count. The caller rejects zero and negative values.\nIf omitted: The native default is 2.\nConditions: For a discrete pool give the number of genome copies in the pool. A CNV map can override it by sample or interval.\nExample: 4 for the four-copy example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ploidy",
            "short": "-p"
          }
        },
        {
          "id": "best",
          "label": "SNP alleles retained",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 101,
            "prefix": "--use-best-n-alleles"
          },
          "doc": "Purpose: Restrict the number of SNP alleles evaluated at a site.\nValue: An integer count. Zero uses all candidate SNP alleles.\nIf omitted: All are considered.\nConditions: Alleles are ranked by summed supporting quality.\nExample: 3 counts the three best-supported SNP alleles.",
          "taffish:cli": {
            "origin": "local",
            "long": "--use-best-n-alleles",
            "short": "-n"
          }
        },
        {
          "id": "gap",
          "label": "Maximum complex gap",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 102,
            "prefix": "--haplotype-length"
          },
          "doc": "Purpose: Control the contiguous embedded match allowed within a haplotype call.\nValue: An integer number of bases. The parser also accepts --max-complex-gap and -E.\nIf omitted: The native default is 3 bases.\nConditions: Use -1 to disable clumping.\nExample: 3 allows an embedded match up to three bases.",
          "taffish:cli": {
            "origin": "local",
            "long": "--haplotype-length",
            "short": "-E"
          }
        },
        {
          "id": "fraction",
          "label": "Minimum alternate fraction",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 103,
            "prefix": "--min-alternate-fraction"
          },
          "doc": "Purpose: Set the minimum fraction of observations supporting an alternate allele in a sample.\nValue: A fraction from 0 to 1.\nIf omitted: The implementation initializes this to 0.05.\nConditions: Count and quality thresholds still apply.\nExample: 0.1 means ten percent.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-alternate-fraction",
            "short": "-F"
          }
        },
        {
          "id": "alt_count",
          "label": "Minimum alternate count",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 104,
            "prefix": "--min-alternate-count"
          },
          "doc": "Purpose: Set the minimum alternate observations in one sample.\nValue: An integer read count.\nIf omitted: The native default is 2.\nConditions: The fraction threshold is independent.\nExample: 1 for the documented small fixture.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-alternate-count",
            "short": "-C"
          }
        },
        {
          "id": "alt_total",
          "label": "Minimum total alternate count",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 105,
            "prefix": "--min-alternate-total"
          },
          "doc": "Purpose: Require a total number of alternate observations across samples.\nValue: An integer read count.\nIf omitted: The native default is 1.\nConditions: This threshold is across the population; the per-sample count is separate.\nExample: 1 supporting observation across all samples.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-alternate-total",
            "short": "-G"
          }
        },
        {
          "id": "coverage",
          "label": "Minimum site depth",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 106,
            "prefix": "--min-coverage"
          },
          "doc": "Purpose: Skip sites with less coverage than this threshold.\nValue: An integer count of observations at a site.\nIf omitted: The native default is 0.\nConditions: A high value can produce a VCF containing only a header.\nExample: 2 observations.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-coverage"
          }
        },
        {
          "id": "map_quality",
          "label": "Minimum mapping quality",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 107,
            "prefix": "--min-mapping-quality"
          },
          "doc": "Purpose: Exclude reads below this mapping quality.\nValue: An integer Phred-scaled mapping quality.\nIf omitted: The implementation initializes it to 1.\nConditions: This filters alignments before variant calling.\nExample: 20.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-mapping-quality",
            "short": "-m"
          }
        },
        {
          "id": "base_quality",
          "label": "Minimum base quality",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 108,
            "prefix": "--min-base-quality"
          },
          "doc": "Purpose: Exclude base observations below this score.\nValue: An integer Phred-scaled base quality.\nIf omitted: The implementation initializes it to 0.\nConditions: This filters observations before variant calling.\nExample: 15.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-base-quality",
            "short": "-q"
          }
        },
        {
          "id": "chunk",
          "label": "Reference-block length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 109,
            "prefix": "--gvcf-chunk"
          },
          "doc": "Purpose: Control the length used to emit reference coverage records in gVCF mode.\nValue: An integer number of bases.\nIf omitted: The native chunk setting is 0 and no fixed positive chunk size is requested.\nConditions: Select --gvcf to obtain gVCF blocks.\nExample: 8 bases in the fixture.",
          "taffish:cli": {
            "origin": "local",
            "long": "--gvcf-chunk"
          }
        },
        {
          "id": "gvcf",
          "label": "Emit gVCF reference coverage",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 120,
            "prefix": "--gvcf"
          },
          "doc": "Purpose: Add reference coverage records for uncalled regions.\nValue: A switch taking no value.\nIf omitted: The caller writes ordinary variant records.\nConditions: A reference block is distinct from a variant row.\nExample: Enable --gvcf for this behavior.",
          "taffish:cli": {
            "origin": "local",
            "long": "--gvcf"
          }
        },
        {
          "id": "discrete",
          "label": "Discrete pooled calling",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 121,
            "prefix": "--pooled-discrete"
          },
          "doc": "Purpose: Model a pool using a specified number of copies.\nValue: A switch taking no value.\nIf omitted: Standard sample-based genotypes are used unless another model is requested.\nConditions: For this form specify the pool ploidy.\nExample: Enable --pooled-discrete for this behavior.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pooled-discrete",
            "short": "-J"
          }
        },
        {
          "id": "continuous",
          "label": "Continuous pooled calling",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 122,
            "prefix": "--pooled-continuous"
          },
          "doc": "Purpose: Report alleles observed in a pool using the continuous pooled mode.\nValue: A switch taking no value.\nIf omitted: Standard sample-based calling applies unless another model is requested.\nConditions: Use a fraction and count suited to the data. The examples check the option path only.\nExample: Enable --pooled-continuous for this behavior.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pooled-continuous",
            "short": "-K"
          }
        },
        {
          "id": "only_sites",
          "label": "Genotype supplied alleles",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 123,
            "prefix": "--only-use-input-alleles"
          },
          "doc": "Purpose: Restrict evaluated alleles to the candidate VCF.\nValue: A switch taking no value.\nIf omitted: Observed alleles may also be considered.\nConditions: Supply a matched indexed VCF with --variant-input for this task.\nExample: Enable --only-use-input-alleles for this behavior.",
          "taffish:cli": {
            "origin": "local",
            "long": "--only-use-input-alleles",
            "short": "-l"
          }
        },
        {
          "id": "gq",
          "label": "Sample genotype qualities",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 124,
            "prefix": "--genotype-qualities"
          },
          "doc": "Purpose: Include per-sample genotype quality values.\nValue: A switch taking no value.\nIf omitted: The GQ calculation is disabled.\nConditions: Read the FORMAT/GQ column for each sample.\nExample: Enable --genotype-qualities for this behavior.",
          "taffish:cli": {
            "origin": "local",
            "long": "--genotype-qualities",
            "short": "-="
          }
        },
        {
          "id": "strict",
          "label": "Integer genotype quality",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 125,
            "prefix": "--strict-vcf"
          },
          "doc": "Purpose: Use the strict VCF representation of GQ.\nValue: A switch taking no value.\nIf omitted: The caller uses its usual VCF representation.\nConditions: Select genotype qualities if you need to inspect GQ.\nExample: Enable --strict-vcf for this behavior.",
          "taffish:cli": {
            "origin": "local",
            "long": "--strict-vcf"
          }
        },
        {
          "id": "mono",
          "label": "Include monomorphic sites",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 126,
            "prefix": "--report-monomorphic"
          },
          "doc": "Purpose: Also emit loci with no called alternate allele.\nValue: A switch taking no value.\nIf omitted: Only qualifying variant sites are reported in ordinary VCF mode.\nConditions: ALT can be a dot for a site without an alternate allele.\nExample: Enable --report-monomorphic for this behavior.",
          "taffish:cli": {
            "origin": "local",
            "long": "--report-monomorphic"
          }
        },
        {
          "id": "per_base",
          "label": "Per-base gVCF setting",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "true",
                "false"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 133,
            "prefix": "--gvcf-dont-use-chunk"
          },
          "doc": "Purpose: Select emission of individual reference positions in gVCF output.\nValue: Pass the literal word true for individual sites or false for native chunk handling.\nIf omitted: The native per-base setting is false.\nConditions: Enable gVCF. This option takes a value, including when the value is false.\nExample: true emits the fixture's reference records individually.",
          "taffish:cli": {
            "origin": "local",
            "long": "--gvcf-dont-use-chunk"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "VCF text with a #CHROM header and zero or more records. In gVCF mode expect additional reference coverage records.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Inspect stderr for reference, sample, decoding and index errors. A failed interval seek can still exit zero.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "This task reads named resources or takes no data. Leave stdin unused."
        },
        "stdout": {
          "role": "data",
          "doc": "VCF text with a #CHROM header and zero or more records. In gVCF mode expect additional reference coverage records."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr for reference, sample, decoding and index errors. A failed interval seek can still exit zero."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The forms cover common calling inputs, models and output controls. Additional observation filters, priors, quality calibration, iterative search and debug controls are listed by the native help.",
          "Regional access from stdin is unreliable in this build and is documented separately. Filesystem paths and index contents are caller prerequisites.",
          "Use the native help for these additional parser options, which have no individual control here: --allele-balance-priors-off, --base-quality-cap, --binomial-obs-priors-off, --contamination-estimates, --debug, --dont-left-align-indels, --exclude-unobserved-genotypes, --genotype-variant-threshold, --genotyping-max-banddepth, --genotyping-max-iterations, --harmonic-indel-quality, --hwe-priors-off, --indel-exclusion-window, --legacy-gls, --limit-coverage, --min-alternate-qsum, --min-repeat-entropy, --min-repeat-size, --min-supporting-allele-qsum, --min-supporting-mapping-qsum, --mismatch-base-quality-threshold, --no-partial-observations, --no-population-priors, --observation-bias, --posterior-integration-limits, --prob-contamination, --pvar, --read-dependence-factor, --read-indel-limit, --read-max-mismatch-fraction, --read-mismatch-limit, --read-snp-limit, --reference-quality, --report-all-haplotype-alleles, --report-genotype-likelihood-max, --site-selection-max-iterations, --skip-coverage, --standard-filters, --theta, --throw-away-complex-obs, --throw-away-indel-obs, --throw-away-mnps-obs, --throw-away-snp-obs, --trim-complex-tail, --use-duplicate-reads, --use-mapping-quality, --use-reference-allele."
        ],
        "missingOutputs": [
          "When a FASTA index is absent, FreeBayes can write a .fai next to the input. A staged input directory may be temporary."
        ],
        "basis": "Tagged launcher, fixed upstream implementation and native products on both indexed platforms."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-03",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf"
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
                "input": "alignments"
              },
              {
                "input": "bam"
              },
              {
                "input": "bam_list"
              },
              {
                "input": "region"
              },
              {
                "input": "targets"
              },
              {
                "input": "samples"
              },
              {
                "input": "populations"
              },
              {
                "input": "copy_map"
              },
              {
                "input": "sites"
              },
              {
                "input": "basis"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              },
              {
                "input": "gap"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              },
              {
                "input": "alt_total"
              },
              {
                "input": "coverage"
              },
              {
                "input": "map_quality"
              },
              {
                "input": "base_quality"
              },
              {
                "input": "chunk"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "discrete"
              },
              {
                "input": "continuous"
              },
              {
                "input": "only_sites"
              },
              {
                "input": "gq"
              },
              {
                "input": "strict"
              },
              {
                "input": "mono"
              },
              {
                "input": "per_base"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "alignment-source",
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
                        "input": "alignments"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "alignments"
                      },
                      "min": 1
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "bam"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "bam_list"
                  }
                }
              ]
            },
            "doc": "Supply at least one positional alignment, one --bam input or a readable list of alignments.",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "positive-ploidy",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "ploidy"
              },
              "value": 0
            },
            "doc": "FreeBayes rejects a supplied ploidy below one.",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "ploidy"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "variants",
            "label": "Call from alignment files",
            "doc": "Select one or more aligned files, one explicit --bam, or a text list. All alignments must use the supplied reference and matching read-group names. Whole-reference and interval calls have different index requirements.",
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
                "input": "alignments"
              },
              {
                "input": "bam"
              },
              {
                "input": "bam_list"
              },
              {
                "input": "region"
              },
              {
                "input": "targets"
              },
              {
                "input": "samples"
              },
              {
                "input": "populations"
              },
              {
                "input": "copy_map"
              },
              {
                "input": "sites"
              },
              {
                "input": "basis"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              },
              {
                "input": "gap"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              },
              {
                "input": "alt_total"
              },
              {
                "input": "coverage"
              },
              {
                "input": "map_quality"
              },
              {
                "input": "base_quality"
              },
              {
                "input": "chunk"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "discrete"
              },
              {
                "input": "continuous"
              },
              {
                "input": "only_sites"
              },
              {
                "input": "gq"
              },
              {
                "input": "strict"
              },
              {
                "input": "mono"
              },
              {
                "input": "per_base"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "alignments"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select one or more aligned files, one explicit --bam, or a text list. All alignments must use the supplied reference and matching read-group names. Whole-reference and interval calls have different index requirements.",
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
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleA.bam"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "joint",
                "doc": "Call both sample alignments.",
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
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleA.bam"
                      },
                      {
                        "class": "File",
                        "location": "sampleB.bam"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "cram",
                "doc": "Use an indexed CRAM and its matching FASTA.",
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
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleA.cram"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "quality",
                "doc": "Filter mapped observations by quality and depth.",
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
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleA.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "coverage"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "map_quality"
                    },
                    "value": 20
                  },
                  {
                    "ref": {
                      "input": "base_quality"
                    },
                    "value": 15
                  },
                  {
                    "ref": {
                      "input": "alt_total"
                    },
                    "value": 1
                  }
                ]
              },
              {
                "key": "monomorphic",
                "doc": "Also report observed reference-only loci.",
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
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleA.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "mono"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "listed",
            "label": "Read a text list of alignments",
            "doc": "Supply the FASTA and a list of mounted alignment paths; each member is resolved from the tool's working directory.",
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
                "input": "bam_list"
              },
              {
                "input": "alignments"
              },
              {
                "input": "bam"
              },
              {
                "input": "region"
              },
              {
                "input": "targets"
              },
              {
                "input": "samples"
              },
              {
                "input": "populations"
              },
              {
                "input": "copy_map"
              },
              {
                "input": "sites"
              },
              {
                "input": "basis"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              },
              {
                "input": "gap"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              },
              {
                "input": "alt_total"
              },
              {
                "input": "coverage"
              },
              {
                "input": "map_quality"
              },
              {
                "input": "base_quality"
              },
              {
                "input": "chunk"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "discrete"
              },
              {
                "input": "continuous"
              },
              {
                "input": "only_sites"
              },
              {
                "input": "gq"
              },
              {
                "input": "strict"
              },
              {
                "input": "mono"
              },
              {
                "input": "per_base"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "bam_list"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the FASTA and a list of mounted alignment paths; each member is resolved from the tool's working directory.",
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
                      "input": "bam_list"
                    },
                    "value": {
                      "class": "File",
                      "location": "alignments.txt"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-listed",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "bam_list"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "flagged",
            "label": "Add an alignment by name",
            "doc": "Pass one file with --bam. Additional distinct files may be positional.",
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
                "input": "bam"
              },
              {
                "input": "alignments"
              },
              {
                "input": "bam_list"
              },
              {
                "input": "region"
              },
              {
                "input": "targets"
              },
              {
                "input": "samples"
              },
              {
                "input": "populations"
              },
              {
                "input": "copy_map"
              },
              {
                "input": "sites"
              },
              {
                "input": "basis"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              },
              {
                "input": "gap"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              },
              {
                "input": "alt_total"
              },
              {
                "input": "coverage"
              },
              {
                "input": "map_quality"
              },
              {
                "input": "base_quality"
              },
              {
                "input": "chunk"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "discrete"
              },
              {
                "input": "continuous"
              },
              {
                "input": "only_sites"
              },
              {
                "input": "gq"
              },
              {
                "input": "strict"
              },
              {
                "input": "mono"
              },
              {
                "input": "per_base"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "bam"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Pass one file with --bam. Additional distinct files may be positional.",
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
                      "input": "bam"
                    },
                    "value": {
                      "class": "File",
                      "location": "sampleA.bam"
                    }
                  }
                ]
              },
              {
                "key": "combine",
                "doc": "Call two samples supplied by flag and position.",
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
                      "input": "bam"
                    },
                    "value": {
                      "class": "File",
                      "location": "sampleA.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleB.bam"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-flagged",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "bam"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "interval",
            "label": "Call one reference interval",
            "doc": "Supply a zero-based half-open reference interval and indexed alignments.",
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
                "input": "alignments"
              },
              {
                "input": "region"
              },
              {
                "input": "bam"
              },
              {
                "input": "bam_list"
              },
              {
                "input": "targets"
              },
              {
                "input": "samples"
              },
              {
                "input": "populations"
              },
              {
                "input": "copy_map"
              },
              {
                "input": "sites"
              },
              {
                "input": "basis"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              },
              {
                "input": "gap"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              },
              {
                "input": "alt_total"
              },
              {
                "input": "coverage"
              },
              {
                "input": "map_quality"
              },
              {
                "input": "base_quality"
              },
              {
                "input": "chunk"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "discrete"
              },
              {
                "input": "continuous"
              },
              {
                "input": "only_sites"
              },
              {
                "input": "gq"
              },
              {
                "input": "strict"
              },
              {
                "input": "mono"
              },
              {
                "input": "per_base"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "alignments"
              },
              {
                "input": "region"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a zero-based half-open reference interval and indexed alignments.",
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
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleA.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "region"
                    },
                    "value": "chrToy:12-24"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-interval",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "region"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "region"
                      },
                      "value": ""
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "bed",
            "label": "Call intervals from BED",
            "doc": "Select intervals with a BED file and indexed alignments. Read the VCF data rows within the interval. The result can contain just a header.",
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
                "input": "alignments"
              },
              {
                "input": "targets"
              },
              {
                "input": "bam"
              },
              {
                "input": "bam_list"
              },
              {
                "input": "region"
              },
              {
                "input": "samples"
              },
              {
                "input": "populations"
              },
              {
                "input": "copy_map"
              },
              {
                "input": "sites"
              },
              {
                "input": "basis"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              },
              {
                "input": "gap"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              },
              {
                "input": "alt_total"
              },
              {
                "input": "coverage"
              },
              {
                "input": "map_quality"
              },
              {
                "input": "base_quality"
              },
              {
                "input": "chunk"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "discrete"
              },
              {
                "input": "continuous"
              },
              {
                "input": "only_sites"
              },
              {
                "input": "gq"
              },
              {
                "input": "strict"
              },
              {
                "input": "mono"
              },
              {
                "input": "per_base"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "alignments"
              },
              {
                "input": "targets"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select intervals with a BED file and indexed alignments. Read the VCF data rows within the interval. The result can contain just a header.",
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
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleA.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "targets"
                    },
                    "value": {
                      "class": "File",
                      "location": "target.bed"
                    }
                  }
                ]
              },
              {
                "key": "one-base",
                "doc": "Select BED interval [16,17) on chrToy. The known fixture record is at VCF position 17.",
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
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleA.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "targets"
                    },
                    "value": {
                      "class": "File",
                      "location": "one-base.bed"
                    }
                  }
                ]
              },
              {
                "key": "next-base",
                "doc": "Select adjacent BED interval [17,18) on chrToy. The same fixture gives a header with no variant rows.",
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
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleA.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "targets"
                    },
                    "value": {
                      "class": "File",
                      "location": "next-base.bed"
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
                  "op": "defined",
                  "ref": {
                    "input": "targets"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "known",
            "label": "Genotype candidate alleles",
            "doc": "Supply a tabix-indexed VCF and request evaluation of just its alleles.",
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
                "input": "alignments"
              },
              {
                "input": "sites"
              },
              {
                "input": "only_sites"
              },
              {
                "input": "bam"
              },
              {
                "input": "bam_list"
              },
              {
                "input": "region"
              },
              {
                "input": "targets"
              },
              {
                "input": "samples"
              },
              {
                "input": "populations"
              },
              {
                "input": "copy_map"
              },
              {
                "input": "basis"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              },
              {
                "input": "gap"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              },
              {
                "input": "alt_total"
              },
              {
                "input": "coverage"
              },
              {
                "input": "map_quality"
              },
              {
                "input": "base_quality"
              },
              {
                "input": "chunk"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "discrete"
              },
              {
                "input": "continuous"
              },
              {
                "input": "gq"
              },
              {
                "input": "strict"
              },
              {
                "input": "mono"
              },
              {
                "input": "per_base"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "alignments"
              },
              {
                "input": "sites"
              },
              {
                "input": "only_sites"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a tabix-indexed VCF and request evaluation of just its alleles.",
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
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleA.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "sites"
                    },
                    "value": {
                      "class": "File",
                      "location": "sites.vcf.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "only_sites"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-known",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "sites"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "only_sites"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "basis",
            "label": "Construct haplotypes from known alleles",
            "doc": "Supply indexed basis alleles to guide construction of haplotype candidates.",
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
                "input": "alignments"
              },
              {
                "input": "basis"
              },
              {
                "input": "gap"
              },
              {
                "input": "bam"
              },
              {
                "input": "bam_list"
              },
              {
                "input": "region"
              },
              {
                "input": "targets"
              },
              {
                "input": "samples"
              },
              {
                "input": "populations"
              },
              {
                "input": "copy_map"
              },
              {
                "input": "sites"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              },
              {
                "input": "alt_total"
              },
              {
                "input": "coverage"
              },
              {
                "input": "map_quality"
              },
              {
                "input": "base_quality"
              },
              {
                "input": "chunk"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "discrete"
              },
              {
                "input": "continuous"
              },
              {
                "input": "only_sites"
              },
              {
                "input": "gq"
              },
              {
                "input": "strict"
              },
              {
                "input": "mono"
              },
              {
                "input": "per_base"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "alignments"
              },
              {
                "input": "basis"
              },
              {
                "input": "gap"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply indexed basis alleles to guide construction of haplotype candidates.",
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
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleA.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "basis"
                    },
                    "value": {
                      "class": "File",
                      "location": "sites.vcf.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "gap"
                    },
                    "value": 3
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-basis",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "basis"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "gvcf",
            "label": "Report reference coverage",
            "doc": "Enable gVCF to include coverage at uncalled regions in the VCF destination.",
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
                "input": "alignments"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "bam"
              },
              {
                "input": "bam_list"
              },
              {
                "input": "region"
              },
              {
                "input": "targets"
              },
              {
                "input": "samples"
              },
              {
                "input": "populations"
              },
              {
                "input": "copy_map"
              },
              {
                "input": "sites"
              },
              {
                "input": "basis"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              },
              {
                "input": "gap"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              },
              {
                "input": "alt_total"
              },
              {
                "input": "coverage"
              },
              {
                "input": "map_quality"
              },
              {
                "input": "base_quality"
              },
              {
                "input": "chunk"
              },
              {
                "input": "discrete"
              },
              {
                "input": "continuous"
              },
              {
                "input": "only_sites"
              },
              {
                "input": "gq"
              },
              {
                "input": "strict"
              },
              {
                "input": "mono"
              },
              {
                "input": "per_base"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "alignments"
              },
              {
                "input": "gvcf"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Enable gVCF to include coverage at uncalled regions in the VCF destination.",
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
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleA.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "gvcf"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "blocks",
                "doc": "Write reference blocks with a specified chunk setting.",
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
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleA.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "gvcf"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "chunk"
                    },
                    "value": 8
                  }
                ]
              },
              {
                "key": "per-base",
                "doc": "Emit separate reference records.",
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
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleA.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "gvcf"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "per_base"
                    },
                    "value": "true"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-gvcf",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "gvcf"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "discrete",
            "label": "Call genotypes in a pool of known ploidy",
            "doc": "Specify pooled discrete mode and the number of genome copies.",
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
                "input": "alignments"
              },
              {
                "input": "discrete"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              },
              {
                "input": "bam"
              },
              {
                "input": "bam_list"
              },
              {
                "input": "region"
              },
              {
                "input": "targets"
              },
              {
                "input": "samples"
              },
              {
                "input": "populations"
              },
              {
                "input": "copy_map"
              },
              {
                "input": "sites"
              },
              {
                "input": "basis"
              },
              {
                "input": "gap"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              },
              {
                "input": "alt_total"
              },
              {
                "input": "coverage"
              },
              {
                "input": "map_quality"
              },
              {
                "input": "base_quality"
              },
              {
                "input": "chunk"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "continuous"
              },
              {
                "input": "only_sites"
              },
              {
                "input": "gq"
              },
              {
                "input": "strict"
              },
              {
                "input": "mono"
              },
              {
                "input": "per_base"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "alignments"
              },
              {
                "input": "discrete"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Specify pooled discrete mode and the number of genome copies.",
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
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleA.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "discrete"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "ploidy"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "best"
                    },
                    "value": 3
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-discrete",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "discrete"
                      },
                      "value": true
                    },
                    {
                      "op": "gt",
                      "ref": {
                        "input": "ploidy"
                      },
                      "value": 0
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "continuous",
            "label": "Report allele evidence across a pool",
            "doc": "Choose the continuous pooled model and read allele counts in the output.",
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
                "input": "alignments"
              },
              {
                "input": "continuous"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              },
              {
                "input": "bam"
              },
              {
                "input": "bam_list"
              },
              {
                "input": "region"
              },
              {
                "input": "targets"
              },
              {
                "input": "samples"
              },
              {
                "input": "populations"
              },
              {
                "input": "copy_map"
              },
              {
                "input": "sites"
              },
              {
                "input": "basis"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              },
              {
                "input": "gap"
              },
              {
                "input": "alt_total"
              },
              {
                "input": "coverage"
              },
              {
                "input": "map_quality"
              },
              {
                "input": "base_quality"
              },
              {
                "input": "chunk"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "discrete"
              },
              {
                "input": "only_sites"
              },
              {
                "input": "gq"
              },
              {
                "input": "strict"
              },
              {
                "input": "mono"
              },
              {
                "input": "per_base"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "alignments"
              },
              {
                "input": "continuous"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose the continuous pooled model and read allele counts in the output.",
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
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleA.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "continuous"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "fraction"
                    },
                    "value": 0.1
                  },
                  {
                    "ref": {
                      "input": "alt_count"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-continuous",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "continuous"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "sample-set",
            "label": "Call a named sample subset",
            "doc": "Select sample names from input headers. Population and copy-number files can describe that sample set.",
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
                "input": "alignments"
              },
              {
                "input": "samples"
              },
              {
                "input": "bam"
              },
              {
                "input": "bam_list"
              },
              {
                "input": "region"
              },
              {
                "input": "targets"
              },
              {
                "input": "populations"
              },
              {
                "input": "copy_map"
              },
              {
                "input": "sites"
              },
              {
                "input": "basis"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              },
              {
                "input": "gap"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              },
              {
                "input": "alt_total"
              },
              {
                "input": "coverage"
              },
              {
                "input": "map_quality"
              },
              {
                "input": "base_quality"
              },
              {
                "input": "chunk"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "discrete"
              },
              {
                "input": "continuous"
              },
              {
                "input": "only_sites"
              },
              {
                "input": "gq"
              },
              {
                "input": "strict"
              },
              {
                "input": "mono"
              },
              {
                "input": "per_base"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "alignments"
              },
              {
                "input": "samples"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select sample names from input headers. Population and copy-number files can describe that sample set.",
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
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleA.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "samples"
                    },
                    "value": {
                      "class": "File",
                      "location": "samples.txt"
                    }
                  }
                ]
              },
              {
                "key": "mapped",
                "doc": "Read sample A from its population and copy-number maps and emit strict genotype qualities.",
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
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleA.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "samples"
                    },
                    "value": {
                      "class": "File",
                      "location": "samples.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "populations"
                    },
                    "value": {
                      "class": "File",
                      "location": "pop.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "copy_map"
                    },
                    "value": {
                      "class": "File",
                      "location": "copies.bed"
                    }
                  },
                  {
                    "ref": {
                      "input": "gq"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "strict"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-sample-set",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "samples"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "VCF text with a #CHROM header and zero or more records. In gVCF mode expect additional reference coverage records.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr for reference, sample, decoding and index errors. A failed interval seek can still exit zero.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "Coverage applies to the listed tasks. File contents, shared paths and runtime availability need checks in the caller's environment."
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
      "id": "#call-named",
      "class": "CommandLineTool",
      "label": "Call from alignment files into a named VCF",
      "doc": "Select one or more aligned files, one explicit --bam, or a text list. All alignments must use the supplied reference and matching read-group names. Whole-reference and interval calls have different index requirements.",
      "baseCommand": [
        "taf-freebayes",
        "freebayes"
      ],
      "inputs": [
        {
          "id": "reference",
          "label": "Reference FASTA",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--fasta-reference",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the sequence used to align the reads.\nValue: One FASTA with contig names and lengths matching the alignments. The index sidecar appends .fai.\nIf omitted: The caller requires this option.\nConditions: Provide the matching .fai when staging a read-only FASTA. FreeBayes tries to create it beside an unindexed reference.\nExample: reference.fa with reference.fa.fai.",
          "taffish:cli": {
            "origin": "local",
            "long": "--fasta-reference",
            "short": "-f"
          },
          "secondaryFiles": [
            {
              "pattern": ".fai",
              "required": false
            }
          ]
        },
        {
          "id": "output_name",
          "label": "VCF destination",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 201,
            "prefix": "--vcf",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the call set directly to a named VCF.\nValue: A new relative filename in the writable job directory.\nIf omitted: This named-output form requires a destination. Choose the stdout form to omit --vcf.\nConditions: An existing destination can be replaced. Choose a name distinct from captured streams and input files.\nExample: calls.vcf.",
          "taffish:cli": {
            "origin": "local",
            "long": "--vcf",
            "short": "-v"
          }
        },
        {
          "id": "alignments",
          "label": "Alignment files",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 300,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Call jointly from one or more aligned samples.\nValue: An ordered list of coordinate-sorted BAM or CRAM files, each passed as a separate positional argument.\nIf omitted: Supply alignments by list or by --bam when omitting positional files.\nConditions: Use distinct files and consistent reference and read-group sample names. Region access needs a discoverable index. This release sets the CRAM reference for names ending in cram.\nExample: Use sampleA.bam and sampleB.bam for a joint call.",
          "secondaryFiles": [
            {
              "pattern": ".bai",
              "required": false
            },
            {
              "pattern": "^.bai",
              "required": false
            },
            {
              "pattern": ".csi",
              "required": false
            },
            {
              "pattern": ".crai",
              "required": false
            }
          ]
        },
        {
          "id": "bam",
          "label": "One added alignment",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 50,
            "prefix": "--bam",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Add one explicit alignment to the input set.\nValue: One coordinate-sorted BAM or CRAM file passed with -b or --bam.\nIf omitted: The caller uses the positional files and any BAM list.\nConditions: The same path must not be repeated. For several files use positional alignments or a list.\nExample: sampleA.bam.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bam",
            "short": "-b"
          },
          "secondaryFiles": [
            {
              "pattern": ".bai",
              "required": false
            },
            {
              "pattern": "^.bai",
              "required": false
            },
            {
              "pattern": ".csi",
              "required": false
            },
            {
              "pattern": ".crai",
              "required": false
            }
          ]
        },
        {
          "id": "bam_list",
          "label": "List of alignment paths",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 51,
            "prefix": "--bam-list",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read alignment paths from a text file for joint calling.\nValue: One accessible BAM or CRAM path per line. The list itself is a File.\nIf omitted: The caller uses any positional files or --bam input.\nConditions: List members and their indexes must be visible inside the tool. Relative entries resolve from its working directory. Staging the list alone does not stage its members.\nExample: alignments.txt lists accessible paths to sampleA.bam and sampleB.bam.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bam-list",
            "short": "-L"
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
            "position": 64,
            "prefix": "--region",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Evaluate one interval in the reference.\nValue: Use contig:start-end or contig:start..end. Start is zero based and end is excluded.\nIf omitted: All available positions are considered unless a target BED is supplied.\nConditions: File-based region access requires the matching alignment index. Inspect stderr even after a zero exit.\nExample: chrToy:12-24 covers the seventeenth reference base.",
          "taffish:cli": {
            "origin": "local",
            "long": "--region",
            "short": "-r"
          }
        },
        {
          "id": "targets",
          "label": "BED target intervals",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 65,
            "prefix": "--targets",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Restrict analysis to listed intervals.\nValue: A BED interval table with matching contig names and zero-based half-open coordinates. BED columns 16 and 17 select VCF position 17.\nIf omitted: All available positions are considered unless a region is supplied.\nConditions: Prepare indexes for regional access and use reference contig order. This release reads BED columns here. Supply candidate VCF records through --variant-input.\nExample: target.bed contains chrToy, 12 and 24 in tab-separated columns.",
          "taffish:cli": {
            "origin": "local",
            "long": "--targets",
            "short": "-t"
          }
        },
        {
          "id": "samples",
          "label": "Sample-name subset",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 77,
            "prefix": "--samples",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Select the read-group samples to include.\nValue: One sample name per line from the alignment headers.\nIf omitted: All samples in the input are analyzed.\nConditions: The names must match SM fields.\nExample: samples.txt containing A.",
          "taffish:cli": {
            "origin": "local",
            "long": "--samples",
            "short": "-s"
          }
        },
        {
          "id": "populations",
          "label": "Sample populations",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 78,
            "prefix": "--populations",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Partition population-based inference by the supplied groups.\nValue: One sample and its population per line.\nIf omitted: The caller uses its usual population model without a supplied grouping.\nConditions: Use sample labels present in the input headers.\nExample: pop.tsv maps sample A to group1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--populations"
          }
        },
        {
          "id": "copy_map",
          "label": "Copy-number map",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 79,
            "prefix": "--cnv-map",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Set ploidy for selected samples or reference intervals.\nValue: Use sample and copy number, or contig, start, end, sample and copy number.\nIf omitted: The global ploidy applies.\nConditions: Identifiers must agree with the reference and sample headers.\nExample: copies.bed contains A and 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cnv-map",
            "short": "-A"
          }
        },
        {
          "id": "sites",
          "label": "Candidate alleles",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 80,
            "prefix": "--variant-input",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Include alleles from a supplied VCF in the candidate set.\nValue: A coordinate-sorted BGZF VCF and its matching tabix index for these forms.\nIf omitted: Candidates are discovered from alignments.\nConditions: Contigs and reference alleles must agree. Keep the .tbi beside the VCF.\nExample: sites.vcf.gz with sites.vcf.gz.tbi.",
          "taffish:cli": {
            "origin": "local",
            "long": "--variant-input",
            "short": "-@"
          },
          "secondaryFiles": [
            {
              "pattern": ".tbi",
              "required": true
            }
          ]
        },
        {
          "id": "basis",
          "label": "Haplotype basis VCF",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 81,
            "prefix": "--haplotype-basis-alleles",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use known alleles when constructing haplotype alleles.\nValue: A coordinate-sorted BGZF VCF with its tabix index.\nIf omitted: The caller builds haplotypes from the observed alleles.\nConditions: Supply the matching reference and .tbi.\nExample: sites.vcf.gz with sites.vcf.gz.tbi.",
          "taffish:cli": {
            "origin": "local",
            "long": "--haplotype-basis-alleles"
          },
          "secondaryFiles": [
            {
              "pattern": ".tbi",
              "required": true
            }
          ]
        },
        {
          "id": "ploidy",
          "label": "Default ploidy",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 100,
            "prefix": "--ploidy"
          },
          "doc": "Purpose: Set the number of chromosome copies used in the genotype model.\nValue: A positive integer copy count. The caller rejects zero and negative values.\nIf omitted: The native default is 2.\nConditions: For a discrete pool give the number of genome copies in the pool. A CNV map can override it by sample or interval.\nExample: 4 for the four-copy example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ploidy",
            "short": "-p"
          }
        },
        {
          "id": "best",
          "label": "SNP alleles retained",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 101,
            "prefix": "--use-best-n-alleles"
          },
          "doc": "Purpose: Restrict the number of SNP alleles evaluated at a site.\nValue: An integer count. Zero uses all candidate SNP alleles.\nIf omitted: All are considered.\nConditions: Alleles are ranked by summed supporting quality.\nExample: 3 counts the three best-supported SNP alleles.",
          "taffish:cli": {
            "origin": "local",
            "long": "--use-best-n-alleles",
            "short": "-n"
          }
        },
        {
          "id": "gap",
          "label": "Maximum complex gap",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 102,
            "prefix": "--haplotype-length"
          },
          "doc": "Purpose: Control the contiguous embedded match allowed within a haplotype call.\nValue: An integer number of bases. The parser also accepts --max-complex-gap and -E.\nIf omitted: The native default is 3 bases.\nConditions: Use -1 to disable clumping.\nExample: 3 allows an embedded match up to three bases.",
          "taffish:cli": {
            "origin": "local",
            "long": "--haplotype-length",
            "short": "-E"
          }
        },
        {
          "id": "fraction",
          "label": "Minimum alternate fraction",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 103,
            "prefix": "--min-alternate-fraction"
          },
          "doc": "Purpose: Set the minimum fraction of observations supporting an alternate allele in a sample.\nValue: A fraction from 0 to 1.\nIf omitted: The implementation initializes this to 0.05.\nConditions: Count and quality thresholds still apply.\nExample: 0.1 means ten percent.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-alternate-fraction",
            "short": "-F"
          }
        },
        {
          "id": "alt_count",
          "label": "Minimum alternate count",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 104,
            "prefix": "--min-alternate-count"
          },
          "doc": "Purpose: Set the minimum alternate observations in one sample.\nValue: An integer read count.\nIf omitted: The native default is 2.\nConditions: The fraction threshold is independent.\nExample: 1 for the documented small fixture.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-alternate-count",
            "short": "-C"
          }
        },
        {
          "id": "alt_total",
          "label": "Minimum total alternate count",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 105,
            "prefix": "--min-alternate-total"
          },
          "doc": "Purpose: Require a total number of alternate observations across samples.\nValue: An integer read count.\nIf omitted: The native default is 1.\nConditions: This threshold is across the population; the per-sample count is separate.\nExample: 1 supporting observation across all samples.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-alternate-total",
            "short": "-G"
          }
        },
        {
          "id": "coverage",
          "label": "Minimum site depth",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 106,
            "prefix": "--min-coverage"
          },
          "doc": "Purpose: Skip sites with less coverage than this threshold.\nValue: An integer count of observations at a site.\nIf omitted: The native default is 0.\nConditions: A high value can produce a VCF containing only a header.\nExample: 2 observations.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-coverage"
          }
        },
        {
          "id": "map_quality",
          "label": "Minimum mapping quality",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 107,
            "prefix": "--min-mapping-quality"
          },
          "doc": "Purpose: Exclude reads below this mapping quality.\nValue: An integer Phred-scaled mapping quality.\nIf omitted: The implementation initializes it to 1.\nConditions: This filters alignments before variant calling.\nExample: 20.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-mapping-quality",
            "short": "-m"
          }
        },
        {
          "id": "base_quality",
          "label": "Minimum base quality",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 108,
            "prefix": "--min-base-quality"
          },
          "doc": "Purpose: Exclude base observations below this score.\nValue: An integer Phred-scaled base quality.\nIf omitted: The implementation initializes it to 0.\nConditions: This filters observations before variant calling.\nExample: 15.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-base-quality",
            "short": "-q"
          }
        },
        {
          "id": "chunk",
          "label": "Reference-block length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 109,
            "prefix": "--gvcf-chunk"
          },
          "doc": "Purpose: Control the length used to emit reference coverage records in gVCF mode.\nValue: An integer number of bases.\nIf omitted: The native chunk setting is 0 and no fixed positive chunk size is requested.\nConditions: Select --gvcf to obtain gVCF blocks.\nExample: 8 bases in the fixture.",
          "taffish:cli": {
            "origin": "local",
            "long": "--gvcf-chunk"
          }
        },
        {
          "id": "gvcf",
          "label": "Emit gVCF reference coverage",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 120,
            "prefix": "--gvcf"
          },
          "doc": "Purpose: Add reference coverage records for uncalled regions.\nValue: A switch taking no value.\nIf omitted: The caller writes ordinary variant records.\nConditions: A reference block is distinct from a variant row.\nExample: Enable --gvcf for this behavior.",
          "taffish:cli": {
            "origin": "local",
            "long": "--gvcf"
          }
        },
        {
          "id": "discrete",
          "label": "Discrete pooled calling",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 121,
            "prefix": "--pooled-discrete"
          },
          "doc": "Purpose: Model a pool using a specified number of copies.\nValue: A switch taking no value.\nIf omitted: Standard sample-based genotypes are used unless another model is requested.\nConditions: For this form specify the pool ploidy.\nExample: Enable --pooled-discrete for this behavior.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pooled-discrete",
            "short": "-J"
          }
        },
        {
          "id": "continuous",
          "label": "Continuous pooled calling",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 122,
            "prefix": "--pooled-continuous"
          },
          "doc": "Purpose: Report alleles observed in a pool using the continuous pooled mode.\nValue: A switch taking no value.\nIf omitted: Standard sample-based calling applies unless another model is requested.\nConditions: Use a fraction and count suited to the data. The examples check the option path only.\nExample: Enable --pooled-continuous for this behavior.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pooled-continuous",
            "short": "-K"
          }
        },
        {
          "id": "only_sites",
          "label": "Genotype supplied alleles",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 123,
            "prefix": "--only-use-input-alleles"
          },
          "doc": "Purpose: Restrict evaluated alleles to the candidate VCF.\nValue: A switch taking no value.\nIf omitted: Observed alleles may also be considered.\nConditions: Supply a matched indexed VCF with --variant-input for this task.\nExample: Enable --only-use-input-alleles for this behavior.",
          "taffish:cli": {
            "origin": "local",
            "long": "--only-use-input-alleles",
            "short": "-l"
          }
        },
        {
          "id": "gq",
          "label": "Sample genotype qualities",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 124,
            "prefix": "--genotype-qualities"
          },
          "doc": "Purpose: Include per-sample genotype quality values.\nValue: A switch taking no value.\nIf omitted: The GQ calculation is disabled.\nConditions: Read the FORMAT/GQ column for each sample.\nExample: Enable --genotype-qualities for this behavior.",
          "taffish:cli": {
            "origin": "local",
            "long": "--genotype-qualities",
            "short": "-="
          }
        },
        {
          "id": "strict",
          "label": "Integer genotype quality",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 125,
            "prefix": "--strict-vcf"
          },
          "doc": "Purpose: Use the strict VCF representation of GQ.\nValue: A switch taking no value.\nIf omitted: The caller uses its usual VCF representation.\nConditions: Select genotype qualities if you need to inspect GQ.\nExample: Enable --strict-vcf for this behavior.",
          "taffish:cli": {
            "origin": "local",
            "long": "--strict-vcf"
          }
        },
        {
          "id": "mono",
          "label": "Include monomorphic sites",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 126,
            "prefix": "--report-monomorphic"
          },
          "doc": "Purpose: Also emit loci with no called alternate allele.\nValue: A switch taking no value.\nIf omitted: Only qualifying variant sites are reported in ordinary VCF mode.\nConditions: ALT can be a dot for a site without an alternate allele.\nExample: Enable --report-monomorphic for this behavior.",
          "taffish:cli": {
            "origin": "local",
            "long": "--report-monomorphic"
          }
        },
        {
          "id": "per_base",
          "label": "Per-base gVCF setting",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "true",
                "false"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 133,
            "prefix": "--gvcf-dont-use-chunk"
          },
          "doc": "Purpose: Select emission of individual reference positions in gVCF output.\nValue: Pass the literal word true for individual sites or false for native chunk handling.\nIf omitted: The native per-base setting is false.\nConditions: Enable gVCF. This option takes a value, including when the value is false.\nExample: true emits the fixture's reference records individually.",
          "taffish:cli": {
            "origin": "local",
            "long": "--gvcf-dont-use-chunk"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The caller writes to the chosen VCF file. Standard output is normally empty.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Inspect stderr for reference, sample, decoding and index errors. A failed interval seek can still exit zero.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "variant_file",
          "label": "Named call set",
          "doc": "The VCF or gVCF written to the exact relative name supplied with --vcf.",
          "type": "File",
          "outputBinding": {
            "glob": "$(inputs.output_name)"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "This task reads named resources or takes no data. Leave stdin unused."
        },
        "stdout": {
          "role": "data",
          "doc": "The caller writes to the chosen VCF file. Standard output is normally empty."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr for reference, sample, decoding and index errors. A failed interval seek can still exit zero."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The forms cover common calling inputs, models and output controls. Additional observation filters, priors, quality calibration, iterative search and debug controls are listed by the native help.",
          "Regional access from stdin is unreliable in this build and is documented separately. Filesystem paths and index contents are caller prerequisites.",
          "Use the native help for these additional parser options, which have no individual control here: --allele-balance-priors-off, --base-quality-cap, --binomial-obs-priors-off, --contamination-estimates, --debug, --dont-left-align-indels, --exclude-unobserved-genotypes, --genotype-variant-threshold, --genotyping-max-banddepth, --genotyping-max-iterations, --harmonic-indel-quality, --hwe-priors-off, --indel-exclusion-window, --legacy-gls, --limit-coverage, --min-alternate-qsum, --min-repeat-entropy, --min-repeat-size, --min-supporting-allele-qsum, --min-supporting-mapping-qsum, --mismatch-base-quality-threshold, --no-partial-observations, --no-population-priors, --observation-bias, --posterior-integration-limits, --prob-contamination, --pvar, --read-dependence-factor, --read-indel-limit, --read-max-mismatch-fraction, --read-mismatch-limit, --read-snp-limit, --reference-quality, --report-all-haplotype-alleles, --report-genotype-likelihood-max, --site-selection-max-iterations, --skip-coverage, --standard-filters, --theta, --throw-away-complex-obs, --throw-away-indel-obs, --throw-away-mnps-obs, --throw-away-snp-obs, --trim-complex-tail, --use-duplicate-reads, --use-mapping-quality, --use-reference-allele."
        ],
        "missingOutputs": [
          "When a FASTA index is absent, FreeBayes can write a .fai next to the input. A staged input directory may be temporary."
        ],
        "basis": "Tagged launcher, fixed upstream implementation and native products on both indexed platforms."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-03",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf"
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
                "input": "output_name"
              },
              {
                "input": "alignments"
              },
              {
                "input": "bam"
              },
              {
                "input": "bam_list"
              },
              {
                "input": "region"
              },
              {
                "input": "targets"
              },
              {
                "input": "samples"
              },
              {
                "input": "populations"
              },
              {
                "input": "copy_map"
              },
              {
                "input": "sites"
              },
              {
                "input": "basis"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              },
              {
                "input": "gap"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              },
              {
                "input": "alt_total"
              },
              {
                "input": "coverage"
              },
              {
                "input": "map_quality"
              },
              {
                "input": "base_quality"
              },
              {
                "input": "chunk"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "discrete"
              },
              {
                "input": "continuous"
              },
              {
                "input": "only_sites"
              },
              {
                "input": "gq"
              },
              {
                "input": "strict"
              },
              {
                "input": "mono"
              },
              {
                "input": "per_base"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "alignment-source",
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
                        "input": "alignments"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "alignments"
                      },
                      "min": 1
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "bam"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "bam_list"
                  }
                }
              ]
            },
            "doc": "Supply at least one positional alignment, one --bam input or a readable list of alignments.",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "positive-ploidy",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "ploidy"
              },
              "value": 0
            },
            "doc": "FreeBayes rejects a supplied ploidy below one.",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "ploidy"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "variants",
            "label": "Call from alignment files into a named VCF",
            "doc": "Select one or more aligned files, one explicit --bam, or a text list. All alignments must use the supplied reference and matching read-group names. Whole-reference and interval calls have different index requirements.",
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
                "input": "output_name"
              },
              {
                "input": "alignments"
              },
              {
                "input": "bam"
              },
              {
                "input": "bam_list"
              },
              {
                "input": "region"
              },
              {
                "input": "targets"
              },
              {
                "input": "samples"
              },
              {
                "input": "populations"
              },
              {
                "input": "copy_map"
              },
              {
                "input": "sites"
              },
              {
                "input": "basis"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              },
              {
                "input": "gap"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              },
              {
                "input": "alt_total"
              },
              {
                "input": "coverage"
              },
              {
                "input": "map_quality"
              },
              {
                "input": "base_quality"
              },
              {
                "input": "chunk"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "discrete"
              },
              {
                "input": "continuous"
              },
              {
                "input": "only_sites"
              },
              {
                "input": "gq"
              },
              {
                "input": "strict"
              },
              {
                "input": "mono"
              },
              {
                "input": "per_base"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "output_name"
              },
              {
                "input": "alignments"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select one or more aligned files, one explicit --bam, or a text list. All alignments must use the supplied reference and matching read-group names. Whole-reference and interval calls have different index requirements.",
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
                      "input": "output_name"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleA.bam"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "joint",
                "doc": "Call both sample alignments.",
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
                      "input": "output_name"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleA.bam"
                      },
                      {
                        "class": "File",
                        "location": "sampleB.bam"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "cram",
                "doc": "Use an indexed CRAM and its matching FASTA.",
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
                      "input": "output_name"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleA.cram"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "quality",
                "doc": "Filter mapped observations by quality and depth.",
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
                      "input": "output_name"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleA.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "coverage"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "map_quality"
                    },
                    "value": 20
                  },
                  {
                    "ref": {
                      "input": "base_quality"
                    },
                    "value": 15
                  },
                  {
                    "ref": {
                      "input": "alt_total"
                    },
                    "value": 1
                  }
                ]
              },
              {
                "key": "monomorphic",
                "doc": "Also report observed reference-only loci.",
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
                      "input": "output_name"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleA.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "mono"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-variants",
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
                            "input": "output_name"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "output_name"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "output_name"
                      },
                      "value": "capture.stdout"
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "output_name"
                      },
                      "value": "capture.stderr"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "variant_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "listed",
            "label": "Read a text list of alignments",
            "doc": "Supply the FASTA and a list of mounted alignment paths; each member is resolved from the tool's working directory.",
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
                "input": "output_name"
              },
              {
                "input": "bam_list"
              },
              {
                "input": "alignments"
              },
              {
                "input": "bam"
              },
              {
                "input": "region"
              },
              {
                "input": "targets"
              },
              {
                "input": "samples"
              },
              {
                "input": "populations"
              },
              {
                "input": "copy_map"
              },
              {
                "input": "sites"
              },
              {
                "input": "basis"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              },
              {
                "input": "gap"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              },
              {
                "input": "alt_total"
              },
              {
                "input": "coverage"
              },
              {
                "input": "map_quality"
              },
              {
                "input": "base_quality"
              },
              {
                "input": "chunk"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "discrete"
              },
              {
                "input": "continuous"
              },
              {
                "input": "only_sites"
              },
              {
                "input": "gq"
              },
              {
                "input": "strict"
              },
              {
                "input": "mono"
              },
              {
                "input": "per_base"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "output_name"
              },
              {
                "input": "bam_list"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the FASTA and a list of mounted alignment paths; each member is resolved from the tool's working directory.",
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
                      "input": "output_name"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "bam_list"
                    },
                    "value": {
                      "class": "File",
                      "location": "alignments.txt"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-listed",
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
                            "input": "output_name"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "output_name"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "output_name"
                      },
                      "value": "capture.stdout"
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "output_name"
                      },
                      "value": "capture.stderr"
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "bam_list"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "variant_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "flagged",
            "label": "Add an alignment by name",
            "doc": "Pass one file with --bam. Additional distinct files may be positional.",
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
                "input": "output_name"
              },
              {
                "input": "bam"
              },
              {
                "input": "alignments"
              },
              {
                "input": "bam_list"
              },
              {
                "input": "region"
              },
              {
                "input": "targets"
              },
              {
                "input": "samples"
              },
              {
                "input": "populations"
              },
              {
                "input": "copy_map"
              },
              {
                "input": "sites"
              },
              {
                "input": "basis"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              },
              {
                "input": "gap"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              },
              {
                "input": "alt_total"
              },
              {
                "input": "coverage"
              },
              {
                "input": "map_quality"
              },
              {
                "input": "base_quality"
              },
              {
                "input": "chunk"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "discrete"
              },
              {
                "input": "continuous"
              },
              {
                "input": "only_sites"
              },
              {
                "input": "gq"
              },
              {
                "input": "strict"
              },
              {
                "input": "mono"
              },
              {
                "input": "per_base"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "output_name"
              },
              {
                "input": "bam"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Pass one file with --bam. Additional distinct files may be positional.",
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
                      "input": "output_name"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": {
                      "class": "File",
                      "location": "sampleA.bam"
                    }
                  }
                ]
              },
              {
                "key": "combine",
                "doc": "Call two samples supplied by flag and position.",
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
                      "input": "output_name"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": {
                      "class": "File",
                      "location": "sampleA.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleB.bam"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-flagged",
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
                            "input": "output_name"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "output_name"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "output_name"
                      },
                      "value": "capture.stdout"
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "output_name"
                      },
                      "value": "capture.stderr"
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "bam"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "variant_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "interval",
            "label": "Call one reference interval",
            "doc": "Supply a zero-based half-open reference interval and indexed alignments.",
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
                "input": "output_name"
              },
              {
                "input": "alignments"
              },
              {
                "input": "region"
              },
              {
                "input": "bam"
              },
              {
                "input": "bam_list"
              },
              {
                "input": "targets"
              },
              {
                "input": "samples"
              },
              {
                "input": "populations"
              },
              {
                "input": "copy_map"
              },
              {
                "input": "sites"
              },
              {
                "input": "basis"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              },
              {
                "input": "gap"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              },
              {
                "input": "alt_total"
              },
              {
                "input": "coverage"
              },
              {
                "input": "map_quality"
              },
              {
                "input": "base_quality"
              },
              {
                "input": "chunk"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "discrete"
              },
              {
                "input": "continuous"
              },
              {
                "input": "only_sites"
              },
              {
                "input": "gq"
              },
              {
                "input": "strict"
              },
              {
                "input": "mono"
              },
              {
                "input": "per_base"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "output_name"
              },
              {
                "input": "alignments"
              },
              {
                "input": "region"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a zero-based half-open reference interval and indexed alignments.",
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
                      "input": "output_name"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleA.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "region"
                    },
                    "value": "chrToy:12-24"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-interval",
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
                            "input": "output_name"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "output_name"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "output_name"
                      },
                      "value": "capture.stdout"
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "output_name"
                      },
                      "value": "capture.stderr"
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "region"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "region"
                          },
                          "value": ""
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "variant_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "bed",
            "label": "Call intervals from BED",
            "doc": "Select intervals with a BED file and indexed alignments. Read the VCF data rows within the interval. The result can contain just a header.",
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
                "input": "output_name"
              },
              {
                "input": "alignments"
              },
              {
                "input": "targets"
              },
              {
                "input": "bam"
              },
              {
                "input": "bam_list"
              },
              {
                "input": "region"
              },
              {
                "input": "samples"
              },
              {
                "input": "populations"
              },
              {
                "input": "copy_map"
              },
              {
                "input": "sites"
              },
              {
                "input": "basis"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              },
              {
                "input": "gap"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              },
              {
                "input": "alt_total"
              },
              {
                "input": "coverage"
              },
              {
                "input": "map_quality"
              },
              {
                "input": "base_quality"
              },
              {
                "input": "chunk"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "discrete"
              },
              {
                "input": "continuous"
              },
              {
                "input": "only_sites"
              },
              {
                "input": "gq"
              },
              {
                "input": "strict"
              },
              {
                "input": "mono"
              },
              {
                "input": "per_base"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "output_name"
              },
              {
                "input": "alignments"
              },
              {
                "input": "targets"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select intervals with a BED file and indexed alignments. Read the VCF data rows within the interval. The result can contain just a header.",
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
                      "input": "output_name"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleA.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "targets"
                    },
                    "value": {
                      "class": "File",
                      "location": "target.bed"
                    }
                  }
                ]
              },
              {
                "key": "one-base",
                "doc": "Select BED interval [16,17) on chrToy. The known fixture record is at VCF position 17.",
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
                      "input": "output_name"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleA.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "targets"
                    },
                    "value": {
                      "class": "File",
                      "location": "one-base.bed"
                    }
                  }
                ]
              },
              {
                "key": "next-base",
                "doc": "Select adjacent BED interval [17,18) on chrToy. The same fixture gives a header with no variant rows.",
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
                      "input": "output_name"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleA.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "targets"
                    },
                    "value": {
                      "class": "File",
                      "location": "next-base.bed"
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
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "output_name"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "output_name"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "output_name"
                      },
                      "value": "capture.stdout"
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "output_name"
                      },
                      "value": "capture.stderr"
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "targets"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "variant_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "known",
            "label": "Genotype candidate alleles",
            "doc": "Supply a tabix-indexed VCF and request evaluation of just its alleles.",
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
                "input": "output_name"
              },
              {
                "input": "alignments"
              },
              {
                "input": "sites"
              },
              {
                "input": "only_sites"
              },
              {
                "input": "bam"
              },
              {
                "input": "bam_list"
              },
              {
                "input": "region"
              },
              {
                "input": "targets"
              },
              {
                "input": "samples"
              },
              {
                "input": "populations"
              },
              {
                "input": "copy_map"
              },
              {
                "input": "basis"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              },
              {
                "input": "gap"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              },
              {
                "input": "alt_total"
              },
              {
                "input": "coverage"
              },
              {
                "input": "map_quality"
              },
              {
                "input": "base_quality"
              },
              {
                "input": "chunk"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "discrete"
              },
              {
                "input": "continuous"
              },
              {
                "input": "gq"
              },
              {
                "input": "strict"
              },
              {
                "input": "mono"
              },
              {
                "input": "per_base"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "output_name"
              },
              {
                "input": "alignments"
              },
              {
                "input": "sites"
              },
              {
                "input": "only_sites"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a tabix-indexed VCF and request evaluation of just its alleles.",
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
                      "input": "output_name"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleA.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "sites"
                    },
                    "value": {
                      "class": "File",
                      "location": "sites.vcf.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "only_sites"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-known",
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
                            "input": "output_name"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "output_name"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "output_name"
                      },
                      "value": "capture.stdout"
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "output_name"
                      },
                      "value": "capture.stderr"
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "sites"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "only_sites"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "variant_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "basis",
            "label": "Construct haplotypes from known alleles",
            "doc": "Supply indexed basis alleles to guide construction of haplotype candidates.",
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
                "input": "output_name"
              },
              {
                "input": "alignments"
              },
              {
                "input": "basis"
              },
              {
                "input": "gap"
              },
              {
                "input": "bam"
              },
              {
                "input": "bam_list"
              },
              {
                "input": "region"
              },
              {
                "input": "targets"
              },
              {
                "input": "samples"
              },
              {
                "input": "populations"
              },
              {
                "input": "copy_map"
              },
              {
                "input": "sites"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              },
              {
                "input": "alt_total"
              },
              {
                "input": "coverage"
              },
              {
                "input": "map_quality"
              },
              {
                "input": "base_quality"
              },
              {
                "input": "chunk"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "discrete"
              },
              {
                "input": "continuous"
              },
              {
                "input": "only_sites"
              },
              {
                "input": "gq"
              },
              {
                "input": "strict"
              },
              {
                "input": "mono"
              },
              {
                "input": "per_base"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "output_name"
              },
              {
                "input": "alignments"
              },
              {
                "input": "basis"
              },
              {
                "input": "gap"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply indexed basis alleles to guide construction of haplotype candidates.",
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
                      "input": "output_name"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleA.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "basis"
                    },
                    "value": {
                      "class": "File",
                      "location": "sites.vcf.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "gap"
                    },
                    "value": 3
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-basis",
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
                            "input": "output_name"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "output_name"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "output_name"
                      },
                      "value": "capture.stdout"
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "output_name"
                      },
                      "value": "capture.stderr"
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "basis"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "variant_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "gvcf",
            "label": "Report reference coverage",
            "doc": "Enable gVCF to include coverage at uncalled regions in the VCF destination.",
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
                "input": "output_name"
              },
              {
                "input": "alignments"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "bam"
              },
              {
                "input": "bam_list"
              },
              {
                "input": "region"
              },
              {
                "input": "targets"
              },
              {
                "input": "samples"
              },
              {
                "input": "populations"
              },
              {
                "input": "copy_map"
              },
              {
                "input": "sites"
              },
              {
                "input": "basis"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              },
              {
                "input": "gap"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              },
              {
                "input": "alt_total"
              },
              {
                "input": "coverage"
              },
              {
                "input": "map_quality"
              },
              {
                "input": "base_quality"
              },
              {
                "input": "chunk"
              },
              {
                "input": "discrete"
              },
              {
                "input": "continuous"
              },
              {
                "input": "only_sites"
              },
              {
                "input": "gq"
              },
              {
                "input": "strict"
              },
              {
                "input": "mono"
              },
              {
                "input": "per_base"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "output_name"
              },
              {
                "input": "alignments"
              },
              {
                "input": "gvcf"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Enable gVCF to include coverage at uncalled regions in the VCF destination.",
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
                      "input": "output_name"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleA.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "gvcf"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "blocks",
                "doc": "Write reference blocks with a specified chunk setting.",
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
                      "input": "output_name"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleA.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "gvcf"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "chunk"
                    },
                    "value": 8
                  }
                ]
              },
              {
                "key": "per-base",
                "doc": "Emit separate reference records.",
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
                      "input": "output_name"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleA.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "gvcf"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "per_base"
                    },
                    "value": "true"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-gvcf",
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
                            "input": "output_name"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "output_name"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "output_name"
                      },
                      "value": "capture.stdout"
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "output_name"
                      },
                      "value": "capture.stderr"
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "gvcf"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "variant_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "discrete",
            "label": "Call genotypes in a pool of known ploidy",
            "doc": "Specify pooled discrete mode and the number of genome copies.",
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
                "input": "output_name"
              },
              {
                "input": "alignments"
              },
              {
                "input": "discrete"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              },
              {
                "input": "bam"
              },
              {
                "input": "bam_list"
              },
              {
                "input": "region"
              },
              {
                "input": "targets"
              },
              {
                "input": "samples"
              },
              {
                "input": "populations"
              },
              {
                "input": "copy_map"
              },
              {
                "input": "sites"
              },
              {
                "input": "basis"
              },
              {
                "input": "gap"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              },
              {
                "input": "alt_total"
              },
              {
                "input": "coverage"
              },
              {
                "input": "map_quality"
              },
              {
                "input": "base_quality"
              },
              {
                "input": "chunk"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "continuous"
              },
              {
                "input": "only_sites"
              },
              {
                "input": "gq"
              },
              {
                "input": "strict"
              },
              {
                "input": "mono"
              },
              {
                "input": "per_base"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "output_name"
              },
              {
                "input": "alignments"
              },
              {
                "input": "discrete"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Specify pooled discrete mode and the number of genome copies.",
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
                      "input": "output_name"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleA.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "discrete"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "ploidy"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "best"
                    },
                    "value": 3
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-discrete",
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
                            "input": "output_name"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "output_name"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "output_name"
                      },
                      "value": "capture.stdout"
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "output_name"
                      },
                      "value": "capture.stderr"
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "eq",
                          "ref": {
                            "input": "discrete"
                          },
                          "value": true
                        },
                        {
                          "op": "gt",
                          "ref": {
                            "input": "ploidy"
                          },
                          "value": 0
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "variant_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "continuous",
            "label": "Report allele evidence across a pool",
            "doc": "Choose the continuous pooled model and read allele counts in the output.",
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
                "input": "output_name"
              },
              {
                "input": "alignments"
              },
              {
                "input": "continuous"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              },
              {
                "input": "bam"
              },
              {
                "input": "bam_list"
              },
              {
                "input": "region"
              },
              {
                "input": "targets"
              },
              {
                "input": "samples"
              },
              {
                "input": "populations"
              },
              {
                "input": "copy_map"
              },
              {
                "input": "sites"
              },
              {
                "input": "basis"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              },
              {
                "input": "gap"
              },
              {
                "input": "alt_total"
              },
              {
                "input": "coverage"
              },
              {
                "input": "map_quality"
              },
              {
                "input": "base_quality"
              },
              {
                "input": "chunk"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "discrete"
              },
              {
                "input": "only_sites"
              },
              {
                "input": "gq"
              },
              {
                "input": "strict"
              },
              {
                "input": "mono"
              },
              {
                "input": "per_base"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "output_name"
              },
              {
                "input": "alignments"
              },
              {
                "input": "continuous"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose the continuous pooled model and read allele counts in the output.",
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
                      "input": "output_name"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleA.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "continuous"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "fraction"
                    },
                    "value": 0.1
                  },
                  {
                    "ref": {
                      "input": "alt_count"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-continuous",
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
                            "input": "output_name"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "output_name"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "output_name"
                      },
                      "value": "capture.stdout"
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "output_name"
                      },
                      "value": "capture.stderr"
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "continuous"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "variant_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "sample-set",
            "label": "Call a named sample subset",
            "doc": "Select sample names from input headers. Population and copy-number files can describe that sample set.",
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
                "input": "output_name"
              },
              {
                "input": "alignments"
              },
              {
                "input": "samples"
              },
              {
                "input": "bam"
              },
              {
                "input": "bam_list"
              },
              {
                "input": "region"
              },
              {
                "input": "targets"
              },
              {
                "input": "populations"
              },
              {
                "input": "copy_map"
              },
              {
                "input": "sites"
              },
              {
                "input": "basis"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              },
              {
                "input": "gap"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              },
              {
                "input": "alt_total"
              },
              {
                "input": "coverage"
              },
              {
                "input": "map_quality"
              },
              {
                "input": "base_quality"
              },
              {
                "input": "chunk"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "discrete"
              },
              {
                "input": "continuous"
              },
              {
                "input": "only_sites"
              },
              {
                "input": "gq"
              },
              {
                "input": "strict"
              },
              {
                "input": "mono"
              },
              {
                "input": "per_base"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "output_name"
              },
              {
                "input": "alignments"
              },
              {
                "input": "samples"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select sample names from input headers. Population and copy-number files can describe that sample set.",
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
                      "input": "output_name"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleA.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "samples"
                    },
                    "value": {
                      "class": "File",
                      "location": "samples.txt"
                    }
                  }
                ]
              },
              {
                "key": "mapped",
                "doc": "Read sample A from its population and copy-number maps and emit strict genotype qualities.",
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
                      "input": "output_name"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleA.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "samples"
                    },
                    "value": {
                      "class": "File",
                      "location": "samples.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "populations"
                    },
                    "value": {
                      "class": "File",
                      "location": "pop.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "copy_map"
                    },
                    "value": {
                      "class": "File",
                      "location": "copies.bed"
                    }
                  },
                  {
                    "ref": {
                      "input": "gq"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "strict"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-sample-set",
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
                            "input": "output_name"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "output_name"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "output_name"
                      },
                      "value": "capture.stdout"
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "output_name"
                      },
                      "value": "capture.stderr"
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "samples"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "variant_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The caller writes to the chosen VCF file. Standard output is normally empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr for reference, sample, decoding and index errors. A failed interval seek can still exit zero.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "variant_file",
            "label": "Named call set",
            "doc": "The VCF or gVCF written to the exact relative name supplied with --vcf.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ],
            "output": "variant_file"
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "Coverage applies to the listed tasks. File contents, shared paths and runtime availability need checks in the caller's environment."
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
      "id": "#call-stream",
      "class": "CommandLineTool",
      "label": "Call from a BAM stream",
      "doc": "Redirect a finite coordinate-sorted BAM stream and supply the matching reference. Use indexed alignment files for interval selection: the release emitted a site outside the requested interval and exited zero when the same BAM was streamed. The stream form uses --stdin.",
      "baseCommand": [
        "taf-freebayes",
        "freebayes",
        "--stdin"
      ],
      "inputs": [
        {
          "id": "reference",
          "label": "Reference FASTA",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--fasta-reference",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the sequence used to align the reads.\nValue: One FASTA with contig names and lengths matching the alignments. The index sidecar appends .fai.\nIf omitted: The caller requires this option.\nConditions: Provide the matching .fai when staging a read-only FASTA. FreeBayes tries to create it beside an unindexed reference.\nExample: reference.fa with reference.fa.fai.",
          "taffish:cli": {
            "origin": "local",
            "long": "--fasta-reference",
            "short": "-f"
          },
          "secondaryFiles": [
            {
              "pattern": ".fai",
              "required": false
            }
          ]
        },
        {
          "id": "stream_source",
          "label": "Coordinate-sorted BAM stream",
          "type": "File",
          "taffish:inputRole": "input-path-or-stdin",
          "doc": "Purpose: Supply the bytes the native command reads on standard input.\nValue: A BAM byte stream with a valid header. A file supplies the finite stream in a CWL job.\nIf omitted: This task requires a finite source on stdin.\nConditions: Use a finite source with read groups matching the reference. The CWL adapter does not open an index for stdin.\nExample: sampleA.bam supplies the input bytes."
        },
        {
          "id": "samples",
          "label": "Sample-name subset",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 72,
            "prefix": "--samples",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Select the read-group samples to include.\nValue: One sample name per line from the alignment headers.\nIf omitted: All samples in the input are analyzed.\nConditions: The names must match SM fields.\nExample: samples.txt containing A.",
          "taffish:cli": {
            "origin": "local",
            "long": "--samples",
            "short": "-s"
          }
        },
        {
          "id": "populations",
          "label": "Sample populations",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 73,
            "prefix": "--populations",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Partition population-based inference by the supplied groups.\nValue: One sample and its population per line.\nIf omitted: The caller uses its usual population model without a supplied grouping.\nConditions: Use sample labels present in the input headers.\nExample: pop.tsv maps sample A to group1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--populations"
          }
        },
        {
          "id": "copy_map",
          "label": "Copy-number map",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 74,
            "prefix": "--cnv-map",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Set ploidy for selected samples or reference intervals.\nValue: Use sample and copy number, or contig, start, end, sample and copy number.\nIf omitted: The global ploidy applies.\nConditions: Identifiers must agree with the reference and sample headers.\nExample: copies.bed contains A and 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cnv-map",
            "short": "-A"
          }
        },
        {
          "id": "sites",
          "label": "Candidate alleles",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 75,
            "prefix": "--variant-input",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Include alleles from a supplied VCF in the candidate set.\nValue: A coordinate-sorted BGZF VCF and its matching tabix index for these forms.\nIf omitted: Candidates are discovered from alignments.\nConditions: Contigs and reference alleles must agree. Keep the .tbi beside the VCF.\nExample: sites.vcf.gz with sites.vcf.gz.tbi.",
          "taffish:cli": {
            "origin": "local",
            "long": "--variant-input",
            "short": "-@"
          },
          "secondaryFiles": [
            {
              "pattern": ".tbi",
              "required": true
            }
          ]
        },
        {
          "id": "basis",
          "label": "Haplotype basis VCF",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 76,
            "prefix": "--haplotype-basis-alleles",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use known alleles when constructing haplotype alleles.\nValue: A coordinate-sorted BGZF VCF with its tabix index.\nIf omitted: The caller builds haplotypes from the observed alleles.\nConditions: Supply the matching reference and .tbi.\nExample: sites.vcf.gz with sites.vcf.gz.tbi.",
          "taffish:cli": {
            "origin": "local",
            "long": "--haplotype-basis-alleles"
          },
          "secondaryFiles": [
            {
              "pattern": ".tbi",
              "required": true
            }
          ]
        },
        {
          "id": "ploidy",
          "label": "Default ploidy",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 100,
            "prefix": "--ploidy"
          },
          "doc": "Purpose: Set the number of chromosome copies used in the genotype model.\nValue: A positive integer copy count. The caller rejects zero and negative values.\nIf omitted: The native default is 2.\nConditions: For a discrete pool give the number of genome copies in the pool. A CNV map can override it by sample or interval.\nExample: 4 for the four-copy example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ploidy",
            "short": "-p"
          }
        },
        {
          "id": "best",
          "label": "SNP alleles retained",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 101,
            "prefix": "--use-best-n-alleles"
          },
          "doc": "Purpose: Restrict the number of SNP alleles evaluated at a site.\nValue: An integer count. Zero uses all candidate SNP alleles.\nIf omitted: All are considered.\nConditions: Alleles are ranked by summed supporting quality.\nExample: 3 counts the three best-supported SNP alleles.",
          "taffish:cli": {
            "origin": "local",
            "long": "--use-best-n-alleles",
            "short": "-n"
          }
        },
        {
          "id": "gap",
          "label": "Maximum complex gap",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 102,
            "prefix": "--haplotype-length"
          },
          "doc": "Purpose: Control the contiguous embedded match allowed within a haplotype call.\nValue: An integer number of bases. The parser also accepts --max-complex-gap and -E.\nIf omitted: The native default is 3 bases.\nConditions: Use -1 to disable clumping.\nExample: 3 allows an embedded match up to three bases.",
          "taffish:cli": {
            "origin": "local",
            "long": "--haplotype-length",
            "short": "-E"
          }
        },
        {
          "id": "fraction",
          "label": "Minimum alternate fraction",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 103,
            "prefix": "--min-alternate-fraction"
          },
          "doc": "Purpose: Set the minimum fraction of observations supporting an alternate allele in a sample.\nValue: A fraction from 0 to 1.\nIf omitted: The implementation initializes this to 0.05.\nConditions: Count and quality thresholds still apply.\nExample: 0.1 means ten percent.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-alternate-fraction",
            "short": "-F"
          }
        },
        {
          "id": "alt_count",
          "label": "Minimum alternate count",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 104,
            "prefix": "--min-alternate-count"
          },
          "doc": "Purpose: Set the minimum alternate observations in one sample.\nValue: An integer read count.\nIf omitted: The native default is 2.\nConditions: The fraction threshold is independent.\nExample: 1 for the documented small fixture.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-alternate-count",
            "short": "-C"
          }
        },
        {
          "id": "alt_total",
          "label": "Minimum total alternate count",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 105,
            "prefix": "--min-alternate-total"
          },
          "doc": "Purpose: Require a total number of alternate observations across samples.\nValue: An integer read count.\nIf omitted: The native default is 1.\nConditions: This threshold is across the population; the per-sample count is separate.\nExample: 1 supporting observation across all samples.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-alternate-total",
            "short": "-G"
          }
        },
        {
          "id": "coverage",
          "label": "Minimum site depth",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 106,
            "prefix": "--min-coverage"
          },
          "doc": "Purpose: Skip sites with less coverage than this threshold.\nValue: An integer count of observations at a site.\nIf omitted: The native default is 0.\nConditions: A high value can produce a VCF containing only a header.\nExample: 2 observations.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-coverage"
          }
        },
        {
          "id": "map_quality",
          "label": "Minimum mapping quality",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 107,
            "prefix": "--min-mapping-quality"
          },
          "doc": "Purpose: Exclude reads below this mapping quality.\nValue: An integer Phred-scaled mapping quality.\nIf omitted: The implementation initializes it to 1.\nConditions: This filters alignments before variant calling.\nExample: 20.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-mapping-quality",
            "short": "-m"
          }
        },
        {
          "id": "base_quality",
          "label": "Minimum base quality",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 108,
            "prefix": "--min-base-quality"
          },
          "doc": "Purpose: Exclude base observations below this score.\nValue: An integer Phred-scaled base quality.\nIf omitted: The implementation initializes it to 0.\nConditions: This filters observations before variant calling.\nExample: 15.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-base-quality",
            "short": "-q"
          }
        },
        {
          "id": "chunk",
          "label": "Reference-block length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 109,
            "prefix": "--gvcf-chunk"
          },
          "doc": "Purpose: Control the length used to emit reference coverage records in gVCF mode.\nValue: An integer number of bases.\nIf omitted: The native chunk setting is 0 and no fixed positive chunk size is requested.\nConditions: Select --gvcf to obtain gVCF blocks.\nExample: 8 bases in the fixture.",
          "taffish:cli": {
            "origin": "local",
            "long": "--gvcf-chunk"
          }
        },
        {
          "id": "gvcf",
          "label": "Emit gVCF reference coverage",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 120,
            "prefix": "--gvcf"
          },
          "doc": "Purpose: Add reference coverage records for uncalled regions.\nValue: A switch taking no value.\nIf omitted: The caller writes ordinary variant records.\nConditions: A reference block is distinct from a variant row.\nExample: Enable --gvcf for this behavior.",
          "taffish:cli": {
            "origin": "local",
            "long": "--gvcf"
          }
        },
        {
          "id": "discrete",
          "label": "Discrete pooled calling",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 121,
            "prefix": "--pooled-discrete"
          },
          "doc": "Purpose: Model a pool using a specified number of copies.\nValue: A switch taking no value.\nIf omitted: Standard sample-based genotypes are used unless another model is requested.\nConditions: For this form specify the pool ploidy.\nExample: Enable --pooled-discrete for this behavior.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pooled-discrete",
            "short": "-J"
          }
        },
        {
          "id": "continuous",
          "label": "Continuous pooled calling",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 122,
            "prefix": "--pooled-continuous"
          },
          "doc": "Purpose: Report alleles observed in a pool using the continuous pooled mode.\nValue: A switch taking no value.\nIf omitted: Standard sample-based calling applies unless another model is requested.\nConditions: Use a fraction and count suited to the data. The examples check the option path only.\nExample: Enable --pooled-continuous for this behavior.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pooled-continuous",
            "short": "-K"
          }
        },
        {
          "id": "only_sites",
          "label": "Genotype supplied alleles",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 123,
            "prefix": "--only-use-input-alleles"
          },
          "doc": "Purpose: Restrict evaluated alleles to the candidate VCF.\nValue: A switch taking no value.\nIf omitted: Observed alleles may also be considered.\nConditions: Supply a matched indexed VCF with --variant-input for this task.\nExample: Enable --only-use-input-alleles for this behavior.",
          "taffish:cli": {
            "origin": "local",
            "long": "--only-use-input-alleles",
            "short": "-l"
          }
        },
        {
          "id": "gq",
          "label": "Sample genotype qualities",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 124,
            "prefix": "--genotype-qualities"
          },
          "doc": "Purpose: Include per-sample genotype quality values.\nValue: A switch taking no value.\nIf omitted: The GQ calculation is disabled.\nConditions: Read the FORMAT/GQ column for each sample.\nExample: Enable --genotype-qualities for this behavior.",
          "taffish:cli": {
            "origin": "local",
            "long": "--genotype-qualities",
            "short": "-="
          }
        },
        {
          "id": "strict",
          "label": "Integer genotype quality",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 125,
            "prefix": "--strict-vcf"
          },
          "doc": "Purpose: Use the strict VCF representation of GQ.\nValue: A switch taking no value.\nIf omitted: The caller uses its usual VCF representation.\nConditions: Select genotype qualities if you need to inspect GQ.\nExample: Enable --strict-vcf for this behavior.",
          "taffish:cli": {
            "origin": "local",
            "long": "--strict-vcf"
          }
        },
        {
          "id": "mono",
          "label": "Include monomorphic sites",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 126,
            "prefix": "--report-monomorphic"
          },
          "doc": "Purpose: Also emit loci with no called alternate allele.\nValue: A switch taking no value.\nIf omitted: Only qualifying variant sites are reported in ordinary VCF mode.\nConditions: ALT can be a dot for a site without an alternate allele.\nExample: Enable --report-monomorphic for this behavior.",
          "taffish:cli": {
            "origin": "local",
            "long": "--report-monomorphic"
          }
        },
        {
          "id": "per_base",
          "label": "Per-base gVCF setting",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "true",
                "false"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 133,
            "prefix": "--gvcf-dont-use-chunk"
          },
          "doc": "Purpose: Select emission of individual reference positions in gVCF output.\nValue: Pass the literal word true for individual sites or false for native chunk handling.\nIf omitted: The native per-base setting is false.\nConditions: Enable gVCF. This option takes a value, including when the value is false.\nExample: true emits the fixture's reference records individually.",
          "taffish:cli": {
            "origin": "local",
            "long": "--gvcf-dont-use-chunk"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "VCF text with a #CHROM header and zero or more records. In gVCF mode expect additional reference coverage records.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Inspect stderr for reference, sample, decoding and index errors. A failed interval seek can still exit zero.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "A BAM byte stream with a valid header. A manual wrapper invocation can receive a pipe; the CWL job redirects this file."
        },
        "stdout": {
          "role": "data",
          "doc": "VCF text with a #CHROM header and zero or more records. In gVCF mode expect additional reference coverage records."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr for reference, sample, decoding and index errors. A failed interval seek can still exit zero."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The forms cover common calling inputs, models and output controls. Additional observation filters, priors, quality calibration, iterative search and debug controls are listed by the native help.",
          "Regional access from stdin is unreliable in this build and is documented separately. Filesystem paths and index contents are caller prerequisites.",
          "Use the native help for these additional parser options, which have no individual control here: --allele-balance-priors-off, --base-quality-cap, --binomial-obs-priors-off, --contamination-estimates, --debug, --dont-left-align-indels, --exclude-unobserved-genotypes, --genotype-variant-threshold, --genotyping-max-banddepth, --genotyping-max-iterations, --harmonic-indel-quality, --hwe-priors-off, --indel-exclusion-window, --legacy-gls, --limit-coverage, --min-alternate-qsum, --min-repeat-entropy, --min-repeat-size, --min-supporting-allele-qsum, --min-supporting-mapping-qsum, --mismatch-base-quality-threshold, --no-partial-observations, --no-population-priors, --observation-bias, --posterior-integration-limits, --prob-contamination, --pvar, --read-dependence-factor, --read-indel-limit, --read-max-mismatch-fraction, --read-mismatch-limit, --read-snp-limit, --reference-quality, --report-all-haplotype-alleles, --report-genotype-likelihood-max, --site-selection-max-iterations, --skip-coverage, --standard-filters, --theta, --throw-away-complex-obs, --throw-away-indel-obs, --throw-away-mnps-obs, --throw-away-snp-obs, --trim-complex-tail, --use-duplicate-reads, --use-mapping-quality, --use-reference-allele."
        ],
        "missingOutputs": [
          "When a FASTA index is absent, FreeBayes can write a .fai next to the input. A staged input directory may be temporary."
        ],
        "basis": "Tagged launcher, fixed upstream implementation and native products on both indexed platforms."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-03",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf"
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
                "input": "stream_source"
              },
              {
                "input": "samples"
              },
              {
                "input": "populations"
              },
              {
                "input": "copy_map"
              },
              {
                "input": "sites"
              },
              {
                "input": "basis"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              },
              {
                "input": "gap"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              },
              {
                "input": "alt_total"
              },
              {
                "input": "coverage"
              },
              {
                "input": "map_quality"
              },
              {
                "input": "base_quality"
              },
              {
                "input": "chunk"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "discrete"
              },
              {
                "input": "continuous"
              },
              {
                "input": "only_sites"
              },
              {
                "input": "gq"
              },
              {
                "input": "strict"
              },
              {
                "input": "mono"
              },
              {
                "input": "per_base"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "positive-ploidy",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "ploidy"
              },
              "value": 0
            },
            "doc": "FreeBayes rejects a supplied ploidy below one.",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "ploidy"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "variants",
            "label": "Call from a BAM stream",
            "doc": "Redirect a finite coordinate-sorted BAM stream and supply the matching reference. Use indexed alignment files for interval selection: the release emitted a site outside the requested interval and exited zero when the same BAM was streamed. The stream form uses --stdin.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "A BAM byte stream with a valid header. A manual wrapper invocation can receive a pipe; the CWL job redirects this file."
            },
            "inputs": [
              {
                "input": "reference"
              },
              {
                "input": "stream_source"
              },
              {
                "input": "samples"
              },
              {
                "input": "populations"
              },
              {
                "input": "copy_map"
              },
              {
                "input": "sites"
              },
              {
                "input": "basis"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              },
              {
                "input": "gap"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              },
              {
                "input": "alt_total"
              },
              {
                "input": "coverage"
              },
              {
                "input": "map_quality"
              },
              {
                "input": "base_quality"
              },
              {
                "input": "chunk"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "discrete"
              },
              {
                "input": "continuous"
              },
              {
                "input": "only_sites"
              },
              {
                "input": "gq"
              },
              {
                "input": "strict"
              },
              {
                "input": "mono"
              },
              {
                "input": "per_base"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "stream_source"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Redirect a finite coordinate-sorted BAM stream and supply the matching reference. Use indexed alignment files for interval selection: the release emitted a site outside the requested interval and exited zero when the same BAM was streamed. The stream form uses --stdin.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "sampleA.bam"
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
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "sampleA.bam"
                    }
                  }
                ]
              },
              {
                "key": "quality",
                "doc": "Filter mapped observations by quality and depth.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "sampleA.bam"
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
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "sampleA.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "coverage"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "map_quality"
                    },
                    "value": 20
                  },
                  {
                    "ref": {
                      "input": "base_quality"
                    },
                    "value": 15
                  },
                  {
                    "ref": {
                      "input": "alt_total"
                    },
                    "value": 1
                  }
                ]
              },
              {
                "key": "monomorphic",
                "doc": "Also report observed reference-only loci.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "sampleA.bam"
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
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "sampleA.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "mono"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "known",
            "label": "Genotype candidate alleles",
            "doc": "Supply a tabix-indexed VCF and request evaluation of just its alleles.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "A BAM byte stream with a valid header. A manual wrapper invocation can receive a pipe; the CWL job redirects this file."
            },
            "inputs": [
              {
                "input": "reference"
              },
              {
                "input": "stream_source"
              },
              {
                "input": "sites"
              },
              {
                "input": "only_sites"
              },
              {
                "input": "samples"
              },
              {
                "input": "populations"
              },
              {
                "input": "copy_map"
              },
              {
                "input": "basis"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              },
              {
                "input": "gap"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              },
              {
                "input": "alt_total"
              },
              {
                "input": "coverage"
              },
              {
                "input": "map_quality"
              },
              {
                "input": "base_quality"
              },
              {
                "input": "chunk"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "discrete"
              },
              {
                "input": "continuous"
              },
              {
                "input": "gq"
              },
              {
                "input": "strict"
              },
              {
                "input": "mono"
              },
              {
                "input": "per_base"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "stream_source"
              },
              {
                "input": "sites"
              },
              {
                "input": "only_sites"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a tabix-indexed VCF and request evaluation of just its alleles.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "sampleA.bam"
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
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "sampleA.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "sites"
                    },
                    "value": {
                      "class": "File",
                      "location": "sites.vcf.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "only_sites"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-known",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "sites"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "only_sites"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "basis",
            "label": "Construct haplotypes from known alleles",
            "doc": "Supply indexed basis alleles to guide construction of haplotype candidates.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "A BAM byte stream with a valid header. A manual wrapper invocation can receive a pipe; the CWL job redirects this file."
            },
            "inputs": [
              {
                "input": "reference"
              },
              {
                "input": "stream_source"
              },
              {
                "input": "basis"
              },
              {
                "input": "gap"
              },
              {
                "input": "samples"
              },
              {
                "input": "populations"
              },
              {
                "input": "copy_map"
              },
              {
                "input": "sites"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              },
              {
                "input": "alt_total"
              },
              {
                "input": "coverage"
              },
              {
                "input": "map_quality"
              },
              {
                "input": "base_quality"
              },
              {
                "input": "chunk"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "discrete"
              },
              {
                "input": "continuous"
              },
              {
                "input": "only_sites"
              },
              {
                "input": "gq"
              },
              {
                "input": "strict"
              },
              {
                "input": "mono"
              },
              {
                "input": "per_base"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "stream_source"
              },
              {
                "input": "basis"
              },
              {
                "input": "gap"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply indexed basis alleles to guide construction of haplotype candidates.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "sampleA.bam"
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
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "sampleA.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "basis"
                    },
                    "value": {
                      "class": "File",
                      "location": "sites.vcf.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "gap"
                    },
                    "value": 3
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-basis",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "basis"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "gvcf",
            "label": "Report reference coverage",
            "doc": "Enable gVCF to include coverage at uncalled regions in the VCF destination.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "A BAM byte stream with a valid header. A manual wrapper invocation can receive a pipe; the CWL job redirects this file."
            },
            "inputs": [
              {
                "input": "reference"
              },
              {
                "input": "stream_source"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "samples"
              },
              {
                "input": "populations"
              },
              {
                "input": "copy_map"
              },
              {
                "input": "sites"
              },
              {
                "input": "basis"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              },
              {
                "input": "gap"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              },
              {
                "input": "alt_total"
              },
              {
                "input": "coverage"
              },
              {
                "input": "map_quality"
              },
              {
                "input": "base_quality"
              },
              {
                "input": "chunk"
              },
              {
                "input": "discrete"
              },
              {
                "input": "continuous"
              },
              {
                "input": "only_sites"
              },
              {
                "input": "gq"
              },
              {
                "input": "strict"
              },
              {
                "input": "mono"
              },
              {
                "input": "per_base"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "stream_source"
              },
              {
                "input": "gvcf"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Enable gVCF to include coverage at uncalled regions in the VCF destination.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "sampleA.bam"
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
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "sampleA.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "gvcf"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "blocks",
                "doc": "Write reference blocks with a specified chunk setting.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "sampleA.bam"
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
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "sampleA.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "gvcf"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "chunk"
                    },
                    "value": 8
                  }
                ]
              },
              {
                "key": "per-base",
                "doc": "Emit separate reference records.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "sampleA.bam"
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
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "sampleA.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "gvcf"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "per_base"
                    },
                    "value": "true"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-gvcf",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "gvcf"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "discrete",
            "label": "Call genotypes in a pool of known ploidy",
            "doc": "Specify pooled discrete mode and the number of genome copies.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "A BAM byte stream with a valid header. A manual wrapper invocation can receive a pipe; the CWL job redirects this file."
            },
            "inputs": [
              {
                "input": "reference"
              },
              {
                "input": "stream_source"
              },
              {
                "input": "discrete"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              },
              {
                "input": "samples"
              },
              {
                "input": "populations"
              },
              {
                "input": "copy_map"
              },
              {
                "input": "sites"
              },
              {
                "input": "basis"
              },
              {
                "input": "gap"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              },
              {
                "input": "alt_total"
              },
              {
                "input": "coverage"
              },
              {
                "input": "map_quality"
              },
              {
                "input": "base_quality"
              },
              {
                "input": "chunk"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "continuous"
              },
              {
                "input": "only_sites"
              },
              {
                "input": "gq"
              },
              {
                "input": "strict"
              },
              {
                "input": "mono"
              },
              {
                "input": "per_base"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "stream_source"
              },
              {
                "input": "discrete"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Specify pooled discrete mode and the number of genome copies.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "sampleA.bam"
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
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "sampleA.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "discrete"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "ploidy"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "best"
                    },
                    "value": 3
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-discrete",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "discrete"
                      },
                      "value": true
                    },
                    {
                      "op": "gt",
                      "ref": {
                        "input": "ploidy"
                      },
                      "value": 0
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "continuous",
            "label": "Report allele evidence across a pool",
            "doc": "Choose the continuous pooled model and read allele counts in the output.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "A BAM byte stream with a valid header. A manual wrapper invocation can receive a pipe; the CWL job redirects this file."
            },
            "inputs": [
              {
                "input": "reference"
              },
              {
                "input": "stream_source"
              },
              {
                "input": "continuous"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              },
              {
                "input": "samples"
              },
              {
                "input": "populations"
              },
              {
                "input": "copy_map"
              },
              {
                "input": "sites"
              },
              {
                "input": "basis"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              },
              {
                "input": "gap"
              },
              {
                "input": "alt_total"
              },
              {
                "input": "coverage"
              },
              {
                "input": "map_quality"
              },
              {
                "input": "base_quality"
              },
              {
                "input": "chunk"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "discrete"
              },
              {
                "input": "only_sites"
              },
              {
                "input": "gq"
              },
              {
                "input": "strict"
              },
              {
                "input": "mono"
              },
              {
                "input": "per_base"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "stream_source"
              },
              {
                "input": "continuous"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose the continuous pooled model and read allele counts in the output.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "sampleA.bam"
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
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "sampleA.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "continuous"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "fraction"
                    },
                    "value": 0.1
                  },
                  {
                    "ref": {
                      "input": "alt_count"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-continuous",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "continuous"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "sample-set",
            "label": "Call a named sample subset",
            "doc": "Select sample names from input headers. Population and copy-number files can describe that sample set.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "A BAM byte stream with a valid header. A manual wrapper invocation can receive a pipe; the CWL job redirects this file."
            },
            "inputs": [
              {
                "input": "reference"
              },
              {
                "input": "stream_source"
              },
              {
                "input": "samples"
              },
              {
                "input": "populations"
              },
              {
                "input": "copy_map"
              },
              {
                "input": "sites"
              },
              {
                "input": "basis"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              },
              {
                "input": "gap"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              },
              {
                "input": "alt_total"
              },
              {
                "input": "coverage"
              },
              {
                "input": "map_quality"
              },
              {
                "input": "base_quality"
              },
              {
                "input": "chunk"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "discrete"
              },
              {
                "input": "continuous"
              },
              {
                "input": "only_sites"
              },
              {
                "input": "gq"
              },
              {
                "input": "strict"
              },
              {
                "input": "mono"
              },
              {
                "input": "per_base"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "stream_source"
              },
              {
                "input": "samples"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select sample names from input headers. Population and copy-number files can describe that sample set.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "sampleA.bam"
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
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "sampleA.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "samples"
                    },
                    "value": {
                      "class": "File",
                      "location": "samples.txt"
                    }
                  }
                ]
              },
              {
                "key": "mapped",
                "doc": "Read sample A from its population and copy-number maps and emit strict genotype qualities.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "sampleA.bam"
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
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "sampleA.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "samples"
                    },
                    "value": {
                      "class": "File",
                      "location": "samples.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "populations"
                    },
                    "value": {
                      "class": "File",
                      "location": "pop.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "copy_map"
                    },
                    "value": {
                      "class": "File",
                      "location": "copies.bed"
                    }
                  },
                  {
                    "ref": {
                      "input": "gq"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "strict"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-sample-set",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "samples"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "VCF text with a #CHROM header and zero or more records. In gVCF mode expect additional reference coverage records.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr for reference, sample, decoding and index errors. A failed interval seek can still exit zero.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "Coverage applies to the listed tasks. File contents, shared paths and runtime availability need checks in the caller's environment."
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
      "id": "#call-stream-named",
      "class": "CommandLineTool",
      "label": "Call from a BAM stream into a named VCF",
      "doc": "Redirect a finite coordinate-sorted BAM stream and supply the matching reference. Use indexed alignment files for interval selection: the release emitted a site outside the requested interval and exited zero when the same BAM was streamed. The stream form uses --stdin.",
      "baseCommand": [
        "taf-freebayes",
        "freebayes",
        "--stdin"
      ],
      "inputs": [
        {
          "id": "reference",
          "label": "Reference FASTA",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--fasta-reference",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the sequence used to align the reads.\nValue: One FASTA with contig names and lengths matching the alignments. The index sidecar appends .fai.\nIf omitted: The caller requires this option.\nConditions: Provide the matching .fai when staging a read-only FASTA. FreeBayes tries to create it beside an unindexed reference.\nExample: reference.fa with reference.fa.fai.",
          "taffish:cli": {
            "origin": "local",
            "long": "--fasta-reference",
            "short": "-f"
          },
          "secondaryFiles": [
            {
              "pattern": ".fai",
              "required": false
            }
          ]
        },
        {
          "id": "output_name",
          "label": "VCF destination",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 201,
            "prefix": "--vcf",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the call set directly to a named VCF.\nValue: A new relative filename in the writable job directory.\nIf omitted: This named-output form requires a destination. Choose the stdout form to omit --vcf.\nConditions: An existing destination can be replaced. Choose a name distinct from captured streams and input files.\nExample: calls.vcf.",
          "taffish:cli": {
            "origin": "local",
            "long": "--vcf",
            "short": "-v"
          }
        },
        {
          "id": "stream_source",
          "label": "Coordinate-sorted BAM stream",
          "type": "File",
          "taffish:inputRole": "input-path-or-stdin",
          "doc": "Purpose: Supply the bytes the native command reads on standard input.\nValue: A BAM byte stream with a valid header. A file supplies the finite stream in a CWL job.\nIf omitted: This task requires a finite source on stdin.\nConditions: Use a finite source with read groups matching the reference. The CWL adapter does not open an index for stdin.\nExample: sampleA.bam supplies the input bytes."
        },
        {
          "id": "samples",
          "label": "Sample-name subset",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 73,
            "prefix": "--samples",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Select the read-group samples to include.\nValue: One sample name per line from the alignment headers.\nIf omitted: All samples in the input are analyzed.\nConditions: The names must match SM fields.\nExample: samples.txt containing A.",
          "taffish:cli": {
            "origin": "local",
            "long": "--samples",
            "short": "-s"
          }
        },
        {
          "id": "populations",
          "label": "Sample populations",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 74,
            "prefix": "--populations",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Partition population-based inference by the supplied groups.\nValue: One sample and its population per line.\nIf omitted: The caller uses its usual population model without a supplied grouping.\nConditions: Use sample labels present in the input headers.\nExample: pop.tsv maps sample A to group1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--populations"
          }
        },
        {
          "id": "copy_map",
          "label": "Copy-number map",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 75,
            "prefix": "--cnv-map",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Set ploidy for selected samples or reference intervals.\nValue: Use sample and copy number, or contig, start, end, sample and copy number.\nIf omitted: The global ploidy applies.\nConditions: Identifiers must agree with the reference and sample headers.\nExample: copies.bed contains A and 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cnv-map",
            "short": "-A"
          }
        },
        {
          "id": "sites",
          "label": "Candidate alleles",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 76,
            "prefix": "--variant-input",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Include alleles from a supplied VCF in the candidate set.\nValue: A coordinate-sorted BGZF VCF and its matching tabix index for these forms.\nIf omitted: Candidates are discovered from alignments.\nConditions: Contigs and reference alleles must agree. Keep the .tbi beside the VCF.\nExample: sites.vcf.gz with sites.vcf.gz.tbi.",
          "taffish:cli": {
            "origin": "local",
            "long": "--variant-input",
            "short": "-@"
          },
          "secondaryFiles": [
            {
              "pattern": ".tbi",
              "required": true
            }
          ]
        },
        {
          "id": "basis",
          "label": "Haplotype basis VCF",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 77,
            "prefix": "--haplotype-basis-alleles",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use known alleles when constructing haplotype alleles.\nValue: A coordinate-sorted BGZF VCF with its tabix index.\nIf omitted: The caller builds haplotypes from the observed alleles.\nConditions: Supply the matching reference and .tbi.\nExample: sites.vcf.gz with sites.vcf.gz.tbi.",
          "taffish:cli": {
            "origin": "local",
            "long": "--haplotype-basis-alleles"
          },
          "secondaryFiles": [
            {
              "pattern": ".tbi",
              "required": true
            }
          ]
        },
        {
          "id": "ploidy",
          "label": "Default ploidy",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 100,
            "prefix": "--ploidy"
          },
          "doc": "Purpose: Set the number of chromosome copies used in the genotype model.\nValue: A positive integer copy count. The caller rejects zero and negative values.\nIf omitted: The native default is 2.\nConditions: For a discrete pool give the number of genome copies in the pool. A CNV map can override it by sample or interval.\nExample: 4 for the four-copy example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ploidy",
            "short": "-p"
          }
        },
        {
          "id": "best",
          "label": "SNP alleles retained",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 101,
            "prefix": "--use-best-n-alleles"
          },
          "doc": "Purpose: Restrict the number of SNP alleles evaluated at a site.\nValue: An integer count. Zero uses all candidate SNP alleles.\nIf omitted: All are considered.\nConditions: Alleles are ranked by summed supporting quality.\nExample: 3 counts the three best-supported SNP alleles.",
          "taffish:cli": {
            "origin": "local",
            "long": "--use-best-n-alleles",
            "short": "-n"
          }
        },
        {
          "id": "gap",
          "label": "Maximum complex gap",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 102,
            "prefix": "--haplotype-length"
          },
          "doc": "Purpose: Control the contiguous embedded match allowed within a haplotype call.\nValue: An integer number of bases. The parser also accepts --max-complex-gap and -E.\nIf omitted: The native default is 3 bases.\nConditions: Use -1 to disable clumping.\nExample: 3 allows an embedded match up to three bases.",
          "taffish:cli": {
            "origin": "local",
            "long": "--haplotype-length",
            "short": "-E"
          }
        },
        {
          "id": "fraction",
          "label": "Minimum alternate fraction",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 103,
            "prefix": "--min-alternate-fraction"
          },
          "doc": "Purpose: Set the minimum fraction of observations supporting an alternate allele in a sample.\nValue: A fraction from 0 to 1.\nIf omitted: The implementation initializes this to 0.05.\nConditions: Count and quality thresholds still apply.\nExample: 0.1 means ten percent.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-alternate-fraction",
            "short": "-F"
          }
        },
        {
          "id": "alt_count",
          "label": "Minimum alternate count",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 104,
            "prefix": "--min-alternate-count"
          },
          "doc": "Purpose: Set the minimum alternate observations in one sample.\nValue: An integer read count.\nIf omitted: The native default is 2.\nConditions: The fraction threshold is independent.\nExample: 1 for the documented small fixture.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-alternate-count",
            "short": "-C"
          }
        },
        {
          "id": "alt_total",
          "label": "Minimum total alternate count",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 105,
            "prefix": "--min-alternate-total"
          },
          "doc": "Purpose: Require a total number of alternate observations across samples.\nValue: An integer read count.\nIf omitted: The native default is 1.\nConditions: This threshold is across the population; the per-sample count is separate.\nExample: 1 supporting observation across all samples.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-alternate-total",
            "short": "-G"
          }
        },
        {
          "id": "coverage",
          "label": "Minimum site depth",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 106,
            "prefix": "--min-coverage"
          },
          "doc": "Purpose: Skip sites with less coverage than this threshold.\nValue: An integer count of observations at a site.\nIf omitted: The native default is 0.\nConditions: A high value can produce a VCF containing only a header.\nExample: 2 observations.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-coverage"
          }
        },
        {
          "id": "map_quality",
          "label": "Minimum mapping quality",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 107,
            "prefix": "--min-mapping-quality"
          },
          "doc": "Purpose: Exclude reads below this mapping quality.\nValue: An integer Phred-scaled mapping quality.\nIf omitted: The implementation initializes it to 1.\nConditions: This filters alignments before variant calling.\nExample: 20.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-mapping-quality",
            "short": "-m"
          }
        },
        {
          "id": "base_quality",
          "label": "Minimum base quality",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 108,
            "prefix": "--min-base-quality"
          },
          "doc": "Purpose: Exclude base observations below this score.\nValue: An integer Phred-scaled base quality.\nIf omitted: The implementation initializes it to 0.\nConditions: This filters observations before variant calling.\nExample: 15.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-base-quality",
            "short": "-q"
          }
        },
        {
          "id": "chunk",
          "label": "Reference-block length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 109,
            "prefix": "--gvcf-chunk"
          },
          "doc": "Purpose: Control the length used to emit reference coverage records in gVCF mode.\nValue: An integer number of bases.\nIf omitted: The native chunk setting is 0 and no fixed positive chunk size is requested.\nConditions: Select --gvcf to obtain gVCF blocks.\nExample: 8 bases in the fixture.",
          "taffish:cli": {
            "origin": "local",
            "long": "--gvcf-chunk"
          }
        },
        {
          "id": "gvcf",
          "label": "Emit gVCF reference coverage",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 120,
            "prefix": "--gvcf"
          },
          "doc": "Purpose: Add reference coverage records for uncalled regions.\nValue: A switch taking no value.\nIf omitted: The caller writes ordinary variant records.\nConditions: A reference block is distinct from a variant row.\nExample: Enable --gvcf for this behavior.",
          "taffish:cli": {
            "origin": "local",
            "long": "--gvcf"
          }
        },
        {
          "id": "discrete",
          "label": "Discrete pooled calling",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 121,
            "prefix": "--pooled-discrete"
          },
          "doc": "Purpose: Model a pool using a specified number of copies.\nValue: A switch taking no value.\nIf omitted: Standard sample-based genotypes are used unless another model is requested.\nConditions: For this form specify the pool ploidy.\nExample: Enable --pooled-discrete for this behavior.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pooled-discrete",
            "short": "-J"
          }
        },
        {
          "id": "continuous",
          "label": "Continuous pooled calling",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 122,
            "prefix": "--pooled-continuous"
          },
          "doc": "Purpose: Report alleles observed in a pool using the continuous pooled mode.\nValue: A switch taking no value.\nIf omitted: Standard sample-based calling applies unless another model is requested.\nConditions: Use a fraction and count suited to the data. The examples check the option path only.\nExample: Enable --pooled-continuous for this behavior.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pooled-continuous",
            "short": "-K"
          }
        },
        {
          "id": "only_sites",
          "label": "Genotype supplied alleles",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 123,
            "prefix": "--only-use-input-alleles"
          },
          "doc": "Purpose: Restrict evaluated alleles to the candidate VCF.\nValue: A switch taking no value.\nIf omitted: Observed alleles may also be considered.\nConditions: Supply a matched indexed VCF with --variant-input for this task.\nExample: Enable --only-use-input-alleles for this behavior.",
          "taffish:cli": {
            "origin": "local",
            "long": "--only-use-input-alleles",
            "short": "-l"
          }
        },
        {
          "id": "gq",
          "label": "Sample genotype qualities",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 124,
            "prefix": "--genotype-qualities"
          },
          "doc": "Purpose: Include per-sample genotype quality values.\nValue: A switch taking no value.\nIf omitted: The GQ calculation is disabled.\nConditions: Read the FORMAT/GQ column for each sample.\nExample: Enable --genotype-qualities for this behavior.",
          "taffish:cli": {
            "origin": "local",
            "long": "--genotype-qualities",
            "short": "-="
          }
        },
        {
          "id": "strict",
          "label": "Integer genotype quality",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 125,
            "prefix": "--strict-vcf"
          },
          "doc": "Purpose: Use the strict VCF representation of GQ.\nValue: A switch taking no value.\nIf omitted: The caller uses its usual VCF representation.\nConditions: Select genotype qualities if you need to inspect GQ.\nExample: Enable --strict-vcf for this behavior.",
          "taffish:cli": {
            "origin": "local",
            "long": "--strict-vcf"
          }
        },
        {
          "id": "mono",
          "label": "Include monomorphic sites",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 126,
            "prefix": "--report-monomorphic"
          },
          "doc": "Purpose: Also emit loci with no called alternate allele.\nValue: A switch taking no value.\nIf omitted: Only qualifying variant sites are reported in ordinary VCF mode.\nConditions: ALT can be a dot for a site without an alternate allele.\nExample: Enable --report-monomorphic for this behavior.",
          "taffish:cli": {
            "origin": "local",
            "long": "--report-monomorphic"
          }
        },
        {
          "id": "per_base",
          "label": "Per-base gVCF setting",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "true",
                "false"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 133,
            "prefix": "--gvcf-dont-use-chunk"
          },
          "doc": "Purpose: Select emission of individual reference positions in gVCF output.\nValue: Pass the literal word true for individual sites or false for native chunk handling.\nIf omitted: The native per-base setting is false.\nConditions: Enable gVCF. This option takes a value, including when the value is false.\nExample: true emits the fixture's reference records individually.",
          "taffish:cli": {
            "origin": "local",
            "long": "--gvcf-dont-use-chunk"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The caller writes to the chosen VCF file. Standard output is normally empty.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Inspect stderr for reference, sample, decoding and index errors. A failed interval seek can still exit zero.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "variant_file",
          "label": "Named call set",
          "doc": "The VCF or gVCF written to the exact relative name supplied with --vcf.",
          "type": "File",
          "outputBinding": {
            "glob": "$(inputs.output_name)"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "A BAM byte stream with a valid header. A manual wrapper invocation can receive a pipe; the CWL job redirects this file."
        },
        "stdout": {
          "role": "data",
          "doc": "The caller writes to the chosen VCF file. Standard output is normally empty."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr for reference, sample, decoding and index errors. A failed interval seek can still exit zero."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The forms cover common calling inputs, models and output controls. Additional observation filters, priors, quality calibration, iterative search and debug controls are listed by the native help.",
          "Regional access from stdin is unreliable in this build and is documented separately. Filesystem paths and index contents are caller prerequisites.",
          "Use the native help for these additional parser options, which have no individual control here: --allele-balance-priors-off, --base-quality-cap, --binomial-obs-priors-off, --contamination-estimates, --debug, --dont-left-align-indels, --exclude-unobserved-genotypes, --genotype-variant-threshold, --genotyping-max-banddepth, --genotyping-max-iterations, --harmonic-indel-quality, --hwe-priors-off, --indel-exclusion-window, --legacy-gls, --limit-coverage, --min-alternate-qsum, --min-repeat-entropy, --min-repeat-size, --min-supporting-allele-qsum, --min-supporting-mapping-qsum, --mismatch-base-quality-threshold, --no-partial-observations, --no-population-priors, --observation-bias, --posterior-integration-limits, --prob-contamination, --pvar, --read-dependence-factor, --read-indel-limit, --read-max-mismatch-fraction, --read-mismatch-limit, --read-snp-limit, --reference-quality, --report-all-haplotype-alleles, --report-genotype-likelihood-max, --site-selection-max-iterations, --skip-coverage, --standard-filters, --theta, --throw-away-complex-obs, --throw-away-indel-obs, --throw-away-mnps-obs, --throw-away-snp-obs, --trim-complex-tail, --use-duplicate-reads, --use-mapping-quality, --use-reference-allele."
        ],
        "missingOutputs": [
          "When a FASTA index is absent, FreeBayes can write a .fai next to the input. A staged input directory may be temporary."
        ],
        "basis": "Tagged launcher, fixed upstream implementation and native products on both indexed platforms."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-03",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf"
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
                "input": "output_name"
              },
              {
                "input": "stream_source"
              },
              {
                "input": "samples"
              },
              {
                "input": "populations"
              },
              {
                "input": "copy_map"
              },
              {
                "input": "sites"
              },
              {
                "input": "basis"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              },
              {
                "input": "gap"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              },
              {
                "input": "alt_total"
              },
              {
                "input": "coverage"
              },
              {
                "input": "map_quality"
              },
              {
                "input": "base_quality"
              },
              {
                "input": "chunk"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "discrete"
              },
              {
                "input": "continuous"
              },
              {
                "input": "only_sites"
              },
              {
                "input": "gq"
              },
              {
                "input": "strict"
              },
              {
                "input": "mono"
              },
              {
                "input": "per_base"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "positive-ploidy",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "ploidy"
              },
              "value": 0
            },
            "doc": "FreeBayes rejects a supplied ploidy below one.",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "ploidy"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "variants",
            "label": "Call from a BAM stream into a named VCF",
            "doc": "Redirect a finite coordinate-sorted BAM stream and supply the matching reference. Use indexed alignment files for interval selection: the release emitted a site outside the requested interval and exited zero when the same BAM was streamed. The stream form uses --stdin.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "A BAM byte stream with a valid header. A manual wrapper invocation can receive a pipe; the CWL job redirects this file."
            },
            "inputs": [
              {
                "input": "reference"
              },
              {
                "input": "output_name"
              },
              {
                "input": "stream_source"
              },
              {
                "input": "samples"
              },
              {
                "input": "populations"
              },
              {
                "input": "copy_map"
              },
              {
                "input": "sites"
              },
              {
                "input": "basis"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              },
              {
                "input": "gap"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              },
              {
                "input": "alt_total"
              },
              {
                "input": "coverage"
              },
              {
                "input": "map_quality"
              },
              {
                "input": "base_quality"
              },
              {
                "input": "chunk"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "discrete"
              },
              {
                "input": "continuous"
              },
              {
                "input": "only_sites"
              },
              {
                "input": "gq"
              },
              {
                "input": "strict"
              },
              {
                "input": "mono"
              },
              {
                "input": "per_base"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "output_name"
              },
              {
                "input": "stream_source"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Redirect a finite coordinate-sorted BAM stream and supply the matching reference. Use indexed alignment files for interval selection: the release emitted a site outside the requested interval and exited zero when the same BAM was streamed. The stream form uses --stdin.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "sampleA.bam"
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
                      "input": "output_name"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "sampleA.bam"
                    }
                  }
                ]
              },
              {
                "key": "quality",
                "doc": "Filter mapped observations by quality and depth.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "sampleA.bam"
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
                      "input": "output_name"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "sampleA.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "coverage"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "map_quality"
                    },
                    "value": 20
                  },
                  {
                    "ref": {
                      "input": "base_quality"
                    },
                    "value": 15
                  },
                  {
                    "ref": {
                      "input": "alt_total"
                    },
                    "value": 1
                  }
                ]
              },
              {
                "key": "monomorphic",
                "doc": "Also report observed reference-only loci.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "sampleA.bam"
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
                      "input": "output_name"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "sampleA.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "mono"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-variants",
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
                            "input": "output_name"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "output_name"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "output_name"
                      },
                      "value": "capture.stdout"
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "output_name"
                      },
                      "value": "capture.stderr"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "variant_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "known",
            "label": "Genotype candidate alleles",
            "doc": "Supply a tabix-indexed VCF and request evaluation of just its alleles.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "A BAM byte stream with a valid header. A manual wrapper invocation can receive a pipe; the CWL job redirects this file."
            },
            "inputs": [
              {
                "input": "reference"
              },
              {
                "input": "output_name"
              },
              {
                "input": "stream_source"
              },
              {
                "input": "sites"
              },
              {
                "input": "only_sites"
              },
              {
                "input": "samples"
              },
              {
                "input": "populations"
              },
              {
                "input": "copy_map"
              },
              {
                "input": "basis"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              },
              {
                "input": "gap"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              },
              {
                "input": "alt_total"
              },
              {
                "input": "coverage"
              },
              {
                "input": "map_quality"
              },
              {
                "input": "base_quality"
              },
              {
                "input": "chunk"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "discrete"
              },
              {
                "input": "continuous"
              },
              {
                "input": "gq"
              },
              {
                "input": "strict"
              },
              {
                "input": "mono"
              },
              {
                "input": "per_base"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "output_name"
              },
              {
                "input": "stream_source"
              },
              {
                "input": "sites"
              },
              {
                "input": "only_sites"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a tabix-indexed VCF and request evaluation of just its alleles.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "sampleA.bam"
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
                      "input": "output_name"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "sampleA.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "sites"
                    },
                    "value": {
                      "class": "File",
                      "location": "sites.vcf.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "only_sites"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-known",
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
                            "input": "output_name"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "output_name"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "output_name"
                      },
                      "value": "capture.stdout"
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "output_name"
                      },
                      "value": "capture.stderr"
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "sites"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "only_sites"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "variant_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "basis",
            "label": "Construct haplotypes from known alleles",
            "doc": "Supply indexed basis alleles to guide construction of haplotype candidates.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "A BAM byte stream with a valid header. A manual wrapper invocation can receive a pipe; the CWL job redirects this file."
            },
            "inputs": [
              {
                "input": "reference"
              },
              {
                "input": "output_name"
              },
              {
                "input": "stream_source"
              },
              {
                "input": "basis"
              },
              {
                "input": "gap"
              },
              {
                "input": "samples"
              },
              {
                "input": "populations"
              },
              {
                "input": "copy_map"
              },
              {
                "input": "sites"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              },
              {
                "input": "alt_total"
              },
              {
                "input": "coverage"
              },
              {
                "input": "map_quality"
              },
              {
                "input": "base_quality"
              },
              {
                "input": "chunk"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "discrete"
              },
              {
                "input": "continuous"
              },
              {
                "input": "only_sites"
              },
              {
                "input": "gq"
              },
              {
                "input": "strict"
              },
              {
                "input": "mono"
              },
              {
                "input": "per_base"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "output_name"
              },
              {
                "input": "stream_source"
              },
              {
                "input": "basis"
              },
              {
                "input": "gap"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply indexed basis alleles to guide construction of haplotype candidates.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "sampleA.bam"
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
                      "input": "output_name"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "sampleA.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "basis"
                    },
                    "value": {
                      "class": "File",
                      "location": "sites.vcf.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "gap"
                    },
                    "value": 3
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-basis",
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
                            "input": "output_name"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "output_name"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "output_name"
                      },
                      "value": "capture.stdout"
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "output_name"
                      },
                      "value": "capture.stderr"
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "basis"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "variant_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "gvcf",
            "label": "Report reference coverage",
            "doc": "Enable gVCF to include coverage at uncalled regions in the VCF destination.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "A BAM byte stream with a valid header. A manual wrapper invocation can receive a pipe; the CWL job redirects this file."
            },
            "inputs": [
              {
                "input": "reference"
              },
              {
                "input": "output_name"
              },
              {
                "input": "stream_source"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "samples"
              },
              {
                "input": "populations"
              },
              {
                "input": "copy_map"
              },
              {
                "input": "sites"
              },
              {
                "input": "basis"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              },
              {
                "input": "gap"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              },
              {
                "input": "alt_total"
              },
              {
                "input": "coverage"
              },
              {
                "input": "map_quality"
              },
              {
                "input": "base_quality"
              },
              {
                "input": "chunk"
              },
              {
                "input": "discrete"
              },
              {
                "input": "continuous"
              },
              {
                "input": "only_sites"
              },
              {
                "input": "gq"
              },
              {
                "input": "strict"
              },
              {
                "input": "mono"
              },
              {
                "input": "per_base"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "output_name"
              },
              {
                "input": "stream_source"
              },
              {
                "input": "gvcf"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Enable gVCF to include coverage at uncalled regions in the VCF destination.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "sampleA.bam"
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
                      "input": "output_name"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "sampleA.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "gvcf"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "blocks",
                "doc": "Write reference blocks with a specified chunk setting.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "sampleA.bam"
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
                      "input": "output_name"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "sampleA.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "gvcf"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "chunk"
                    },
                    "value": 8
                  }
                ]
              },
              {
                "key": "per-base",
                "doc": "Emit separate reference records.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "sampleA.bam"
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
                      "input": "output_name"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "sampleA.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "gvcf"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "per_base"
                    },
                    "value": "true"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-gvcf",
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
                            "input": "output_name"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "output_name"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "output_name"
                      },
                      "value": "capture.stdout"
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "output_name"
                      },
                      "value": "capture.stderr"
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "gvcf"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "variant_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "discrete",
            "label": "Call genotypes in a pool of known ploidy",
            "doc": "Specify pooled discrete mode and the number of genome copies.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "A BAM byte stream with a valid header. A manual wrapper invocation can receive a pipe; the CWL job redirects this file."
            },
            "inputs": [
              {
                "input": "reference"
              },
              {
                "input": "output_name"
              },
              {
                "input": "stream_source"
              },
              {
                "input": "discrete"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              },
              {
                "input": "samples"
              },
              {
                "input": "populations"
              },
              {
                "input": "copy_map"
              },
              {
                "input": "sites"
              },
              {
                "input": "basis"
              },
              {
                "input": "gap"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              },
              {
                "input": "alt_total"
              },
              {
                "input": "coverage"
              },
              {
                "input": "map_quality"
              },
              {
                "input": "base_quality"
              },
              {
                "input": "chunk"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "continuous"
              },
              {
                "input": "only_sites"
              },
              {
                "input": "gq"
              },
              {
                "input": "strict"
              },
              {
                "input": "mono"
              },
              {
                "input": "per_base"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "output_name"
              },
              {
                "input": "stream_source"
              },
              {
                "input": "discrete"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Specify pooled discrete mode and the number of genome copies.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "sampleA.bam"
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
                      "input": "output_name"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "sampleA.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "discrete"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "ploidy"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "best"
                    },
                    "value": 3
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-discrete",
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
                            "input": "output_name"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "output_name"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "output_name"
                      },
                      "value": "capture.stdout"
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "output_name"
                      },
                      "value": "capture.stderr"
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "eq",
                          "ref": {
                            "input": "discrete"
                          },
                          "value": true
                        },
                        {
                          "op": "gt",
                          "ref": {
                            "input": "ploidy"
                          },
                          "value": 0
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "variant_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "continuous",
            "label": "Report allele evidence across a pool",
            "doc": "Choose the continuous pooled model and read allele counts in the output.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "A BAM byte stream with a valid header. A manual wrapper invocation can receive a pipe; the CWL job redirects this file."
            },
            "inputs": [
              {
                "input": "reference"
              },
              {
                "input": "output_name"
              },
              {
                "input": "stream_source"
              },
              {
                "input": "continuous"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              },
              {
                "input": "samples"
              },
              {
                "input": "populations"
              },
              {
                "input": "copy_map"
              },
              {
                "input": "sites"
              },
              {
                "input": "basis"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              },
              {
                "input": "gap"
              },
              {
                "input": "alt_total"
              },
              {
                "input": "coverage"
              },
              {
                "input": "map_quality"
              },
              {
                "input": "base_quality"
              },
              {
                "input": "chunk"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "discrete"
              },
              {
                "input": "only_sites"
              },
              {
                "input": "gq"
              },
              {
                "input": "strict"
              },
              {
                "input": "mono"
              },
              {
                "input": "per_base"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "output_name"
              },
              {
                "input": "stream_source"
              },
              {
                "input": "continuous"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose the continuous pooled model and read allele counts in the output.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "sampleA.bam"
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
                      "input": "output_name"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "sampleA.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "continuous"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "fraction"
                    },
                    "value": 0.1
                  },
                  {
                    "ref": {
                      "input": "alt_count"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-continuous",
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
                            "input": "output_name"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "output_name"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "output_name"
                      },
                      "value": "capture.stdout"
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "output_name"
                      },
                      "value": "capture.stderr"
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "continuous"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "variant_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "sample-set",
            "label": "Call a named sample subset",
            "doc": "Select sample names from input headers. Population and copy-number files can describe that sample set.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "A BAM byte stream with a valid header. A manual wrapper invocation can receive a pipe; the CWL job redirects this file."
            },
            "inputs": [
              {
                "input": "reference"
              },
              {
                "input": "output_name"
              },
              {
                "input": "stream_source"
              },
              {
                "input": "samples"
              },
              {
                "input": "populations"
              },
              {
                "input": "copy_map"
              },
              {
                "input": "sites"
              },
              {
                "input": "basis"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              },
              {
                "input": "gap"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              },
              {
                "input": "alt_total"
              },
              {
                "input": "coverage"
              },
              {
                "input": "map_quality"
              },
              {
                "input": "base_quality"
              },
              {
                "input": "chunk"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "discrete"
              },
              {
                "input": "continuous"
              },
              {
                "input": "only_sites"
              },
              {
                "input": "gq"
              },
              {
                "input": "strict"
              },
              {
                "input": "mono"
              },
              {
                "input": "per_base"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "output_name"
              },
              {
                "input": "stream_source"
              },
              {
                "input": "samples"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select sample names from input headers. Population and copy-number files can describe that sample set.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "sampleA.bam"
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
                      "input": "output_name"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "sampleA.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "samples"
                    },
                    "value": {
                      "class": "File",
                      "location": "samples.txt"
                    }
                  }
                ]
              },
              {
                "key": "mapped",
                "doc": "Read sample A from its population and copy-number maps and emit strict genotype qualities.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "sampleA.bam"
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
                      "input": "output_name"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "sampleA.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "samples"
                    },
                    "value": {
                      "class": "File",
                      "location": "samples.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "populations"
                    },
                    "value": {
                      "class": "File",
                      "location": "pop.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "copy_map"
                    },
                    "value": {
                      "class": "File",
                      "location": "copies.bed"
                    }
                  },
                  {
                    "ref": {
                      "input": "gq"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "strict"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-sample-set",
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
                            "input": "output_name"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "output_name"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "output_name"
                      },
                      "value": "capture.stdout"
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "output_name"
                      },
                      "value": "capture.stderr"
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "samples"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "variant_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The caller writes to the chosen VCF file. Standard output is normally empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr for reference, sample, decoding and index errors. A failed interval seek can still exit zero.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "variant_file",
            "label": "Named call set",
            "doc": "The VCF or gVCF written to the exact relative name supplied with --vcf.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ],
            "output": "variant_file"
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "Coverage applies to the listed tasks. File contents, shared paths and runtime availability need checks in the caller's environment."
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
      "id": "#parallel",
      "class": "CommandLineTool",
      "label": "Call variants over a region list",
      "doc": "Supply a readable line-by-line region list, a worker count, a reference and aligned files. Each worker runs this release of FreeBayes. The script merges, sorts and deduplicates the workers' VCF records. Keep paths free of whitespace for its internal GNU parallel command. Inspect the final VCF and stderr.",
      "baseCommand": [
        "taf-freebayes",
        "freebayes-parallel"
      ],
      "inputs": [
        {
          "id": "reference",
          "label": "Reference FASTA",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--fasta-reference",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the sequence used to align the reads.\nValue: One FASTA with contig names and lengths matching the alignments. The index sidecar appends .fai.\nIf omitted: The caller requires this option.\nConditions: Provide the matching .fai when staging a read-only FASTA. FreeBayes tries to create it beside an unindexed reference.\nExample: reference.fa with reference.fa.fai.",
          "taffish:cli": {
            "origin": "local",
            "long": "--fasta-reference",
            "short": "-f"
          },
          "secondaryFiles": [
            {
              "pattern": ".fai",
              "required": false
            }
          ]
        },
        {
          "id": "alignments",
          "label": "Alignment files",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 300,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Call jointly from one or more aligned samples.\nValue: An ordered list of coordinate-sorted BAM or CRAM files, each passed as a separate positional argument.\nIf omitted: Supply alignments by list or by --bam when omitting positional files.\nConditions: Use distinct files and consistent reference and read-group sample names. Region access needs a discoverable index. This release sets the CRAM reference for names ending in cram.\nExample: Use sampleA.bam and sampleB.bam for a joint call.",
          "secondaryFiles": [
            {
              "pattern": ".bai",
              "required": false
            },
            {
              "pattern": "^.bai",
              "required": false
            },
            {
              "pattern": ".csi",
              "required": false
            },
            {
              "pattern": ".crai",
              "required": false
            }
          ]
        },
        {
          "id": "bam",
          "label": "One added alignment",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 50,
            "prefix": "--bam",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Add one explicit alignment to the input set.\nValue: One coordinate-sorted BAM or CRAM file passed with -b or --bam.\nIf omitted: The caller uses the positional files and any BAM list.\nConditions: The same path must not be repeated. For several files use positional alignments or a list.\nExample: sampleA.bam.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bam",
            "short": "-b"
          },
          "secondaryFiles": [
            {
              "pattern": ".bai",
              "required": false
            },
            {
              "pattern": "^.bai",
              "required": false
            },
            {
              "pattern": ".csi",
              "required": false
            },
            {
              "pattern": ".crai",
              "required": false
            }
          ]
        },
        {
          "id": "bam_list",
          "label": "List of alignment paths",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 51,
            "prefix": "--bam-list",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read alignment paths from a text file for joint calling.\nValue: One accessible BAM or CRAM path per line. The list itself is a File.\nIf omitted: The caller uses any positional files or --bam input.\nConditions: List members and their indexes must be visible inside the tool. Relative entries resolve from its working directory. Staging the list alone does not stage its members.\nExample: alignments.txt lists accessible paths to sampleA.bam and sampleB.bam.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bam-list",
            "short": "-L"
          }
        },
        {
          "id": "regions",
          "label": "Worker intervals",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Dispatch one call for each region in the list.\nValue: A text file with one contig:start-end interval on each line.\nIf omitted: Parallel calling requires this file.\nConditions: Each alignment needs a usable index. Prepare sorted nonempty intervals in reference order.\nExample: regions.txt."
        },
        {
          "id": "workers",
          "label": "Concurrent workers",
          "type": "int",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2
          },
          "doc": "Purpose: Limit concurrently dispatched FreeBayes processes.\nValue: A positive integer count for this fixed-worker task.\nIf omitted: This script requires its second positional argument.\nConditions: Give a count the job can allocate. The helper handles the per-worker region.\nExample: 2 workers."
        },
        {
          "id": "samples",
          "label": "Sample-name subset",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 76,
            "prefix": "--samples",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Select the read-group samples to include.\nValue: One sample name per line from the alignment headers.\nIf omitted: All samples in the input are analyzed.\nConditions: The names must match SM fields.\nExample: samples.txt containing A.",
          "taffish:cli": {
            "origin": "local",
            "long": "--samples",
            "short": "-s"
          }
        },
        {
          "id": "populations",
          "label": "Sample populations",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 77,
            "prefix": "--populations",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Partition population-based inference by the supplied groups.\nValue: One sample and its population per line.\nIf omitted: The caller uses its usual population model without a supplied grouping.\nConditions: Use sample labels present in the input headers.\nExample: pop.tsv maps sample A to group1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--populations"
          }
        },
        {
          "id": "copy_map",
          "label": "Copy-number map",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 78,
            "prefix": "--cnv-map",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Set ploidy for selected samples or reference intervals.\nValue: Use sample and copy number, or contig, start, end, sample and copy number.\nIf omitted: The global ploidy applies.\nConditions: Identifiers must agree with the reference and sample headers.\nExample: copies.bed contains A and 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cnv-map",
            "short": "-A"
          }
        },
        {
          "id": "sites",
          "label": "Candidate alleles",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 79,
            "prefix": "--variant-input",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Include alleles from a supplied VCF in the candidate set.\nValue: A coordinate-sorted BGZF VCF and its matching tabix index for these forms.\nIf omitted: Candidates are discovered from alignments.\nConditions: Contigs and reference alleles must agree. Keep the .tbi beside the VCF.\nExample: sites.vcf.gz with sites.vcf.gz.tbi.",
          "taffish:cli": {
            "origin": "local",
            "long": "--variant-input",
            "short": "-@"
          },
          "secondaryFiles": [
            {
              "pattern": ".tbi",
              "required": true
            }
          ]
        },
        {
          "id": "basis",
          "label": "Haplotype basis VCF",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 80,
            "prefix": "--haplotype-basis-alleles",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use known alleles when constructing haplotype alleles.\nValue: A coordinate-sorted BGZF VCF with its tabix index.\nIf omitted: The caller builds haplotypes from the observed alleles.\nConditions: Supply the matching reference and .tbi.\nExample: sites.vcf.gz with sites.vcf.gz.tbi.",
          "taffish:cli": {
            "origin": "local",
            "long": "--haplotype-basis-alleles"
          },
          "secondaryFiles": [
            {
              "pattern": ".tbi",
              "required": true
            }
          ]
        },
        {
          "id": "ploidy",
          "label": "Default ploidy",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 100,
            "prefix": "--ploidy"
          },
          "doc": "Purpose: Set the number of chromosome copies used in the genotype model.\nValue: A positive integer copy count. The caller rejects zero and negative values.\nIf omitted: The native default is 2.\nConditions: For a discrete pool give the number of genome copies in the pool. A CNV map can override it by sample or interval.\nExample: 4 for the four-copy example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ploidy",
            "short": "-p"
          }
        },
        {
          "id": "best",
          "label": "SNP alleles retained",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 101,
            "prefix": "--use-best-n-alleles"
          },
          "doc": "Purpose: Restrict the number of SNP alleles evaluated at a site.\nValue: An integer count. Zero uses all candidate SNP alleles.\nIf omitted: All are considered.\nConditions: Alleles are ranked by summed supporting quality.\nExample: 3 counts the three best-supported SNP alleles.",
          "taffish:cli": {
            "origin": "local",
            "long": "--use-best-n-alleles",
            "short": "-n"
          }
        },
        {
          "id": "gap",
          "label": "Maximum complex gap",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 102,
            "prefix": "--haplotype-length"
          },
          "doc": "Purpose: Control the contiguous embedded match allowed within a haplotype call.\nValue: An integer number of bases. The parser also accepts --max-complex-gap and -E.\nIf omitted: The native default is 3 bases.\nConditions: Use -1 to disable clumping.\nExample: 3 allows an embedded match up to three bases.",
          "taffish:cli": {
            "origin": "local",
            "long": "--haplotype-length",
            "short": "-E"
          }
        },
        {
          "id": "fraction",
          "label": "Minimum alternate fraction",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 103,
            "prefix": "--min-alternate-fraction"
          },
          "doc": "Purpose: Set the minimum fraction of observations supporting an alternate allele in a sample.\nValue: A fraction from 0 to 1.\nIf omitted: The implementation initializes this to 0.05.\nConditions: Count and quality thresholds still apply.\nExample: 0.1 means ten percent.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-alternate-fraction",
            "short": "-F"
          }
        },
        {
          "id": "alt_count",
          "label": "Minimum alternate count",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 104,
            "prefix": "--min-alternate-count"
          },
          "doc": "Purpose: Set the minimum alternate observations in one sample.\nValue: An integer read count.\nIf omitted: The native default is 2.\nConditions: The fraction threshold is independent.\nExample: 1 for the documented small fixture.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-alternate-count",
            "short": "-C"
          }
        },
        {
          "id": "alt_total",
          "label": "Minimum total alternate count",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 105,
            "prefix": "--min-alternate-total"
          },
          "doc": "Purpose: Require a total number of alternate observations across samples.\nValue: An integer read count.\nIf omitted: The native default is 1.\nConditions: This threshold is across the population; the per-sample count is separate.\nExample: 1 supporting observation across all samples.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-alternate-total",
            "short": "-G"
          }
        },
        {
          "id": "coverage",
          "label": "Minimum site depth",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 106,
            "prefix": "--min-coverage"
          },
          "doc": "Purpose: Skip sites with less coverage than this threshold.\nValue: An integer count of observations at a site.\nIf omitted: The native default is 0.\nConditions: A high value can produce a VCF containing only a header.\nExample: 2 observations.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-coverage"
          }
        },
        {
          "id": "map_quality",
          "label": "Minimum mapping quality",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 107,
            "prefix": "--min-mapping-quality"
          },
          "doc": "Purpose: Exclude reads below this mapping quality.\nValue: An integer Phred-scaled mapping quality.\nIf omitted: The implementation initializes it to 1.\nConditions: This filters alignments before variant calling.\nExample: 20.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-mapping-quality",
            "short": "-m"
          }
        },
        {
          "id": "base_quality",
          "label": "Minimum base quality",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 108,
            "prefix": "--min-base-quality"
          },
          "doc": "Purpose: Exclude base observations below this score.\nValue: An integer Phred-scaled base quality.\nIf omitted: The implementation initializes it to 0.\nConditions: This filters observations before variant calling.\nExample: 15.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-base-quality",
            "short": "-q"
          }
        },
        {
          "id": "chunk",
          "label": "Reference-block length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 109,
            "prefix": "--gvcf-chunk"
          },
          "doc": "Purpose: Control the length used to emit reference coverage records in gVCF mode.\nValue: An integer number of bases.\nIf omitted: The native chunk setting is 0 and no fixed positive chunk size is requested.\nConditions: Select --gvcf to obtain gVCF blocks.\nExample: 8 bases in the fixture.",
          "taffish:cli": {
            "origin": "local",
            "long": "--gvcf-chunk"
          }
        },
        {
          "id": "gvcf",
          "label": "Emit gVCF reference coverage",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 120,
            "prefix": "--gvcf"
          },
          "doc": "Purpose: Add reference coverage records for uncalled regions.\nValue: A switch taking no value.\nIf omitted: The caller writes ordinary variant records.\nConditions: A reference block is distinct from a variant row.\nExample: Enable --gvcf for this behavior.",
          "taffish:cli": {
            "origin": "local",
            "long": "--gvcf"
          }
        },
        {
          "id": "discrete",
          "label": "Discrete pooled calling",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 121,
            "prefix": "--pooled-discrete"
          },
          "doc": "Purpose: Model a pool using a specified number of copies.\nValue: A switch taking no value.\nIf omitted: Standard sample-based genotypes are used unless another model is requested.\nConditions: For this form specify the pool ploidy.\nExample: Enable --pooled-discrete for this behavior.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pooled-discrete",
            "short": "-J"
          }
        },
        {
          "id": "continuous",
          "label": "Continuous pooled calling",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 122,
            "prefix": "--pooled-continuous"
          },
          "doc": "Purpose: Report alleles observed in a pool using the continuous pooled mode.\nValue: A switch taking no value.\nIf omitted: Standard sample-based calling applies unless another model is requested.\nConditions: Use a fraction and count suited to the data. The examples check the option path only.\nExample: Enable --pooled-continuous for this behavior.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pooled-continuous",
            "short": "-K"
          }
        },
        {
          "id": "only_sites",
          "label": "Genotype supplied alleles",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 123,
            "prefix": "--only-use-input-alleles"
          },
          "doc": "Purpose: Restrict evaluated alleles to the candidate VCF.\nValue: A switch taking no value.\nIf omitted: Observed alleles may also be considered.\nConditions: Supply a matched indexed VCF with --variant-input for this task.\nExample: Enable --only-use-input-alleles for this behavior.",
          "taffish:cli": {
            "origin": "local",
            "long": "--only-use-input-alleles",
            "short": "-l"
          }
        },
        {
          "id": "gq",
          "label": "Sample genotype qualities",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 124,
            "prefix": "--genotype-qualities"
          },
          "doc": "Purpose: Include per-sample genotype quality values.\nValue: A switch taking no value.\nIf omitted: The GQ calculation is disabled.\nConditions: Read the FORMAT/GQ column for each sample.\nExample: Enable --genotype-qualities for this behavior.",
          "taffish:cli": {
            "origin": "local",
            "long": "--genotype-qualities",
            "short": "-="
          }
        },
        {
          "id": "strict",
          "label": "Integer genotype quality",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 125,
            "prefix": "--strict-vcf"
          },
          "doc": "Purpose: Use the strict VCF representation of GQ.\nValue: A switch taking no value.\nIf omitted: The caller uses its usual VCF representation.\nConditions: Select genotype qualities if you need to inspect GQ.\nExample: Enable --strict-vcf for this behavior.",
          "taffish:cli": {
            "origin": "local",
            "long": "--strict-vcf"
          }
        },
        {
          "id": "mono",
          "label": "Include monomorphic sites",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 126,
            "prefix": "--report-monomorphic"
          },
          "doc": "Purpose: Also emit loci with no called alternate allele.\nValue: A switch taking no value.\nIf omitted: Only qualifying variant sites are reported in ordinary VCF mode.\nConditions: ALT can be a dot for a site without an alternate allele.\nExample: Enable --report-monomorphic for this behavior.",
          "taffish:cli": {
            "origin": "local",
            "long": "--report-monomorphic"
          }
        },
        {
          "id": "per_base",
          "label": "Per-base gVCF setting",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "true",
                "false"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 133,
            "prefix": "--gvcf-dont-use-chunk"
          },
          "doc": "Purpose: Select emission of individual reference positions in gVCF output.\nValue: Pass the literal word true for individual sites or false for native chunk handling.\nIf omitted: The native per-base setting is false.\nConditions: Enable gVCF. This option takes a value, including when the value is false.\nExample: true emits the fixture's reference records individually.",
          "taffish:cli": {
            "origin": "local",
            "long": "--gvcf-dont-use-chunk"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "VCF text with a #CHROM header and zero or more records. In gVCF mode expect additional reference coverage records.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Inspect stderr for reference, sample, decoding and index errors. A failed interval seek can still exit zero.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "This task reads named resources or takes no data. Leave stdin unused."
        },
        "stdout": {
          "role": "data",
          "doc": "VCF text with a #CHROM header and zero or more records. In gVCF mode expect additional reference coverage records."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr for reference, sample, decoding and index errors. A failed interval seek can still exit zero."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The forms cover common calling inputs, models and output controls. Additional observation filters, priors, quality calibration, iterative search and debug controls are listed by the native help.",
          "Regional access from stdin is unreliable in this build and is documented separately. Filesystem paths and index contents are caller prerequisites.",
          "Worker output is merged on stdout. Per-worker output paths, arbitrary extra flags, stdin calling and filename quoting within GNU parallel are outside this form.",
          "Use the native help for these additional parser options, which have no individual control here: --allele-balance-priors-off, --base-quality-cap, --binomial-obs-priors-off, --contamination-estimates, --debug, --dont-left-align-indels, --exclude-unobserved-genotypes, --genotype-variant-threshold, --genotyping-max-banddepth, --genotyping-max-iterations, --harmonic-indel-quality, --hwe-priors-off, --indel-exclusion-window, --legacy-gls, --limit-coverage, --min-alternate-qsum, --min-repeat-entropy, --min-repeat-size, --min-supporting-allele-qsum, --min-supporting-mapping-qsum, --mismatch-base-quality-threshold, --no-partial-observations, --no-population-priors, --observation-bias, --posterior-integration-limits, --prob-contamination, --pvar, --read-dependence-factor, --read-indel-limit, --read-max-mismatch-fraction, --read-mismatch-limit, --read-snp-limit, --reference-quality, --report-all-haplotype-alleles, --report-genotype-likelihood-max, --site-selection-max-iterations, --skip-coverage, --standard-filters, --theta, --throw-away-complex-obs, --throw-away-indel-obs, --throw-away-mnps-obs, --throw-away-snp-obs, --trim-complex-tail, --use-duplicate-reads, --use-mapping-quality, --use-reference-allele."
        ],
        "missingOutputs": [
          "When a FASTA index is absent, FreeBayes can write a .fai next to the input. A staged input directory may be temporary."
        ],
        "basis": "Tagged launcher, fixed upstream implementation and native products on both indexed platforms."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-03",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf"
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
                "input": "alignments"
              },
              {
                "input": "bam"
              },
              {
                "input": "bam_list"
              },
              {
                "input": "regions"
              },
              {
                "input": "workers"
              },
              {
                "input": "samples"
              },
              {
                "input": "populations"
              },
              {
                "input": "copy_map"
              },
              {
                "input": "sites"
              },
              {
                "input": "basis"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              },
              {
                "input": "gap"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              },
              {
                "input": "alt_total"
              },
              {
                "input": "coverage"
              },
              {
                "input": "map_quality"
              },
              {
                "input": "base_quality"
              },
              {
                "input": "chunk"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "discrete"
              },
              {
                "input": "continuous"
              },
              {
                "input": "only_sites"
              },
              {
                "input": "gq"
              },
              {
                "input": "strict"
              },
              {
                "input": "mono"
              },
              {
                "input": "per_base"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "alignment-source",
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
                        "input": "alignments"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "alignments"
                      },
                      "min": 1
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "bam"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "bam_list"
                  }
                }
              ]
            },
            "doc": "Supply at least one positional alignment, one --bam input or a readable list of alignments.",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/freebayes-parallel"
            ]
          },
          {
            "key": "positive-ploidy",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "ploidy"
              },
              "value": 0
            },
            "doc": "FreeBayes rejects a supplied ploidy below one.",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/freebayes-parallel"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "ploidy"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "variants",
            "label": "Call variants over a region list",
            "doc": "Supply a readable line-by-line region list, a worker count, a reference and aligned files. Each worker runs this release of FreeBayes. The script merges, sorts and deduplicates the workers' VCF records. Keep paths free of whitespace for its internal GNU parallel command. Inspect the final VCF and stderr.",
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
                "input": "regions"
              },
              {
                "input": "workers"
              },
              {
                "input": "alignments"
              },
              {
                "input": "bam"
              },
              {
                "input": "bam_list"
              },
              {
                "input": "samples"
              },
              {
                "input": "populations"
              },
              {
                "input": "copy_map"
              },
              {
                "input": "sites"
              },
              {
                "input": "basis"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              },
              {
                "input": "gap"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              },
              {
                "input": "alt_total"
              },
              {
                "input": "coverage"
              },
              {
                "input": "map_quality"
              },
              {
                "input": "base_quality"
              },
              {
                "input": "chunk"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "discrete"
              },
              {
                "input": "continuous"
              },
              {
                "input": "only_sites"
              },
              {
                "input": "gq"
              },
              {
                "input": "strict"
              },
              {
                "input": "mono"
              },
              {
                "input": "per_base"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "regions"
              },
              {
                "input": "workers"
              },
              {
                "input": "alignments"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a readable line-by-line region list, a worker count, a reference and aligned files. Each worker runs this release of FreeBayes. The script merges, sorts and deduplicates the workers' VCF records. Keep paths free of whitespace for its internal GNU parallel command. Inspect the final VCF and stderr.",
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
                      "input": "regions"
                    },
                    "value": {
                      "class": "File",
                      "location": "regions.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "workers"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleA.bam"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "joint",
                "doc": "Call both sample alignments.",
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
                      "input": "regions"
                    },
                    "value": {
                      "class": "File",
                      "location": "regions.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "workers"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleA.bam"
                      },
                      {
                        "class": "File",
                        "location": "sampleB.bam"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "quality",
                "doc": "Filter mapped observations by quality and depth.",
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
                      "input": "regions"
                    },
                    "value": {
                      "class": "File",
                      "location": "regions.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "workers"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleA.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "coverage"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "map_quality"
                    },
                    "value": 20
                  },
                  {
                    "ref": {
                      "input": "base_quality"
                    },
                    "value": 15
                  },
                  {
                    "ref": {
                      "input": "alt_total"
                    },
                    "value": 1
                  }
                ]
              },
              {
                "key": "monomorphic",
                "doc": "Also report observed reference-only loci.",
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
                      "input": "regions"
                    },
                    "value": {
                      "class": "File",
                      "location": "regions.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "workers"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleA.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "mono"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-variants",
                "severity": "error",
                "assert": {
                  "op": "gt",
                  "ref": {
                    "input": "workers"
                  },
                  "value": 0
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/freebayes-parallel"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/freebayes-parallel"
            ]
          },
          {
            "key": "listed",
            "label": "Read a text list of alignments",
            "doc": "Supply the FASTA and a list of mounted alignment paths; each member is resolved from the tool's working directory.",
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
                "input": "regions"
              },
              {
                "input": "workers"
              },
              {
                "input": "bam_list"
              },
              {
                "input": "alignments"
              },
              {
                "input": "bam"
              },
              {
                "input": "samples"
              },
              {
                "input": "populations"
              },
              {
                "input": "copy_map"
              },
              {
                "input": "sites"
              },
              {
                "input": "basis"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              },
              {
                "input": "gap"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              },
              {
                "input": "alt_total"
              },
              {
                "input": "coverage"
              },
              {
                "input": "map_quality"
              },
              {
                "input": "base_quality"
              },
              {
                "input": "chunk"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "discrete"
              },
              {
                "input": "continuous"
              },
              {
                "input": "only_sites"
              },
              {
                "input": "gq"
              },
              {
                "input": "strict"
              },
              {
                "input": "mono"
              },
              {
                "input": "per_base"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "regions"
              },
              {
                "input": "workers"
              },
              {
                "input": "bam_list"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the FASTA and a list of mounted alignment paths; each member is resolved from the tool's working directory.",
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
                      "input": "regions"
                    },
                    "value": {
                      "class": "File",
                      "location": "regions.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "workers"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "bam_list"
                    },
                    "value": {
                      "class": "File",
                      "location": "alignments.txt"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-listed",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "gt",
                      "ref": {
                        "input": "workers"
                      },
                      "value": 0
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "bam_list"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/freebayes-parallel"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/freebayes-parallel"
            ]
          },
          {
            "key": "flagged",
            "label": "Add an alignment by name",
            "doc": "Pass one file with --bam. Additional distinct files may be positional.",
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
                "input": "regions"
              },
              {
                "input": "workers"
              },
              {
                "input": "bam"
              },
              {
                "input": "alignments"
              },
              {
                "input": "bam_list"
              },
              {
                "input": "samples"
              },
              {
                "input": "populations"
              },
              {
                "input": "copy_map"
              },
              {
                "input": "sites"
              },
              {
                "input": "basis"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              },
              {
                "input": "gap"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              },
              {
                "input": "alt_total"
              },
              {
                "input": "coverage"
              },
              {
                "input": "map_quality"
              },
              {
                "input": "base_quality"
              },
              {
                "input": "chunk"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "discrete"
              },
              {
                "input": "continuous"
              },
              {
                "input": "only_sites"
              },
              {
                "input": "gq"
              },
              {
                "input": "strict"
              },
              {
                "input": "mono"
              },
              {
                "input": "per_base"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "regions"
              },
              {
                "input": "workers"
              },
              {
                "input": "bam"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Pass one file with --bam. Additional distinct files may be positional.",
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
                      "input": "regions"
                    },
                    "value": {
                      "class": "File",
                      "location": "regions.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "workers"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": {
                      "class": "File",
                      "location": "sampleA.bam"
                    }
                  }
                ]
              },
              {
                "key": "combine",
                "doc": "Call two samples supplied by flag and position.",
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
                      "input": "regions"
                    },
                    "value": {
                      "class": "File",
                      "location": "regions.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "workers"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": {
                      "class": "File",
                      "location": "sampleA.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleB.bam"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-flagged",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "gt",
                      "ref": {
                        "input": "workers"
                      },
                      "value": 0
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "bam"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/freebayes-parallel"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/freebayes-parallel"
            ]
          },
          {
            "key": "known",
            "label": "Genotype candidate alleles",
            "doc": "Supply a tabix-indexed VCF and request evaluation of just its alleles. Supply worker intervals containing records in that VCF. An empty worker interval can print a VCF seek warning while the overall command exits zero.",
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
                "input": "regions"
              },
              {
                "input": "workers"
              },
              {
                "input": "alignments"
              },
              {
                "input": "sites"
              },
              {
                "input": "only_sites"
              },
              {
                "input": "bam"
              },
              {
                "input": "bam_list"
              },
              {
                "input": "samples"
              },
              {
                "input": "populations"
              },
              {
                "input": "copy_map"
              },
              {
                "input": "basis"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              },
              {
                "input": "gap"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              },
              {
                "input": "alt_total"
              },
              {
                "input": "coverage"
              },
              {
                "input": "map_quality"
              },
              {
                "input": "base_quality"
              },
              {
                "input": "chunk"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "discrete"
              },
              {
                "input": "continuous"
              },
              {
                "input": "gq"
              },
              {
                "input": "strict"
              },
              {
                "input": "mono"
              },
              {
                "input": "per_base"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "regions"
              },
              {
                "input": "workers"
              },
              {
                "input": "alignments"
              },
              {
                "input": "sites"
              },
              {
                "input": "only_sites"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a tabix-indexed VCF and request evaluation of just its alleles. Supply worker intervals containing records in that VCF. An empty worker interval can print a VCF seek warning while the overall command exits zero.",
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
                      "input": "regions"
                    },
                    "value": {
                      "class": "File",
                      "location": "candidate-regions.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "workers"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleA.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "sites"
                    },
                    "value": {
                      "class": "File",
                      "location": "sites.vcf.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "only_sites"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-known",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "gt",
                      "ref": {
                        "input": "workers"
                      },
                      "value": 0
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "sites"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "only_sites"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/freebayes-parallel"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/freebayes-parallel"
            ]
          },
          {
            "key": "basis",
            "label": "Construct haplotypes from known alleles",
            "doc": "Supply indexed basis alleles to guide construction of haplotype candidates.",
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
                "input": "regions"
              },
              {
                "input": "workers"
              },
              {
                "input": "alignments"
              },
              {
                "input": "basis"
              },
              {
                "input": "gap"
              },
              {
                "input": "bam"
              },
              {
                "input": "bam_list"
              },
              {
                "input": "samples"
              },
              {
                "input": "populations"
              },
              {
                "input": "copy_map"
              },
              {
                "input": "sites"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              },
              {
                "input": "alt_total"
              },
              {
                "input": "coverage"
              },
              {
                "input": "map_quality"
              },
              {
                "input": "base_quality"
              },
              {
                "input": "chunk"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "discrete"
              },
              {
                "input": "continuous"
              },
              {
                "input": "only_sites"
              },
              {
                "input": "gq"
              },
              {
                "input": "strict"
              },
              {
                "input": "mono"
              },
              {
                "input": "per_base"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "regions"
              },
              {
                "input": "workers"
              },
              {
                "input": "alignments"
              },
              {
                "input": "basis"
              },
              {
                "input": "gap"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply indexed basis alleles to guide construction of haplotype candidates.",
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
                      "input": "regions"
                    },
                    "value": {
                      "class": "File",
                      "location": "regions.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "workers"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleA.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "basis"
                    },
                    "value": {
                      "class": "File",
                      "location": "sites.vcf.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "gap"
                    },
                    "value": 3
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-basis",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "gt",
                      "ref": {
                        "input": "workers"
                      },
                      "value": 0
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "basis"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/freebayes-parallel"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/freebayes-parallel"
            ]
          },
          {
            "key": "gvcf",
            "label": "Report reference coverage",
            "doc": "Enable gVCF to include coverage at uncalled regions in the VCF destination.",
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
                "input": "regions"
              },
              {
                "input": "workers"
              },
              {
                "input": "alignments"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "bam"
              },
              {
                "input": "bam_list"
              },
              {
                "input": "samples"
              },
              {
                "input": "populations"
              },
              {
                "input": "copy_map"
              },
              {
                "input": "sites"
              },
              {
                "input": "basis"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              },
              {
                "input": "gap"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              },
              {
                "input": "alt_total"
              },
              {
                "input": "coverage"
              },
              {
                "input": "map_quality"
              },
              {
                "input": "base_quality"
              },
              {
                "input": "chunk"
              },
              {
                "input": "discrete"
              },
              {
                "input": "continuous"
              },
              {
                "input": "only_sites"
              },
              {
                "input": "gq"
              },
              {
                "input": "strict"
              },
              {
                "input": "mono"
              },
              {
                "input": "per_base"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "regions"
              },
              {
                "input": "workers"
              },
              {
                "input": "alignments"
              },
              {
                "input": "gvcf"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Enable gVCF to include coverage at uncalled regions in the VCF destination.",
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
                      "input": "regions"
                    },
                    "value": {
                      "class": "File",
                      "location": "regions.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "workers"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleA.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "gvcf"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "blocks",
                "doc": "Write reference blocks with a specified chunk setting.",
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
                      "input": "regions"
                    },
                    "value": {
                      "class": "File",
                      "location": "regions.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "workers"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleA.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "gvcf"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "chunk"
                    },
                    "value": 8
                  }
                ]
              },
              {
                "key": "per-base",
                "doc": "Emit separate reference records.",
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
                      "input": "regions"
                    },
                    "value": {
                      "class": "File",
                      "location": "regions.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "workers"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleA.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "gvcf"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "per_base"
                    },
                    "value": "true"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-gvcf",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "gt",
                      "ref": {
                        "input": "workers"
                      },
                      "value": 0
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "gvcf"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/freebayes-parallel"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/freebayes-parallel"
            ]
          },
          {
            "key": "discrete",
            "label": "Call genotypes in a pool of known ploidy",
            "doc": "Specify pooled discrete mode and the number of genome copies.",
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
                "input": "regions"
              },
              {
                "input": "workers"
              },
              {
                "input": "alignments"
              },
              {
                "input": "discrete"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              },
              {
                "input": "bam"
              },
              {
                "input": "bam_list"
              },
              {
                "input": "samples"
              },
              {
                "input": "populations"
              },
              {
                "input": "copy_map"
              },
              {
                "input": "sites"
              },
              {
                "input": "basis"
              },
              {
                "input": "gap"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              },
              {
                "input": "alt_total"
              },
              {
                "input": "coverage"
              },
              {
                "input": "map_quality"
              },
              {
                "input": "base_quality"
              },
              {
                "input": "chunk"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "continuous"
              },
              {
                "input": "only_sites"
              },
              {
                "input": "gq"
              },
              {
                "input": "strict"
              },
              {
                "input": "mono"
              },
              {
                "input": "per_base"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "regions"
              },
              {
                "input": "workers"
              },
              {
                "input": "alignments"
              },
              {
                "input": "discrete"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Specify pooled discrete mode and the number of genome copies.",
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
                      "input": "regions"
                    },
                    "value": {
                      "class": "File",
                      "location": "regions.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "workers"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleA.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "discrete"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "ploidy"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "best"
                    },
                    "value": 3
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-discrete",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "gt",
                      "ref": {
                        "input": "workers"
                      },
                      "value": 0
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "eq",
                          "ref": {
                            "input": "discrete"
                          },
                          "value": true
                        },
                        {
                          "op": "gt",
                          "ref": {
                            "input": "ploidy"
                          },
                          "value": 0
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/freebayes-parallel"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/freebayes-parallel"
            ]
          },
          {
            "key": "continuous",
            "label": "Report allele evidence across a pool",
            "doc": "Choose the continuous pooled model and read allele counts in the output.",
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
                "input": "regions"
              },
              {
                "input": "workers"
              },
              {
                "input": "alignments"
              },
              {
                "input": "continuous"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              },
              {
                "input": "bam"
              },
              {
                "input": "bam_list"
              },
              {
                "input": "samples"
              },
              {
                "input": "populations"
              },
              {
                "input": "copy_map"
              },
              {
                "input": "sites"
              },
              {
                "input": "basis"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              },
              {
                "input": "gap"
              },
              {
                "input": "alt_total"
              },
              {
                "input": "coverage"
              },
              {
                "input": "map_quality"
              },
              {
                "input": "base_quality"
              },
              {
                "input": "chunk"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "discrete"
              },
              {
                "input": "only_sites"
              },
              {
                "input": "gq"
              },
              {
                "input": "strict"
              },
              {
                "input": "mono"
              },
              {
                "input": "per_base"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "regions"
              },
              {
                "input": "workers"
              },
              {
                "input": "alignments"
              },
              {
                "input": "continuous"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose the continuous pooled model and read allele counts in the output.",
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
                      "input": "regions"
                    },
                    "value": {
                      "class": "File",
                      "location": "regions.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "workers"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleA.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "continuous"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "fraction"
                    },
                    "value": 0.1
                  },
                  {
                    "ref": {
                      "input": "alt_count"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-continuous",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "gt",
                      "ref": {
                        "input": "workers"
                      },
                      "value": 0
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "continuous"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/freebayes-parallel"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/freebayes-parallel"
            ]
          },
          {
            "key": "sample-set",
            "label": "Call a named sample subset",
            "doc": "Select sample names from input headers. Population and copy-number files can describe that sample set.",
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
                "input": "regions"
              },
              {
                "input": "workers"
              },
              {
                "input": "alignments"
              },
              {
                "input": "samples"
              },
              {
                "input": "bam"
              },
              {
                "input": "bam_list"
              },
              {
                "input": "populations"
              },
              {
                "input": "copy_map"
              },
              {
                "input": "sites"
              },
              {
                "input": "basis"
              },
              {
                "input": "ploidy"
              },
              {
                "input": "best"
              },
              {
                "input": "gap"
              },
              {
                "input": "fraction"
              },
              {
                "input": "alt_count"
              },
              {
                "input": "alt_total"
              },
              {
                "input": "coverage"
              },
              {
                "input": "map_quality"
              },
              {
                "input": "base_quality"
              },
              {
                "input": "chunk"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "discrete"
              },
              {
                "input": "continuous"
              },
              {
                "input": "only_sites"
              },
              {
                "input": "gq"
              },
              {
                "input": "strict"
              },
              {
                "input": "mono"
              },
              {
                "input": "per_base"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "regions"
              },
              {
                "input": "workers"
              },
              {
                "input": "alignments"
              },
              {
                "input": "samples"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select sample names from input headers. Population and copy-number files can describe that sample set.",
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
                      "input": "regions"
                    },
                    "value": {
                      "class": "File",
                      "location": "regions.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "workers"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleA.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "samples"
                    },
                    "value": {
                      "class": "File",
                      "location": "samples.txt"
                    }
                  }
                ]
              },
              {
                "key": "mapped",
                "doc": "Read sample A from its population and copy-number maps and emit strict genotype qualities.",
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
                      "input": "regions"
                    },
                    "value": {
                      "class": "File",
                      "location": "regions.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "workers"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sampleA.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "samples"
                    },
                    "value": {
                      "class": "File",
                      "location": "samples.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "populations"
                    },
                    "value": {
                      "class": "File",
                      "location": "pop.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "copy_map"
                    },
                    "value": {
                      "class": "File",
                      "location": "copies.bed"
                    }
                  },
                  {
                    "ref": {
                      "input": "gq"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "strict"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-sample-set",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "gt",
                      "ref": {
                        "input": "workers"
                      },
                      "value": 0
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "samples"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/freebayes-parallel"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/freebayes-parallel"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "VCF text with a #CHROM header and zero or more records. In gVCF mode expect additional reference coverage records.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/freebayes-parallel"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr for reference, sample, decoding and index errors. A failed interval seek can still exit zero.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/Parameters.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/AlleleParser.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/freebayes-help/stdout",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/freebayes-parallel"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "Coverage applies to the listed tasks. File contents, shared paths and runtime availability need checks in the caller's environment."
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
      "id": "#left-align",
      "class": "CommandLineTool",
      "label": "Left-align BAM indels",
      "doc": "Supply the reference FASTA and stream a finite BAM. This tool left-aligns and merges indels in the alignments. Capture stdout as binary BAM.",
      "baseCommand": [
        "taf-freebayes",
        "bamleftalign"
      ],
      "inputs": [
        {
          "id": "reference",
          "label": "Reference FASTA",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--fasta-reference",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the sequence used to align the reads.\nValue: One FASTA with contig names and lengths matching the alignments. The index sidecar appends .fai.\nIf omitted: The caller requires this option.\nConditions: Provide the matching .fai when staging a read-only FASTA. FreeBayes tries to create it beside an unindexed reference.\nExample: reference.fa with reference.fa.fai.",
          "taffish:cli": {
            "origin": "local",
            "long": "--fasta-reference",
            "short": "-f"
          },
          "secondaryFiles": [
            {
              "pattern": ".fai",
              "required": false
            }
          ]
        },
        {
          "id": "stream_source",
          "label": "BAM input",
          "type": "File",
          "taffish:inputRole": "input-path-or-stdin",
          "doc": "Purpose: Supply the bytes the native command reads on standard input.\nValue: A finite BAM byte stream. A file supplies the finite stream in a CWL job.\nIf omitted: This task requires a finite source on stdin.\nConditions: The FASTA must match the read coordinates.\nExample: sampleA.bam supplies the input bytes."
        },
        {
          "id": "compressed",
          "label": "Request compressed BAM",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 31,
            "prefix": "--compressed"
          },
          "doc": "Purpose: Pass the native compression flag to the alignment writer.\nValue: A switch taking no value.\nIf omitted: The upstream usage calls the default uncompressed. Both settings in these packaged builds emitted identical BGZF/BAM for the verified fixture.\nConditions: Do not infer a compression difference from this switch alone.\nExample: Enable --compressed for this behavior.",
          "taffish:cli": {
            "origin": "local",
            "long": "--compressed",
            "short": "-c"
          }
        },
        {
          "id": "iterations",
          "label": "Realignment iteration cap",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--max-iterations"
          },
          "doc": "Purpose: Bound repeated left-realignment of each alignment.\nValue: An integer number of iterations.\nIf omitted: The implementation starts at 50.\nConditions: Use a positive count for this task. Actual iteration count depends on the input.\nExample: 12 iterations.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max-iterations",
            "short": "-m"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Binary BAM containing the alignments and their header. Both tested settings produced readable BGZF/BAM.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read standard error for input, index and filesystem diagnostics.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "A finite BAM byte stream. A manual wrapper invocation can receive a pipe; the CWL job redirects this file."
        },
        "stdout": {
          "role": "data",
          "doc": "Binary BAM containing the alignments and their header. Both tested settings produced readable BGZF/BAM."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read standard error for input, index and filesystem diagnostics."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The debug and suppress-output switches are developer controls. Their diagnostic behavior is outside this data-producing form."
        ],
        "missingOutputs": [
          "The native reference reader may create the FASTA index beside the input if it is missing."
        ],
        "basis": "Tagged launcher, fixed upstream implementation and native products on both indexed platforms."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-03",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf"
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
                "input": "stream_source"
              },
              {
                "input": "compressed"
              },
              {
                "input": "iterations"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "bam",
            "label": "Left-align a BAM stream",
            "doc": "Redirect the BAM stream and provide its matching FASTA. Read the returned BAM as binary.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "A finite BAM byte stream. A manual wrapper invocation can receive a pipe; the CWL job redirects this file."
            },
            "inputs": [
              {
                "input": "reference"
              },
              {
                "input": "stream_source"
              },
              {
                "input": "compressed"
              },
              {
                "input": "iterations"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "stream_source"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Redirect the BAM stream and provide its matching FASTA. Read the returned BAM as binary.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "sampleA.bam"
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
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "sampleA.bam"
                    }
                  }
                ]
              },
              {
                "key": "compressed",
                "doc": "Request compressed BAM and cap iterations.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "sampleA.bam"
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
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "sampleA.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "compressed"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "iterations"
                    },
                    "value": 12
                  }
                ]
              },
              {
                "key": "indel",
                "doc": "Left-align a single-base insertion within a repeated run. The example alignment changes from 7M1I11M to 3M1I15M.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "indel.bam"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "repeat.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "indel.bam"
                    }
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/bamleftalign.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/LeftAlign.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/bamleftalign-help/stderr"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Binary BAM containing the alignments and their header. Both tested settings produced readable BGZF/BAM.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/bamleftalign.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/LeftAlign.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/bamleftalign-help/stderr"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read standard error for input, index and filesystem diagnostics.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/bamleftalign.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/src/LeftAlign.cpp",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/arm64/bamleftalign-help/stderr"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "Coverage applies to the listed tasks. File contents, shared paths and runtime availability need checks in the caller's environment."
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
      "id": "#region-list",
      "class": "CommandLineTool",
      "label": "Generate a region list from an indexed FASTA",
      "doc": "Split each selected contig independently. Choose a fixed length in bases or a requested number of chunks per contig.",
      "baseCommand": [
        "taf-freebayes",
        "fasta_generate_regions.py"
      ],
      "inputs": [
        {
          "id": "index",
          "label": "Reference FASTA index",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read contig names and lengths for interval generation.\nValue: An existing FAI. The native script also accepts FASTA and appends .fai to its name when necessary.\nIf omitted: This task requires an indexed reference.\nConditions: Choose the .fai itself when staging just one file. An unrecognized name causes the script to append .fai.\nExample: reference.fa.fai, or reference.fa with its .fai beside it.",
          "secondaryFiles": [
            {
              "pattern": ".fai",
              "required": false
            }
          ]
        },
        {
          "id": "number",
          "label": "Interval length or chunk count",
          "type": "int",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11
          },
          "doc": "Purpose: Set the split size for the selected mode.\nValue: A positive integer. With --chunks this is a target count per contig; otherwise it is bases per interval.\nIf omitted: The script requires this positional argument.\nConditions: For chunk mode interval width is the ceiling of contig length divided by this count. Short contigs may produce fewer intervals.\nExample: 30 splits the 80-base example into 30, 30 and 20 bases."
        },
        {
          "id": "chunks",
          "label": "Split by number of chunks",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--chunks"
          },
          "doc": "Purpose: Treat the positional number as the requested pieces per contig.\nValue: A switch taking no value.\nIf omitted: The positional number is an interval length in bases.\nConditions: Each contig is split independently.\nExample: Enable --chunks for this behavior.",
          "taffish:cli": {
            "origin": "local",
            "long": "--chunks"
          }
        },
        {
          "id": "chromosomes",
          "label": "Contigs to include",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--chromosomes",
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Limit interval generation to selected names.\nValue: One or more reference names, passed as separate words after the switch.\nIf omitted: Every indexed contig is processed.\nConditions: Names must match the first column of the FAI. An unmatched name contributes no intervals.\nExample: Use the single-item list containing chrToy.",
          "taffish:cli": {
            "origin": "local",
            "long": "--chromosomes"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "One zero-based half-open contig:start-end specifier per line, in FASTA-index order.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read standard error for input, index and filesystem diagnostics.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "This task reads named resources or takes no data. Leave stdin unused."
        },
        "stdout": {
          "role": "data",
          "doc": "One zero-based half-open contig:start-end specifier per line, in FASTA-index order."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read standard error for input, index and filesystem diagnostics."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Tagged launcher, fixed upstream implementation and native products on both indexed platforms."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-03",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf"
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
                "input": "index"
              },
              {
                "input": "number"
              },
              {
                "input": "chunks"
              },
              {
                "input": "chromosomes"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "positive-split",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "number"
              },
              "value": 0
            },
            "doc": "Supply a positive size to advance the region start or calculate a positive chunk width.",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/fasta_generate_regions.py",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "length",
            "label": "Split contigs into fixed-length intervals",
            "doc": "Supply the FAI and positive width in bases. Leave chunk-count mode off.",
            "kind": "generation",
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
                "input": "number"
              },
              {
                "input": "chunks"
              },
              {
                "input": "chromosomes"
              }
            ],
            "common": [
              {
                "input": "index"
              },
              {
                "input": "number"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the FAI and positive width in bases. Leave chunk-count mode off.",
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
                      "input": "number"
                    },
                    "value": 30
                  }
                ]
              },
              {
                "key": "selected",
                "doc": "Limit output to chrToy.",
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
                      "input": "number"
                    },
                    "value": 30
                  },
                  {
                    "ref": {
                      "input": "chromosomes"
                    },
                    "value": [
                      "chrToy"
                    ]
                  }
                ]
              },
              {
                "key": "fasta",
                "doc": "Supply the FASTA and its discoverable .fai sidecar.",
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
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "number"
                    },
                    "value": 30
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-length",
                "severity": "error",
                "assert": {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "chunks"
                    }
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/fasta_generate_regions.py",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/fasta_generate_regions.py",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "chunks",
            "label": "Split each contig by requested count",
            "doc": "Set --chunks and give the target number of chunks per contig.",
            "kind": "generation",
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
                "input": "number"
              },
              {
                "input": "chunks"
              },
              {
                "input": "chromosomes"
              }
            ],
            "common": [
              {
                "input": "index"
              },
              {
                "input": "number"
              },
              {
                "input": "chunks"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Set --chunks and give the target number of chunks per contig.",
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
                      "input": "number"
                    },
                    "value": 3
                  },
                  {
                    "ref": {
                      "input": "chunks"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-chunks",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "chunks"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/fasta_generate_regions.py",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/fasta_generate_regions.py",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "One zero-based half-open contig:start-end specifier per line, in FASTA-index order.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/fasta_generate_regions.py",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read standard error for input, index and filesystem diagnostics.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/fasta_generate_regions.py",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the listed tasks. File contents, shared paths and runtime availability need checks in the caller's environment."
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
      "id": "#region-beds",
      "class": "CommandLineTool",
      "label": "Write a BED file for each interval",
      "doc": "Split each selected contig independently. Choose a fixed length in bases or a requested number of chunks per contig.",
      "baseCommand": [
        "taf-freebayes",
        "fasta_generate_regions.py"
      ],
      "inputs": [
        {
          "id": "index",
          "label": "Reference FASTA index",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read contig names and lengths for interval generation.\nValue: An existing FAI. The native script also accepts FASTA and appends .fai to its name when necessary.\nIf omitted: This task requires an indexed reference.\nConditions: Choose the .fai itself when staging just one file. An unrecognized name causes the script to append .fai.\nExample: reference.fa.fai, or reference.fa with its .fai beside it.",
          "secondaryFiles": [
            {
              "pattern": ".fai",
              "required": false
            }
          ]
        },
        {
          "id": "number",
          "label": "Interval length or chunk count",
          "type": "int",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11
          },
          "doc": "Purpose: Set the split size for the selected mode.\nValue: A positive integer. With --chunks this is a target count per contig; otherwise it is bases per interval.\nIf omitted: The script requires this positional argument.\nConditions: For chunk mode interval width is the ceiling of contig length divided by this count. Short contigs may produce fewer intervals.\nExample: 30 splits the 80-base example into 30, 30 and 20 bases."
        },
        {
          "id": "chunks",
          "label": "Split by number of chunks",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--chunks"
          },
          "doc": "Purpose: Treat the positional number as the requested pieces per contig.\nValue: A switch taking no value.\nIf omitted: The positional number is an interval length in bases.\nConditions: Each contig is split independently.\nExample: Enable --chunks for this behavior.",
          "taffish:cli": {
            "origin": "local",
            "long": "--chunks"
          }
        },
        {
          "id": "chromosomes",
          "label": "Contigs to include",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--chromosomes",
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Limit interval generation to selected names.\nValue: One or more reference names, passed as separate words after the switch.\nIf omitted: Every indexed contig is processed.\nConditions: Names must match the first column of the FAI. An unmatched name contributes no intervals.\nExample: Use the single-item list containing chrToy.",
          "taffish:cli": {
            "origin": "local",
            "long": "--chromosomes"
          }
        },
        {
          "id": "prefix",
          "label": "BED filename prefix",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 21,
            "prefix": "--bed",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write intervals to separate BED files.\nValue: A relative filename prefix. A contig name and region number are appended.\nIf omitted: The native program prints interval specifiers if --bed is omitted. This BED form requires the prefix.\nConditions: Choose a clean writable directory. Existing matching files can be replaced. Use a simple basename for the declared CWL collection.\nExample: win produces win.chrToy.region.1.bed and further numbered files.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bed"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "With --bed the intervals are written to individual files and stdout is normally empty.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read standard error for input, index and filesystem diagnostics.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "beds",
          "label": "One BED per interval",
          "doc": "Each file contains contig, start and end separated by tabs. The final interval can be shorter.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": "*.bed"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "This task reads named resources or takes no data. Leave stdin unused."
        },
        "stdout": {
          "role": "data",
          "doc": "With --bed the intervals are written to individual files and stdout is normally empty."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read standard error for input, index and filesystem diagnostics."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "The job collects .bed files in its top-level work directory. Retrieve nested or external files separately."
        ],
        "basis": "Tagged launcher, fixed upstream implementation and native products on both indexed platforms."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-03",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf"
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
                "input": "index"
              },
              {
                "input": "number"
              },
              {
                "input": "chunks"
              },
              {
                "input": "chromosomes"
              },
              {
                "input": "prefix"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "positive-split",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "number"
              },
              "value": 0
            },
            "doc": "Supply a positive size to advance the region start or calculate a positive chunk width.",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/fasta_generate_regions.py",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "length",
            "label": "Split contigs into fixed-length intervals",
            "doc": "Supply the FAI and positive width in bases. Leave chunk-count mode off.",
            "kind": "generation",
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
                "input": "number"
              },
              {
                "input": "prefix"
              },
              {
                "input": "chunks"
              },
              {
                "input": "chromosomes"
              }
            ],
            "common": [
              {
                "input": "index"
              },
              {
                "input": "number"
              },
              {
                "input": "prefix"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the FAI and positive width in bases. Leave chunk-count mode off.",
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
                      "input": "number"
                    },
                    "value": 30
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "win"
                  }
                ]
              },
              {
                "key": "selected",
                "doc": "Limit output to chrToy.",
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
                      "input": "number"
                    },
                    "value": 30
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "win"
                  },
                  {
                    "ref": {
                      "input": "chromosomes"
                    },
                    "value": [
                      "chrToy"
                    ]
                  }
                ]
              },
              {
                "key": "fasta",
                "doc": "Supply the FASTA and its discoverable .fai sidecar.",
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
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "number"
                    },
                    "value": 30
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "win"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-length",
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
                            "input": "prefix"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "prefix"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "chunks"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/fasta_generate_regions.py",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "beds"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/fasta_generate_regions.py",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "chunks",
            "label": "Split each contig by requested count",
            "doc": "Set --chunks and give the target number of chunks per contig.",
            "kind": "generation",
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
                "input": "number"
              },
              {
                "input": "prefix"
              },
              {
                "input": "chunks"
              },
              {
                "input": "chromosomes"
              }
            ],
            "common": [
              {
                "input": "index"
              },
              {
                "input": "number"
              },
              {
                "input": "prefix"
              },
              {
                "input": "chunks"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Set --chunks and give the target number of chunks per contig.",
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
                      "input": "number"
                    },
                    "value": 3
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "win"
                  },
                  {
                    "ref": {
                      "input": "chunks"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-chunks",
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
                            "input": "prefix"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "prefix"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "chunks"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/fasta_generate_regions.py",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "beds"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/fasta_generate_regions.py",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "With --bed the intervals are written to individual files and stdout is normally empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/fasta_generate_regions.py",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read standard error for input, index and filesystem diagnostics.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/fasta_generate_regions.py",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "beds",
            "label": "One BED per interval",
            "doc": "Each file contains contig, start and end separated by tabs. The final interval can be shorter.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/fasta_generate_regions.py",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ],
            "output": "beds"
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "partial",
          "basis": "Coverage applies to the listed tasks. File contents, shared paths and runtime availability need checks in the caller's environment."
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
      "id": "#depth-regions",
      "class": "CommandLineTool",
      "label": "Balance regions by observed depth",
      "doc": "Redirect a sorted per-position depth table, supply a FASTA index and choose a target number of regions.",
      "baseCommand": [
        "taf-freebayes",
        "coverage_to_regions.py"
      ],
      "inputs": [
        {
          "id": "index",
          "label": "FASTA index",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Match each contig to its length and close its final region.\nValue: A tab-separated FAI with contig name and length in the first two columns.\nIf omitted: The script needs this first positional argument.\nConditions: Every contig in the depth stream must appear in the FAI.\nExample: reference.fa.fai."
        },
        {
          "id": "pieces",
          "label": "Target region count",
          "type": "int",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2
          },
          "doc": "Purpose: Compute a target amount of coverage per region.\nValue: A positive integer count for the entire stream.\nIf omitted: The script needs its second positional argument.\nConditions: Boundaries are printed after the running sum exceeds total depth divided by this count.\nExample: 2 regions for the sample coverage table."
        },
        {
          "id": "depth",
          "label": "Per-position depths",
          "type": "File",
          "taffish:inputRole": "input-path-or-stdin",
          "doc": "Purpose: Supply the bytes the native command reads on standard input.\nValue: Tab-separated contig, integer position and integer depth, one row per position. A file supplies the finite stream in a CWL job.\nIf omitted: This task requires a finite source on stdin.\nConditions: Provide nonempty rows grouped by contig in position order; do not add a header. The script uses the supplied position values directly as boundaries.\nExample: depth.tsv supplies the input bytes."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "One contig:start-end string per line. Boundaries follow accumulated depth, so the resulting count can differ from the requested count.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read standard error for input, index and filesystem diagnostics.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Tab-separated contig, integer position and integer depth, one row per position. A manual wrapper invocation can receive a pipe; the CWL job redirects this file."
        },
        "stdout": {
          "role": "data",
          "doc": "One contig:start-end string per line. Boundaries follow accumulated depth, so the resulting count can differ from the requested count."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read standard error for input, index and filesystem diagnostics."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Tagged launcher, fixed upstream implementation and native products on both indexed platforms."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-03",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf"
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
                "input": "index"
              },
              {
                "input": "pieces"
              },
              {
                "input": "depth"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "divide",
            "label": "Produce depth-balanced intervals",
            "doc": "Supply the FAI, target count and the finite depth stream. Output goes to stdout.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Tab-separated contig, integer position and integer depth, one row per position. A manual wrapper invocation can receive a pipe; the CWL job redirects this file."
            },
            "inputs": [
              {
                "input": "index"
              },
              {
                "input": "pieces"
              },
              {
                "input": "depth"
              }
            ],
            "common": [
              {
                "input": "index"
              },
              {
                "input": "pieces"
              },
              {
                "input": "depth"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the FAI, target count and the finite depth stream. Output goes to stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "depth.tsv"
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
                      "input": "pieces"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "depth"
                    },
                    "value": {
                      "class": "File",
                      "location": "depth.tsv"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-divide",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "index"
                      }
                    },
                    {
                      "op": "gt",
                      "ref": {
                        "input": "pieces"
                      },
                      "value": 0
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "depth"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/coverage_to_regions.py",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/coverage_to_regions.py",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "One contig:start-end string per line. Boundaries follow accumulated depth, so the resulting count can differ from the requested count.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/coverage_to_regions.py",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read standard error for input, index and filesystem diagnostics.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/coverage_to_regions.py",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the listed tasks. File contents, shared paths and runtime availability need checks in the caller's environment."
        }
      },
      "stderr": "capture.stderr",
      "stdin": "$(inputs.depth.path)",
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
      "id": "#first-header",
      "class": "CommandLineTool",
      "label": "Keep the first VCF header",
      "doc": "Concatenate VCF chunks with compatible columns and samples, then retain their data rows under a single header.",
      "baseCommand": [
        "taf-freebayes",
        "vcffirstheader"
      ],
      "inputs": [
        {
          "id": "vcfs",
          "label": "Concatenated VCF stream",
          "type": "File",
          "taffish:inputRole": "input-path-or-stdin",
          "doc": "Purpose: Supply the bytes the native command reads on standard input.\nValue: Text VCF chunks in the desired output order. A file supplies the finite stream in a CWL job.\nIf omitted: This task requires a finite source on stdin.\nConditions: Start with a valid header. Later headers are dropped. Sample columns should agree across chunks.\nExample: repeated.vcf supplies the input bytes."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The metadata and #CHROM header of the first VCF followed by all data rows, in stream order. Repeated variants remain.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read standard error for input, index and filesystem diagnostics.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Text VCF chunks in the desired output order. A manual wrapper invocation can receive a pipe; the CWL job redirects this file."
        },
        "stdout": {
          "role": "data",
          "doc": "The metadata and #CHROM header of the first VCF followed by all data rows, in stream order. Repeated variants remain."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read standard error for input, index and filesystem diagnostics."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Tagged launcher, fixed upstream implementation and native products on both indexed platforms."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-03",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf"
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
                "input": "vcfs"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "merge",
            "label": "Remove repeated headers",
            "doc": "Supply a finite concatenation of VCFs. The tool performs no sorting or variant deduplication.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Text VCF chunks in the desired output order. A manual wrapper invocation can receive a pipe; the CWL job redirects this file."
            },
            "inputs": [
              {
                "input": "vcfs"
              }
            ],
            "common": [
              {
                "input": "vcfs"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a finite concatenation of VCFs. The tool performs no sorting or variant deduplication.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "repeated.vcf"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "vcfs"
                    },
                    "value": {
                      "class": "File",
                      "location": "repeated.vcf"
                    }
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/vcffirstheader",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The metadata and #CHROM header of the first VCF followed by all data rows, in stream order. Repeated variants remain.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/vcffirstheader",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read standard error for input, index and filesystem diagnostics.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/vcffirstheader",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the listed tasks. File contents, shared paths and runtime availability need checks in the caller's environment."
        }
      },
      "stderr": "capture.stderr",
      "stdin": "$(inputs.vcfs.path)"
    },
    {
      "id": "#compress-index",
      "class": "CommandLineTool",
      "label": "Compress and index a VCF stream",
      "doc": "Provide a sorted VCF on stdin and a writable compressed filename. This FreeBayes helper runs bgzip and builds a forced VCF tabix index.",
      "baseCommand": [
        "taf-freebayes",
        "bgziptabix"
      ],
      "inputs": [
        {
          "id": "vcf",
          "label": "Sorted VCF stream",
          "type": "File",
          "taffish:inputRole": "input-path-or-stdin",
          "doc": "Purpose: Supply the bytes the native command reads on standard input.\nValue: Coordinate-sorted text VCF with a valid header. A file supplies the finite stream in a CWL job.\nIf omitted: This task requires a finite source on stdin.\nConditions: A tabix index requires ordered records and compatible contig coordinates.\nExample: sites.vcf supplies the input bytes."
        },
        {
          "id": "archive",
          "label": "Compressed VCF name",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the destination for the BGZF VCF and its adjacent .tbi index.\nValue: A simple relative filename in the working directory.\nIf omitted: The helper prints its usage when no filename is supplied.\nConditions: Use a shell-safe basename without whitespace because the native script expands it without quoting. It replaces an existing archive and index.\nExample: compressed.vcf.gz creates compressed.vcf.gz.tbi beside it."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Ordinarily empty. The compressed VCF and tabix index are filesystem results.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read standard error for input, index and filesystem diagnostics.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "indexed_vcf",
          "label": "Indexed BGZF VCF",
          "doc": "The selected archive and its required companion .tbi file are returned together.",
          "type": "File",
          "outputBinding": {
            "glob": "$(inputs.archive)"
          },
          "secondaryFiles": [
            {
              "pattern": ".tbi",
              "required": true
            }
          ]
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Coordinate-sorted text VCF with a valid header. A manual wrapper invocation can receive a pipe; the CWL job redirects this file."
        },
        "stdout": {
          "role": "data",
          "doc": "Ordinarily empty. The compressed VCF and tabix index are filesystem results."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read standard error for input, index and filesystem diagnostics."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Tagged launcher, fixed upstream implementation and native products on both indexed platforms."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-03",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf"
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
                "input": "vcf"
              },
              {
                "input": "archive"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "write",
            "label": "Write the compressed VCF and index",
            "doc": "Redirect the sorted VCF and supply a new output filename. Retrieve the BGZF data with its .tbi sidecar.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Coordinate-sorted text VCF with a valid header. A manual wrapper invocation can receive a pipe; the CWL job redirects this file."
            },
            "inputs": [
              {
                "input": "vcf"
              },
              {
                "input": "archive"
              }
            ],
            "common": [
              {
                "input": "vcf"
              },
              {
                "input": "archive"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Redirect the sorted VCF and supply a new output filename. Retrieve the BGZF data with its .tbi sidecar.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "sites.vcf"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "vcf"
                    },
                    "value": {
                      "class": "File",
                      "location": "sites.vcf"
                    }
                  },
                  {
                    "ref": {
                      "input": "archive"
                    },
                    "value": "compressed.vcf.gz"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-write",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "vcf"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "archive"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "archive"
                          },
                          "value": ""
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/bgziptabix",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "indexed_vcf"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/bgziptabix",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Ordinarily empty. The compressed VCF and tabix index are filesystem results.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/bgziptabix",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read standard error for input, index and filesystem diagnostics.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/bgziptabix",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "indexed_vcf",
            "label": "Indexed BGZF VCF",
            "doc": "The selected archive and its required companion .tbi file are returned together.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/bgziptabix",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ],
            "output": "indexed_vcf"
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the listed tasks. File contents, shared paths and runtime availability need checks in the caller's environment."
        }
      },
      "stderr": "capture.stderr",
      "stdin": "$(inputs.vcf.path)",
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
      "id": "#region-scripts",
      "class": "CommandLineTool",
      "label": "Generate a script per region",
      "doc": "Give the region list, text template, destination for later calls and directory for generated scripts. Read the generated scripts before using them.",
      "baseCommand": [
        "taf-freebayes",
        "generate_freebayes_region_scripts.sh"
      ],
      "inputs": [
        {
          "id": "regions",
          "label": "Region list",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Select the regions for which to render scripts.\nValue: A file of whitespace-separated contig:start-end specifiers.\nIf omitted: All four positional arguments are required.\nConditions: Use simple region names that form valid filenames. Choose distinct names.\nExample: regions.txt."
        },
        {
          "id": "template",
          "label": "Script template",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Provide the text copied and specialized once per region.\nValue: A text file containing the literal REGION and OUTPUT placeholders.\nIf omitted: All four positional arguments are required.\nConditions: The helper performs text substitution throughout the file. It does not execute the generated scripts.\nExample: stub.txt."
        },
        {
          "id": "output_dir",
          "label": "Future call-output directory",
          "type": "string",
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 3,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Create the destination and substitute its name for OUTPUT.\nValue: A plain relative directory name under the job work directory.\nIf omitted: All four positional arguments are required.\nConditions: Choose separate clean writable directories. The script uses unquoted paths and existing scripts with the same names are overwritten.\nExample: calls."
        },
        {
          "id": "script_dir",
          "label": "Generated-script directory",
          "type": "string",
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 4,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Create the folder and write one region-named .sh file per input token.\nValue: A plain relative directory name under the job work directory.\nIf omitted: All four positional arguments are required.\nConditions: Choose separate clean writable directories. The script uses unquoted paths and existing scripts with the same names are overwritten.\nExample: scripts."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Progress lines name the region and planned call destination. The helper only writes the script templates and creates directories.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read standard error for input, index and filesystem diagnostics.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "scripts",
          "label": "Generated region scripts",
          "doc": "Holds region-named .sh files. The program writes text and does not set their execute bit.",
          "type": "Directory",
          "outputBinding": {
            "glob": "$(inputs.script_dir)"
          }
        },
        {
          "id": "destination",
          "label": "Prepared output directory",
          "doc": "The destination is created during generation. It is normally empty until another job runs the scripts.",
          "type": "Directory",
          "outputBinding": {
            "glob": "$(inputs.output_dir)"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "This task reads named resources or takes no data. Leave stdin unused."
        },
        "stdout": {
          "role": "data",
          "doc": "Progress lines name the region and planned call destination. The helper only writes the script templates and creates directories."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read standard error for input, index and filesystem diagnostics."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Tagged launcher, fixed upstream implementation and native products on both indexed platforms."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-03",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf"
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
                "input": "regions"
              },
              {
                "input": "template"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "script_dir"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "generate",
            "label": "Prepare a set of regional scripts",
            "doc": "Provide four arguments in order. Each REGION and OUTPUT occurrence is replaced in the template.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "regions"
              },
              {
                "input": "template"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "script_dir"
              }
            ],
            "common": [
              {
                "input": "regions"
              },
              {
                "input": "template"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "script_dir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide four arguments in order. Each REGION and OUTPUT occurrence is replaced in the template.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "regions"
                    },
                    "value": {
                      "class": "File",
                      "location": "regions.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "template"
                    },
                    "value": {
                      "class": "File",
                      "location": "stub.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "calls"
                  },
                  {
                    "ref": {
                      "input": "script_dir"
                    },
                    "value": "scripts"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-generate",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "regions"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "template"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "output_dir"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "output_dir"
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
                            "input": "script_dir"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "script_dir"
                          },
                          "value": ""
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/generate_freebayes_region_scripts.sh",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "scripts",
              "destination"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/generate_freebayes_region_scripts.sh",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Progress lines name the region and planned call destination. The helper only writes the script templates and creates directories.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/generate_freebayes_region_scripts.sh",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read standard error for input, index and filesystem diagnostics.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/generate_freebayes_region_scripts.sh",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "scripts",
            "label": "Generated region scripts",
            "doc": "Holds region-named .sh files. The program writes text and does not set their execute bit.",
            "kind": "directory",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/generate_freebayes_region_scripts.sh",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ],
            "output": "scripts"
          },
          {
            "key": "destination",
            "label": "Prepared output directory",
            "doc": "The destination is created during generation. It is normally empty until another job runs the scripts.",
            "kind": "directory",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/generate_freebayes_region_scripts.sh",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ],
            "output": "destination"
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the listed tasks. File contents, shared paths and runtime availability need checks in the caller's environment."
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
      "id": "#add-read-group",
      "class": "CommandLineTool",
      "label": "Assign a read group to SAM alignments",
      "doc": "Supply a read-group ID and sample name, then stream SAM text. The program keeps existing header lines and adds a new @RG before the first alignment.",
      "baseCommand": [
        "taf-freebayes",
        "sam_add_rg.pl"
      ],
      "inputs": [
        {
          "id": "sam",
          "label": "Input SAM",
          "type": "File",
          "taffish:inputRole": "input-path-or-stdin",
          "doc": "Purpose: Supply the bytes the native command reads on standard input.\nValue: Header and alignment records in SAM text format. A file supplies the finite stream in a CWL job.\nIf omitted: This task requires a finite source on stdin.\nConditions: Supply text rather than binary BAM. Existing @RG headers are preserved. A new ID avoids duplicate header IDs.\nExample: sampleA.sam supplies the input bytes."
        },
        {
          "id": "group",
          "label": "Read-group identifier",
          "type": "string",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Use this ID in the new @RG header and alignment tags.\nValue: A SAM-compatible identifier without tabs, spaces or line breaks.\nIf omitted: A complete read-group assignment needs both positional values.\nConditions: Use a distinct ID if the old header already declares another read group.\nExample: newRG."
        },
        {
          "id": "sample",
          "label": "Sample name",
          "type": "string",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the SM value associated with the new read group.\nValue: The SAM sample identifier to write in the @RG header.\nIf omitted: A complete read-group assignment requires the second positional value.\nConditions: Keep tabs and line breaks out of the header value.\nExample: renamed."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "SAM text with the new @RG header and RG:Z tags on alignment lines. A header-only input produces no new read group.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read standard error for input, index and filesystem diagnostics.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Header and alignment records in SAM text format. A manual wrapper invocation can receive a pipe; the CWL job redirects this file."
        },
        "stdout": {
          "role": "data",
          "doc": "SAM text with the new @RG header and RG:Z tags on alignment lines. A header-only input produces no new read group."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read standard error for input, index and filesystem diagnostics."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Tagged launcher, fixed upstream implementation and native products on both indexed platforms."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-03",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf"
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
                "input": "sam"
              },
              {
                "input": "group"
              },
              {
                "input": "sample"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "tag",
            "label": "Change the read-group assignment",
            "doc": "Supply both identifiers and a SAM stream with at least one alignment to add the header and tags.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Header and alignment records in SAM text format. A manual wrapper invocation can receive a pipe; the CWL job redirects this file."
            },
            "inputs": [
              {
                "input": "sam"
              },
              {
                "input": "group"
              },
              {
                "input": "sample"
              }
            ],
            "common": [
              {
                "input": "sam"
              },
              {
                "input": "group"
              },
              {
                "input": "sample"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply both identifiers and a SAM stream with at least one alignment to add the header and tags.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "sampleA.sam"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sam"
                    },
                    "value": {
                      "class": "File",
                      "location": "sampleA.sam"
                    }
                  },
                  {
                    "ref": {
                      "input": "group"
                    },
                    "value": "newRG"
                  },
                  {
                    "ref": {
                      "input": "sample"
                    },
                    "value": "renamed"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-tag",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "sam"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "group"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "group"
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
                            "input": "sample"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "sample"
                          },
                          "value": ""
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/sam_add_rg.pl",
                  "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/sam_add_rg.pl",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "SAM text with the new @RG header and RG:Z tags on alignment lines. A header-only input produces no new read group.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/sam_add_rg.pl",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read standard error for input, index and filesystem diagnostics.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/wrapper-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/focus-01/result.json",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/source/upstream/scripts/sam_add_rg.pl",
              "../../../../../../logs/bio/tools/freebayes/1.3.10-r2/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the listed tasks. File contents, shared paths and runtime availability need checks in the caller's environment."
        }
      },
      "stderr": "capture.stderr",
      "stdin": "$(inputs.sam.path)",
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
