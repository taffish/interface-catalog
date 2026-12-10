{
  "cwlVersion": "v1.2",
  "$namespaces": {
    "taffish": "https://taffish.com/ns/cwl#"
  },
  "taffish:profile": "help-v1-draft5",
  "taffish:revision": 3,
  "taffish:status": "ready",
  "taffish:baseLanguage": "en",
  "taffish:entryCoverage": "complete",
  "taffish:entryBasis": "The tagged bracken 3.1-r1 release supplies the package queries and six Bracken-owned programs and helper scripts. This descriptor contains 9 processes. Each process records its parameter, usage and result coverage.",
  "taffish:app": {
    "repository": "https://github.com/taffish/bracken",
    "name": "bracken",
    "version": "3.1-r1",
    "command": "taf-bracken"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a Bracken package task",
      "doc": "This host-wrapper query takes no data and does not start a container. Package identity is 3.1-r1; the upstream banner is separate.",
      "baseCommand": [
        "taf-bracken",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The requested package text is captured in capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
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
          "doc": "The requested package text is captured in capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Wrapper errors remain in stderr."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Standard error remains in the runner log. Inspect the declared result locations for other files."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process.",
        "noParameters": true
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/package/docs/help.md"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#bracken",
            "#bracken-build",
            "#kmer2read-distr",
            "#est-abundance",
            "#generate-distribution",
            "#combine"
          ]
        },
        "aliases": [],
        "groups": [],
        "rules": [],
        "scenarios": [
          {
            "key": "query",
            "label": "Choose a Bracken package task",
            "doc": "Use an empty job object and leave stdin unused.",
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
                "doc": "Use an empty job object and leave stdin unused.",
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
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The requested package text is captured in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Wrapper errors remain in stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "partial",
          "basis": "Rules cover declared presence, selected exclusivity and numeric bounds. Paths, native runtime mounts, paired record/file consistency, reference identities, rank content, sample-name uniqueness, cross-field numeric relationships and remote availability still require independent checking."
        }
      }
    },
    {
      "id": "#package-version",
      "class": "CommandLineTool",
      "label": "Read package identity",
      "doc": "This host-wrapper query takes no data and does not start a container. Package identity is 3.1-r1; the upstream banner is separate.",
      "baseCommand": [
        "taf-bracken",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The requested package text is captured in capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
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
          "doc": "The requested package text is captured in capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Wrapper errors remain in stderr."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Standard error remains in the runner log. Inspect the declared result locations for other files."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process.",
        "noParameters": true
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/package/docs/help.md"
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
            "key": "query",
            "label": "Read package identity",
            "doc": "Use an empty job object and leave stdin unused.",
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
                "doc": "Use an empty job object and leave stdin unused.",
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
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The requested package text is captured in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Wrapper errors remain in stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "partial",
          "basis": "Rules cover declared presence, selected exclusivity and numeric bounds. Paths, native runtime mounts, paired record/file consistency, reference identities, rank content, sample-name uniqueness, cross-field numeric relationships and remote availability still require independent checking."
        }
      }
    },
    {
      "id": "#package-compile",
      "class": "CommandLineTool",
      "label": "Inspect the compiled default launcher",
      "doc": "This host-wrapper query takes no data and does not start a container. Package identity is 3.1-r1; the upstream banner is separate.",
      "baseCommand": [
        "taf-bracken",
        "--compile"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The requested package text is captured in capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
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
          "doc": "The requested package text is captured in capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Wrapper errors remain in stderr."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Standard error remains in the runner log. Inspect the declared result locations for other files."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process.",
        "noParameters": true
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/package/docs/help.md"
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
            "key": "query",
            "label": "Inspect the compiled default launcher",
            "doc": "Use an empty job object and leave stdin unused.",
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
                "doc": "Use an empty job object and leave stdin unused.",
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
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The requested package text is captured in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Wrapper errors remain in stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "partial",
          "basis": "Rules cover declared presence, selected exclusivity and numeric bounds. Paths, native runtime mounts, paired record/file consistency, reference identities, rank content, sample-name uniqueness, cross-field numeric relationships and remote availability still require independent checking."
        }
      }
    },
    {
      "id": "#bracken",
      "class": "CommandLineTool",
      "label": "Estimate taxonomic abundance",
      "doc": "This explicit command equals the default taf-bracken option-leading invocation. The package tag is Bracken v3.1, although native -v still prints v3.0.1. The -h query uses the original unknown-option help branch and writes an invalid-option diagnostic while exiting zero. These forms use the published taf-bracken launcher in explicit command mode. CWL File/Directory resources are staged; expose both staging paths and resolved sources to the runtime with a shared same-path bind. Text database and output paths are not staged. Leave input and output locations distinct. Tests use tiny fixtures in the fixed linux/arm64 image with no network; production databases, amd64, other backends, GUI and scientific accuracy are not validated.",
      "baseCommand": [
        "taf-bracken",
        "bracken"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "-h"
          },
          "doc": "Purpose: Print the native help text and exit.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable -h.",
          "taffish:cli": {
            "origin": "local",
            "short": "-h"
          }
        },
        {
          "id": "version",
          "label": "Read version",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "-v"
          },
          "doc": "Purpose: Print the native version text and exit.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable -v.",
          "taffish:cli": {
            "origin": "local",
            "short": "-v"
          }
        },
        {
          "id": "db",
          "label": "Bracken distribution directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 10,
            "prefix": "-d",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the read-length-specific abundance model.\nValue: An existing Kraken database directory containing database<read_length>mers.kmer_distrib.\nIf omitted: Required for estimation.\nConditions: This text path is not staged by CWL. Mount the directory at the same absolute path in the runtime; writable tasks modify that directory. The native Bash wrapper expands paths without quoting: use paths without whitespace or shell glob characters, including resolved CWL staging paths.\nExample: Use \"/data/bracken-db\" in the typed example for this entry.",
          "taffish:cli": {
            "origin": "local",
            "short": "-d"
          }
        },
        {
          "id": "input",
          "label": "Kraken report",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 11,
            "prefix": "-i",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Provide the taxonomic counts to redistribute.\nValue: A Kraken report with numeric counts, rank, taxid and an indented name: the usual six columns or the eight-column report with two minimizer counts before rank/taxid are accepted. Per-read C/U and MPA layouts are not accepted.\nIf omitted: Required for estimation.\nConditions: The native Bash wrapper expands paths without quoting: use paths without whitespace or shell glob characters, including resolved CWL staging paths. The report and distribution must use the same reference taxonomy.\nExample: Use \"sample.report\" in the typed example for this entry.",
          "taffish:cli": {
            "origin": "local",
            "short": "-i"
          }
        },
        {
          "id": "output",
          "label": "Abundance table",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 12,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write taxon names, taxids, ranks, Kraken counts, added reads, estimated reads and fractions.\nValue: A writable output filename. It is a string, not an existing input File.\nIf omitted: Required for estimation.\nConditions: The parent directory must exist. Existing output can be replaced; choose a destination distinct from all inputs and other outputs. The native Bash wrapper expands paths without quoting: use paths without whitespace or shell glob characters, including resolved CWL staging paths.\nExample: Use \"sample.bracken\" in the typed example for this entry.",
          "taffish:cli": {
            "origin": "local",
            "short": "-o"
          }
        },
        {
          "id": "report",
          "label": "Re-estimated Kraken report",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 13,
            "prefix": "-w",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose where the companion taxonomic report is written.\nValue: A writable output filename. It is a string, not an existing input File.\nIf omitted: Write beside the input report: remove its final extension, append _bracken_<rank-name>, then restore the extension; S uses species, G uses genuses, S1 stays S1.\nConditions: The parent directory must exist. Existing output can be replaced; choose a destination distinct from all inputs and other outputs. The native Bash wrapper expands paths without quoting: use paths without whitespace or shell glob characters, including resolved CWL staging paths. Set this explicitly when CWL input staging is read-only. The result omits the unclassified U row.\nExample: Use \"sample.bracken.report\" in the typed example for this entry.",
          "taffish:cli": {
            "origin": "local",
            "short": "-w"
          }
        },
        {
          "id": "read_length",
          "label": "Distribution read length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "-r"
          },
          "doc": "Purpose: Select database<length>mers.kmer_distrib from the database.\nValue: Read length in bases matching a precomputed distribution.\nIf omitted: Use 100.\nConditions: It selects a filename; it does not trim reads or infer their lengths. Generate the matching file first.\nExample: Use 75 in the typed example for this entry.",
          "taffish:cli": {
            "origin": "local",
            "short": "-r"
          }
        },
        {
          "id": "level",
          "label": "Estimation rank",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "-l",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Redistribute reads to the requested taxonomic level.\nValue: A rank code D, P, C, O, F, G or S; a numerical suffix such as S1 selects a descendant level. The parser additionally recognizes K, which is not covered by the data checks. It parses R but skips ordinary root rows; the tested root-rank task fails to produce estimates.\nIf omitted: Use S (species).\nConditions: The target rank must occur in the report and taxonomy. Fractions are not a proportion of all original reads.\nExample: Use \"S\" in the typed example for this entry.",
          "taffish:cli": {
            "origin": "local",
            "short": "-l"
          }
        },
        {
          "id": "threshold",
          "label": "Minimum existing taxon count",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "-t"
          },
          "doc": "Purpose: Exclude target taxa with too few reads before re-estimation.\nValue: An integer threshold on the report clade count used by this release.\nIf omitted: Use 10; the Bash -h text incorrectly says 0.\nConditions: Zero also permits explicitly represented zero-count target taxa; an all-zero estimation can still fail. This is not a minimum on the final estimated read count.\nExample: Use 10 in the typed example for this entry.",
          "taffish:cli": {
            "origin": "local",
            "short": "-t"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Standard output is captured as capture.stdout; its content depends on the selected task and result cards.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "result_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Collected named products",
          "doc": "Collect matching files in the CWL working directory or one immediate non-hidden subdirectory. Examples use these suffixes. External, hidden, deeper or differently suffixed products need a persistent mounted destination or separate retrieval. Read the result card for file meanings.",
          "outputBinding": {
            "glob": [
              "*.bracken",
              "*/*.bracken",
              "*.report",
              "*/*.report",
              "*.tsv",
              "*/*.tsv"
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
          "doc": "Standard output is captured as capture.stdout; its content depends on the selected task and result cards."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Keep native stderr and exit status. Some released scripts return zero despite missing outputs or child failures; inspect diagnostics and products."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "CWL collects matching, non-hidden outputs in its working directory and one immediate non-hidden subdirectory. Nested, external, hidden or differently suffixed results require separate retrieval. Standard error is in the runner log."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/bracken"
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
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "db"
              },
              {
                "input": "input"
              },
              {
                "input": "output"
              },
              {
                "input": "report"
              },
              {
                "input": "read_length"
              },
              {
                "input": "level"
              },
              {
                "input": "threshold"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "required-data",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "db"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "input"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "output"
                  }
                }
              ]
            },
            "doc": "Supply the data and destinations required by this native operation.",
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/bracken",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/src/est_abundance.py",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/source-controls-01/result.json",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/report-controls-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "help"
                    }
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "version"
                    }
                  }
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read help",
            "doc": "Print the native help text and exit. No dataset is needed.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "help"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the native help text and exit. No dataset is needed.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-help",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "help"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/bracken",
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/src/est_abundance.py",
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/source-controls-01/result.json",
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/report-controls-01/result.json"
                ]
              },
              {
                "key": "single-query-report",
                "severity": "error",
                "assert": {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "version"
                    }
                  }
                },
                "doc": "For this usage, select -h alone; omit -v. To request another report, select its corresponding usage.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/bracken",
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/src/est_abundance.py",
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/source-controls-01/result.json",
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/report-controls-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/bracken",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/src/est_abundance.py",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/source-controls-01/result.json",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/report-controls-01/result.json"
            ]
          },
          {
            "key": "version",
            "label": "Read version",
            "doc": "Print the native version text and exit. No dataset is needed.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "version"
              }
            ],
            "common": [
              {
                "input": "version"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the native version text and exit. No dataset is needed.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "version"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-version",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "version"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/bracken",
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/src/est_abundance.py",
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/source-controls-01/result.json",
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/report-controls-01/result.json"
                ]
              },
              {
                "key": "single-query-report",
                "severity": "error",
                "assert": {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "help"
                    }
                  }
                },
                "doc": "For this usage, select -v alone; omit -h. To request another report, select its corresponding usage.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/bracken",
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/src/est_abundance.py",
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/source-controls-01/result.json",
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/report-controls-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/bracken",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/src/est_abundance.py",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/source-controls-01/result.json",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/report-controls-01/result.json"
            ]
          },
          {
            "key": "run",
            "label": "Estimate species from a report",
            "doc": "Use a compatible Kraken report and a distribution prepared from the same reference database for the selected read length; the complete example uses 75 bases. Explicitly write both results in the working directory.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "db"
              },
              {
                "input": "input"
              },
              {
                "input": "output"
              },
              {
                "input": "report"
              },
              {
                "input": "read_length"
              },
              {
                "input": "threshold"
              }
            ],
            "common": [
              {
                "input": "db"
              },
              {
                "input": "input"
              },
              {
                "input": "output"
              },
              {
                "input": "report"
              },
              {
                "input": "read_length"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a compatible Kraken report and a distribution prepared from the same reference database for the selected read length; the complete example uses 75 bases. Explicitly write both results in the working directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "db"
                    },
                    "value": "/data/bracken-db"
                  },
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "sample.report"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "sample.bracken"
                  },
                  {
                    "ref": {
                      "input": "report"
                    },
                    "value": "sample.bracken.report"
                  },
                  {
                    "ref": {
                      "input": "read_length"
                    },
                    "value": 75
                  }
                ]
              },
              {
                "key": "option-threshold",
                "doc": "Use Minimum existing taxon count with the required resources for this task; follow its conditions.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "db"
                    },
                    "value": "/data/bracken-db"
                  },
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "sample.report"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "sample.bracken"
                  },
                  {
                    "ref": {
                      "input": "report"
                    },
                    "value": "sample.bracken.report"
                  },
                  {
                    "ref": {
                      "input": "read_length"
                    },
                    "value": 75
                  },
                  {
                    "ref": {
                      "input": "threshold"
                    },
                    "value": 10
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-run",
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
                              "input": "help"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "version"
                            }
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
                            "input": "db"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "input"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "output"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "report"
                          }
                        },
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "not",
                              "arg": {
                                "op": "emitted",
                                "ref": {
                                  "input": "level"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "level"
                              },
                              "value": "S"
                            }
                          ]
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/bracken",
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/src/est_abundance.py",
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/source-controls-01/result.json",
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/report-controls-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/bracken",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/src/est_abundance.py",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/source-controls-01/result.json",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/report-controls-01/result.json"
            ]
          },
          {
            "key": "genus",
            "label": "Estimate genus abundance",
            "doc": "Use the same input/model but redistribute to genus rank; the resulting table cannot be combined with a species table.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "db"
              },
              {
                "input": "input"
              },
              {
                "input": "output"
              },
              {
                "input": "report"
              },
              {
                "input": "read_length"
              },
              {
                "input": "level"
              }
            ],
            "common": [
              {
                "input": "db"
              },
              {
                "input": "input"
              },
              {
                "input": "output"
              },
              {
                "input": "report"
              },
              {
                "input": "read_length"
              },
              {
                "input": "level"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the same input/model but redistribute to genus rank; the resulting table cannot be combined with a species table.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "db"
                    },
                    "value": "/data/bracken-db"
                  },
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "sample.report"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "genus.bracken"
                  },
                  {
                    "ref": {
                      "input": "report"
                    },
                    "value": "genus.report"
                  },
                  {
                    "ref": {
                      "input": "read_length"
                    },
                    "value": 75
                  },
                  {
                    "ref": {
                      "input": "level"
                    },
                    "value": "G"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-genus",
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
                              "input": "help"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "version"
                            }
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
                            "input": "db"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "input"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "output"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "level"
                          },
                          "value": "G"
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/bracken",
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/src/est_abundance.py",
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/source-controls-01/result.json",
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/report-controls-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/bracken",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/src/est_abundance.py",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/source-controls-01/result.json",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/report-controls-01/result.json"
            ]
          },
          {
            "key": "derived-report",
            "label": "Use the derived report location",
            "doc": "The input parent must be writable. The report is generated beside the input even if output is placed elsewhere.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "db"
              },
              {
                "input": "input"
              },
              {
                "input": "output"
              },
              {
                "input": "read_length"
              }
            ],
            "common": [
              {
                "input": "db"
              },
              {
                "input": "input"
              },
              {
                "input": "output"
              },
              {
                "input": "read_length"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The input parent must be writable. The report is generated beside the input even if output is placed elsewhere.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "db"
                    },
                    "value": "/data/bracken-db"
                  },
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "sample.report"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "sample.bracken"
                  },
                  {
                    "ref": {
                      "input": "read_length"
                    },
                    "value": 75
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-derived-report",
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
                              "input": "help"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "version"
                            }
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
                            "input": "db"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "input"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "output"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "report"
                            }
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/bracken",
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/src/est_abundance.py",
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/source-controls-01/result.json",
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/report-controls-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/bracken",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/src/est_abundance.py",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/source-controls-01/result.json",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/report-controls-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Standard output is captured as capture.stdout; its content depends on the selected task and result cards.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/bracken",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/src/est_abundance.py",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/source-controls-01/result.json",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/report-controls-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Keep native stderr and exit status. Some released scripts return zero despite missing outputs or child failures; inspect diagnostics and products.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/bracken",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/src/est_abundance.py",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/source-controls-01/result.json",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/report-controls-01/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Results and side effects",
            "doc": "Write the seven-column abundance table to output and always write a re-estimated Kraken report. Unless report is set, derive its name beside the input: sample.report at S becomes sample_bracken_species.report. Main-table counts truncate estimates to integers; its fractions divide those integers by the integer obtained after summing all untruncated target estimates. The companion report uses untruncated counts for percentages and omits U. Logs go to stdout. Missing database/distribution/input may return zero without products. A report write failure can leave a previously written abundance table. CWL exports matching named products through result_files; inspect its declared suffixes and retrieval limits.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/bracken",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/src/est_abundance.py",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/source-controls-01/result.json",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/report-controls-01/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "partial",
          "basis": "Rules cover declared presence, selected exclusivity and numeric bounds. Paths, native runtime mounts, paired record/file consistency, reference identities, rank content, sample-name uniqueness, cross-field numeric relationships and remote availability still require independent checking."
        }
      },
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
      "id": "#est-abundance",
      "class": "CommandLineTool",
      "label": "Estimate from an explicit distribution",
      "doc": "Call the Python estimator directly when the distribution table is already selected. Native arguments use paths safely without the Bracken Bash wrapper path splitting. These forms use the published taf-bracken launcher in explicit command mode. CWL File/Directory resources are staged; expose both staging paths and resolved sources to the runtime with a shared same-path bind. Text database and output paths are not staged. Leave input and output locations distinct. Tests use tiny fixtures in the fixed linux/arm64 image with no network; production databases, amd64, other backends, GUI and scientific accuracy are not validated.",
      "baseCommand": [
        "taf-bracken",
        "est_abundance.py"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "-h"
          },
          "doc": "Purpose: Print the native help text and exit.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable -h.",
          "taffish:cli": {
            "origin": "local",
            "short": "-h",
            "long": "--help"
          }
        },
        {
          "id": "input",
          "label": "Kraken report",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "-i",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Provide the taxonomic counts to redistribute.\nValue: A Kraken report with numeric counts, rank, taxid and an indented name: the usual six columns or the eight-column report with two minimizer counts before rank/taxid are accepted. Per-read C/U and MPA layouts are not accepted.\nIf omitted: Required for estimation. Accepted alternate spellings: --input.\nConditions: The report and distribution must use the same reference taxonomy.\nExample: Use \"sample.report\" in the typed example for this entry.",
          "taffish:cli": {
            "origin": "local",
            "short": "-i",
            "long": "--input"
          }
        },
        {
          "id": "distribution",
          "label": "Read-assignment distribution",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 11,
            "prefix": "-k",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the Bracken model directly, without a database-directory wrapper.\nValue: A database<length>mers.kmer_distrib table produced for the same database and read length.\nIf omitted: Required. Accepted alternate spellings: --kmer_distr.\nConditions: This is the distribution table, not the intermediate per-reference read-count table.\nExample: Use \"database75mers.kmer_distrib\" in the typed example for this entry.",
          "taffish:cli": {
            "origin": "local",
            "short": "-k",
            "long": "--kmer_distr"
          }
        },
        {
          "id": "output",
          "label": "Abundance table",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 12,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write taxon names, taxids, ranks, Kraken counts, added reads, estimated reads and fractions.\nValue: A writable output filename. It is a string, not an existing input File.\nIf omitted: Required for estimation. Accepted alternate spellings: --output.\nConditions: The parent directory must exist. Existing output can be replaced; choose a destination distinct from all inputs and other outputs.\nExample: Use \"sample.bracken\" in the typed example for this entry.",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--output"
          }
        },
        {
          "id": "report",
          "label": "Re-estimated Kraken report",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 13,
            "prefix": "--out-report",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose where the companion taxonomic report is written.\nValue: A writable output filename. It is a string, not an existing input File.\nIf omitted: Write beside the input report: remove its final extension, append _bracken_<rank-name>, then restore the extension; S uses species, G uses genuses, S1 stays S1.\nConditions: The parent directory must exist. Existing output can be replaced; choose a destination distinct from all inputs and other outputs. Set this explicitly when CWL input staging is read-only. The result omits the unclassified U row.\nExample: Use \"sample.bracken.report\" in the typed example for this entry.",
          "taffish:cli": {
            "origin": "local",
            "long": "--out-report"
          }
        },
        {
          "id": "level",
          "label": "Estimation rank",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "-l",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Redistribute reads to the requested taxonomic level.\nValue: A rank code D, P, C, O, F, G or S; a numerical suffix such as S1 selects a descendant level. The parser additionally recognizes K, which is not covered by the data checks. It parses R but skips ordinary root rows; the tested root-rank task fails to produce estimates.\nIf omitted: Use S (species). Accepted alternate spellings: --level.\nConditions: The target rank must occur in the report and taxonomy. Fractions are not a proportion of all original reads.\nExample: Use \"S\" in the typed example for this entry.",
          "taffish:cli": {
            "origin": "local",
            "short": "-l",
            "long": "--level"
          }
        },
        {
          "id": "threshold",
          "label": "Minimum existing taxon count",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "-t"
          },
          "doc": "Purpose: Exclude target taxa with too few reads before re-estimation.\nValue: An integer threshold on the report clade count used by this release.\nIf omitted: Use 10; the Bash -h text incorrectly says 0. Accepted alternate spellings: --thresh, --threshold.\nConditions: Zero also permits explicitly represented zero-count target taxa; an all-zero estimation can still fail. This is not a minimum on the final estimated read count.\nExample: Use 10 in the typed example for this entry.",
          "taffish:cli": {
            "origin": "local",
            "short": "-t",
            "long": "--thresh"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Standard output is captured as capture.stdout; its content depends on the selected task and result cards.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "result_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Collected named products",
          "doc": "Collect matching files in the CWL working directory or one immediate non-hidden subdirectory. Examples use these suffixes. External, hidden, deeper or differently suffixed products need a persistent mounted destination or separate retrieval. Read the result card for file meanings.",
          "outputBinding": {
            "glob": [
              "*.bracken",
              "*/*.bracken",
              "*.report",
              "*/*.report",
              "*.tsv",
              "*/*.tsv"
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
          "doc": "Standard output is captured as capture.stdout; its content depends on the selected task and result cards."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Keep native stderr and exit status. Some released scripts return zero despite missing outputs or child failures; inspect diagnostics and products."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "CWL collects matching, non-hidden outputs in its working directory and one immediate non-hidden subdirectory. Nested, external, hidden or differently suffixed results require separate retrieval. Standard error is in the runner log."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/src/est_abundance.py"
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
                "input": "help"
              },
              {
                "input": "input"
              },
              {
                "input": "distribution"
              },
              {
                "input": "output"
              },
              {
                "input": "report"
              },
              {
                "input": "level"
              },
              {
                "input": "threshold"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "required-data",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "input"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "distribution"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "output"
                  }
                }
              ]
            },
            "doc": "Supply the data and destinations required by this native operation.",
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/src/est_abundance.py",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/source-controls-01/result.json",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/report-controls-01/result.json"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "emitted",
                "ref": {
                  "input": "help"
                }
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read help",
            "doc": "Print the native help text and exit. No dataset is needed.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "help"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the native help text and exit. No dataset is needed.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-help",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "help"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/src/est_abundance.py",
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/source-controls-01/result.json",
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/report-controls-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/src/est_abundance.py",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/source-controls-01/result.json",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/report-controls-01/result.json"
            ]
          },
          {
            "key": "run",
            "label": "Estimate from matching report and model",
            "doc": "Prepare a six-column or supported eight-column Kraken report and the corresponding Bracken distribution. Write both products to explicit writable locations.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "distribution"
              },
              {
                "input": "output"
              },
              {
                "input": "report"
              },
              {
                "input": "level"
              },
              {
                "input": "threshold"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "distribution"
              },
              {
                "input": "output"
              },
              {
                "input": "report"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare a six-column or supported eight-column Kraken report and the corresponding Bracken distribution. Write both products to explicit writable locations.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "sample.report"
                    }
                  },
                  {
                    "ref": {
                      "input": "distribution"
                    },
                    "value": {
                      "class": "File",
                      "location": "database75mers.kmer_distrib"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "sample.bracken"
                  },
                  {
                    "ref": {
                      "input": "report"
                    },
                    "value": "sample.bracken.report"
                  }
                ]
              },
              {
                "key": "option-level",
                "doc": "Use Estimation rank with the required resources for this task; follow its conditions.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "sample.report"
                    }
                  },
                  {
                    "ref": {
                      "input": "distribution"
                    },
                    "value": {
                      "class": "File",
                      "location": "database75mers.kmer_distrib"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "sample.bracken"
                  },
                  {
                    "ref": {
                      "input": "report"
                    },
                    "value": "sample.bracken.report"
                  },
                  {
                    "ref": {
                      "input": "level"
                    },
                    "value": "S"
                  }
                ]
              },
              {
                "key": "option-threshold",
                "doc": "Use Minimum existing taxon count with the required resources for this task; follow its conditions.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "sample.report"
                    }
                  },
                  {
                    "ref": {
                      "input": "distribution"
                    },
                    "value": {
                      "class": "File",
                      "location": "database75mers.kmer_distrib"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "sample.bracken"
                  },
                  {
                    "ref": {
                      "input": "report"
                    },
                    "value": "sample.bracken.report"
                  },
                  {
                    "ref": {
                      "input": "threshold"
                    },
                    "value": 10
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-run",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "input"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "distribution"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "output"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "report"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/src/est_abundance.py",
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/source-controls-01/result.json",
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/report-controls-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/src/est_abundance.py",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/source-controls-01/result.json",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/report-controls-01/result.json"
            ]
          },
          {
            "key": "derived-report",
            "label": "Write report beside its input",
            "doc": "Require a writable input parent; sample.report at species rank creates sample_bracken_species.report.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "distribution"
              },
              {
                "input": "output"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "distribution"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Require a writable input parent; sample.report at species rank creates sample_bracken_species.report.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "sample.report"
                    }
                  },
                  {
                    "ref": {
                      "input": "distribution"
                    },
                    "value": {
                      "class": "File",
                      "location": "database75mers.kmer_distrib"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "sample.bracken"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-derived-report",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "input"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "distribution"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "output"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "report"
                            }
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/src/est_abundance.py",
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/source-controls-01/result.json",
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/report-controls-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/src/est_abundance.py",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/source-controls-01/result.json",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/report-controls-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Standard output is captured as capture.stdout; its content depends on the selected task and result cards.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/src/est_abundance.py",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/source-controls-01/result.json",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/report-controls-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Keep native stderr and exit status. Some released scripts return zero despite missing outputs or child failures; inspect diagnostics and products.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/src/est_abundance.py",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/source-controls-01/result.json",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/report-controls-01/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Results and side effects",
            "doc": "Write the abundance table to output and the re-estimated Kraken report to report or the input-derived _bracken_<rank-name> location. The same integer/untruncated fraction distinctions as bracken apply. Both outputs are written as files; progress remains on stdout. CWL exports matching named products through result_files; inspect its declared suffixes and retrieval limits.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/src/est_abundance.py",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/source-controls-01/result.json",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/independent-full/report-controls-01/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "partial",
          "basis": "Rules cover declared presence, selected exclusivity and numeric bounds. Paths, native runtime mounts, paired record/file consistency, reference identities, rank content, sample-name uniqueness, cross-field numeric relationships and remote availability still require independent checking."
        }
      },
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
      "id": "#bracken-build",
      "class": "CommandLineTool",
      "label": "Prepare Bracken read distributions",
      "doc": "Modify an existing, uncleaned Kraken database for a specific read length. The native version banner remains 3.0.1. Absolute database paths avoid a known relative symlink target issue when database.kraken.tsv is reused. These forms use the published taf-bracken launcher in explicit command mode. CWL File/Directory resources are staged; expose both staging paths and resolved sources to the runtime with a shared same-path bind. Text database and output paths are not staged. Leave input and output locations distinct. Tests use tiny fixtures in the fixed linux/arm64 image with no network; production databases, amd64, other backends, GUI and scientific accuracy are not validated.",
      "baseCommand": [
        "taf-bracken",
        "bracken-build"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "-h"
          },
          "doc": "Purpose: Print the native help text and exit.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable -h.",
          "taffish:cli": {
            "origin": "local",
            "short": "-h"
          }
        },
        {
          "id": "version",
          "label": "Read version",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "-v"
          },
          "doc": "Purpose: Print the native version text and exit.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable -v.",
          "taffish:cli": {
            "origin": "local",
            "short": "-v"
          }
        },
        {
          "id": "db",
          "label": "Existing Kraken database",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 10,
            "prefix": "-d",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Add read-length-specific Bracken distributions to an existing reference database.\nValue: A writable database containing library FASTA files, taxonomy/nodes.dmp, seqid2taxid.map and the matching Kraken index.\nIf omitted: Required.\nConditions: This text path is not staged by CWL. Mount the directory at the same absolute path in the runtime; writable tasks modify that directory. The native Bash wrapper expands paths without quoting: use paths without whitespace or shell glob characters, including resolved CWL staging paths. First-time reference discovery only includes *.fna, *.fa and *.fasta (case-sensitive); it skips .faa and compressed files. Protein-database support was not verified. A cleaned three-file Kraken2 database is insufficient. Existing nonempty database.kraken is reused; a database.kraken.tsv may be symlinked.\nExample: Use \"/data/kraken-db\" in the typed example for this entry.",
          "taffish:cli": {
            "origin": "local",
            "short": "-d"
          }
        },
        {
          "id": "threads",
          "label": "Classification workers",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "-t"
          },
          "doc": "Purpose: Set threads for Kraken classification and kmer2read_distr.\nValue: A positive integer no larger than processors visible to the runtime.\nIf omitted: Use 1.\nConditions: The downstream kmer2read_distr rejects a count above its processor count.\nExample: Use 1 in the typed example for this entry.",
          "taffish:cli": {
            "origin": "local",
            "short": "-t"
          }
        },
        {
          "id": "kmer_length",
          "label": "Database k-mer length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "-k"
          },
          "doc": "Purpose: Use the same k-mer span as the existing Kraken database.\nValue: An integer greater than 1, in nucleotide bases matching that database; protein models were not verified.\nIf omitted: Use 35.\nConditions: It must match the database build parameters and not exceed the modeled read length. The standalone helper has a different default.\nExample: Use 21 in the typed example for this entry.",
          "taffish:cli": {
            "origin": "local",
            "short": "-k"
          }
        },
        {
          "id": "read_length",
          "label": "Modeled read length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "-l"
          },
          "doc": "Purpose: Generate distributions for windows of the specified length.\nValue: An integer greater than 1.\nIf omitted: Use 100.\nConditions: Provide a length at least as large as the k-mer length. Rerunning another length creates differently named distribution files.\nExample: Use 75 in the typed example for this entry.",
          "taffish:cli": {
            "origin": "local",
            "short": "-l"
          }
        },
        {
          "id": "installation",
          "label": "External Kraken installation",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "-x",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select a directory containing the chosen Kraken executable.\nValue: An existing runtime-visible directory; the script appends a slash as needed.\nIf omitted: Find the chosen executable on PATH.\nConditions: This text path is not staged by CWL. Mount the directory at the same absolute path in the runtime; writable tasks modify that directory. The native Bash wrapper expands paths without quoting: use paths without whitespace or shell glob characters, including resolved CWL staging paths. External executables must run inside this container; no external installation was tested.\nExample: Use \"/opt/kraken2/bin\" in the typed example for this entry.",
          "taffish:cli": {
            "origin": "local",
            "short": "-x"
          }
        },
        {
          "id": "kind",
          "label": "Kraken implementation",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "-y",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the classifier used to build database.kraken.\nValue: kraken2, kraken, or krakenuniq.\nIf omitted: Use kraken2.\nConditions: Only kraken2 is bundled. Kraken 1 and KrakenUniq need compatible external executables and databases.\nExample: Use \"kraken2\" in the typed example for this entry.",
          "taffish:cli": {
            "origin": "local",
            "short": "-y"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Standard output is captured as capture.stdout; its content depends on the selected task and result cards.",
          "outputBinding": {
            "glob": "capture.stdout"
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
          "doc": "Standard output is captured as capture.stdout; its content depends on the selected task and result cards."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Keep native stderr and exit status. Some released scripts return zero despite missing outputs or child failures; inspect diagnostics and products."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "CWL only captures stdout. Named outputs and changes to mounted databases must be retrieved separately; no wildcard collection claims these as complete."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/bracken-build"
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
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "db"
              },
              {
                "input": "threads"
              },
              {
                "input": "kmer_length"
              },
              {
                "input": "read_length"
              },
              {
                "input": "installation"
              },
              {
                "input": "kind"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "required-data",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "db"
              }
            },
            "doc": "Supply the data and destinations required by this native operation.",
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/bracken-build",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/kraken2/share/doc/kraken2/docs/MANUAL.markdown"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "help"
                    }
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "version"
                    }
                  }
                }
              ]
            }
          },
          {
            "key": "threads-range",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "threads"
              },
              "value": 1
            },
            "doc": "Use the source-supported numeric range for threads.",
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/bracken-build",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/kraken2/share/doc/kraken2/docs/MANUAL.markdown"
            ],
            "when": {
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
                          "input": "help"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "version"
                        }
                      }
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "threads"
                  }
                }
              ]
            }
          },
          {
            "key": "kmer_length-range",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "kmer_length"
              },
              "value": 2
            },
            "doc": "Use the source-supported numeric range for kmer_length.",
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/bracken-build",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/kraken2/share/doc/kraken2/docs/MANUAL.markdown"
            ],
            "when": {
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
                          "input": "help"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "version"
                        }
                      }
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "kmer_length"
                  }
                }
              ]
            }
          },
          {
            "key": "read_length-range",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "read_length"
              },
              "value": 2
            },
            "doc": "Use the source-supported numeric range for read_length.",
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/bracken-build",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/kraken2/share/doc/kraken2/docs/MANUAL.markdown"
            ],
            "when": {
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
                          "input": "help"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "version"
                        }
                      }
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "read_length"
                  }
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read help",
            "doc": "Print the native help text and exit. No dataset is needed.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "help"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the native help text and exit. No dataset is needed.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-help",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "help"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/bracken-build",
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/kraken2/share/doc/kraken2/docs/MANUAL.markdown"
                ]
              },
              {
                "key": "single-query-report",
                "severity": "error",
                "assert": {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "version"
                    }
                  }
                },
                "doc": "For this usage, select -h alone; omit -v. To request another report, select its corresponding usage.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/bracken-build",
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/kraken2/share/doc/kraken2/docs/MANUAL.markdown"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/bracken-build",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/kraken2/share/doc/kraken2/docs/MANUAL.markdown"
            ]
          },
          {
            "key": "version",
            "label": "Read version",
            "doc": "Print the native version text and exit. No dataset is needed.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "version"
              }
            ],
            "common": [
              {
                "input": "version"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the native version text and exit. No dataset is needed.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "version"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-version",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "version"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/bracken-build",
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/kraken2/share/doc/kraken2/docs/MANUAL.markdown"
                ]
              },
              {
                "key": "single-query-report",
                "severity": "error",
                "assert": {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "help"
                    }
                  }
                },
                "doc": "For this usage, select -v alone; omit -h. To request another report, select its corresponding usage.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/bracken-build",
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/kraken2/share/doc/kraken2/docs/MANUAL.markdown"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/bracken-build",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/kraken2/share/doc/kraken2/docs/MANUAL.markdown"
            ]
          },
          {
            "key": "run",
            "label": "Build a Kraken2 read-length model",
            "doc": "Prepare an indexed database retaining its reference FASTA library, taxonomy and seqid map. Match the database k-mer length and keep reads at least that long.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "db"
              },
              {
                "input": "kmer_length"
              },
              {
                "input": "read_length"
              },
              {
                "input": "threads"
              },
              {
                "input": "kind"
              }
            ],
            "common": [
              {
                "input": "db"
              },
              {
                "input": "kmer_length"
              },
              {
                "input": "read_length"
              },
              {
                "input": "threads"
              },
              {
                "input": "kind"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare an indexed database retaining its reference FASTA library, taxonomy and seqid map. Match the database k-mer length and keep reads at least that long.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "db"
                    },
                    "value": "/data/kraken-db"
                  },
                  {
                    "ref": {
                      "input": "kmer_length"
                    },
                    "value": 21
                  },
                  {
                    "ref": {
                      "input": "read_length"
                    },
                    "value": 75
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "kind"
                    },
                    "value": "kraken2"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-run",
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
                              "input": "help"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "version"
                            }
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "db"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/bracken-build",
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/kraken2/share/doc/kraken2/docs/MANUAL.markdown"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/bracken-build",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/kraken2/share/doc/kraken2/docs/MANUAL.markdown"
            ]
          },
          {
            "key": "reuse",
            "label": "Recalculate from cached reference classifications",
            "doc": "Use a database containing a verified current nonempty database.kraken; native code skips reclassification and regenerates the selected length model.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "db"
              },
              {
                "input": "kmer_length"
              },
              {
                "input": "read_length"
              },
              {
                "input": "threads"
              },
              {
                "input": "kind"
              }
            ],
            "common": [
              {
                "input": "db"
              },
              {
                "input": "kmer_length"
              },
              {
                "input": "read_length"
              },
              {
                "input": "threads"
              },
              {
                "input": "kind"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a database containing a verified current nonempty database.kraken; native code skips reclassification and regenerates the selected length model.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "db"
                    },
                    "value": "/data/kraken-db"
                  },
                  {
                    "ref": {
                      "input": "kmer_length"
                    },
                    "value": 21
                  },
                  {
                    "ref": {
                      "input": "read_length"
                    },
                    "value": 100
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "kind"
                    },
                    "value": "kraken2"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-reuse",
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
                              "input": "help"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "version"
                            }
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "db"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/bracken-build",
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/kraken2/share/doc/kraken2/docs/MANUAL.markdown"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/bracken-build",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/kraken2/share/doc/kraken2/docs/MANUAL.markdown"
            ]
          },
          {
            "key": "external",
            "label": "Use an external compatible Kraken installation",
            "doc": "Provide an external Kraken 1 executable directory and matching complete database inside the runtime. This mode was bound and compiled but not run; only Kraken2 is bundled.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "db"
              },
              {
                "input": "installation"
              },
              {
                "input": "kind"
              },
              {
                "input": "read_length"
              },
              {
                "input": "kmer_length"
              }
            ],
            "common": [
              {
                "input": "db"
              },
              {
                "input": "installation"
              },
              {
                "input": "kind"
              },
              {
                "input": "read_length"
              },
              {
                "input": "kmer_length"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide an external Kraken 1 executable directory and matching complete database inside the runtime. This mode was bound and compiled but not run; only Kraken2 is bundled.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "db"
                    },
                    "value": "/data/kraken1-db"
                  },
                  {
                    "ref": {
                      "input": "installation"
                    },
                    "value": "/data/kraken1/bin"
                  },
                  {
                    "ref": {
                      "input": "kind"
                    },
                    "value": "kraken"
                  },
                  {
                    "ref": {
                      "input": "read_length"
                    },
                    "value": 100
                  },
                  {
                    "ref": {
                      "input": "kmer_length"
                    },
                    "value": 31
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-external",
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
                              "input": "help"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "version"
                            }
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
                            "input": "db"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "installation"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "kind"
                          },
                          "value": "kraken"
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/bracken-build",
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/kraken2/share/doc/kraken2/docs/MANUAL.markdown"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/bracken-build",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/kraken2/share/doc/kraken2/docs/MANUAL.markdown"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Standard output is captured as capture.stdout; its content depends on the selected task and result cards.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/bracken-build",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/kraken2/share/doc/kraken2/docs/MANUAL.markdown"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Keep native stderr and exit status. Some released scripts return zero despite missing outputs or child failures; inspect diagnostics and products.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/bracken-build",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/kraken2/share/doc/kraken2/docs/MANUAL.markdown"
            ]
          },
          {
            "key": "products",
            "label": "Results and side effects",
            "doc": "Create or reuse database.kraken in db, then write database<read_length>mers.kraken and database<read_length>mers.kmer_distrib there. A nonempty cached database.kraken is reused without comparing reference-library freshness. Existing same-length files can be replaced. Do not clean the library/taxonomy/map before building this distribution.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/bracken-build",
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/kraken2/share/doc/kraken2/docs/MANUAL.markdown"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "partial",
          "basis": "Rules cover declared presence, selected exclusivity and numeric bounds. Paths, native runtime mounts, paired record/file consistency, reference identities, rank content, sample-name uniqueness, cross-field numeric relationships and remote availability still require independent checking."
        }
      },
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
      "id": "#kmer2read-distr",
      "class": "CommandLineTool",
      "label": "Count simulated reference reads",
      "doc": "Use the intermediate helper directly. Prefer --help: the short -h declaration incorrectly expects a value. Direct defaults are k=31, read length=100, threads=1. These forms use the published taf-bracken launcher in explicit command mode. CWL File/Directory resources are staged; expose both staging paths and resolved sources to the runtime with a shared same-path bind. Text database and output paths are not staged. Leave input and output locations distinct. Tests use tiny fixtures in the fixed linux/arm64 image with no network; production databases, amd64, other backends, GUI and scientific accuracy are not validated.",
      "baseCommand": [
        "taf-bracken",
        "kmer2read_distr"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Print the native help text and exit.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help"
          }
        },
        {
          "id": "seqid_map",
          "label": "Sequence-to-taxon map",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--seqid2taxid",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Associate reference sequence IDs with taxonomic IDs.\nValue: Tab-separated seqid2taxid.map from the matching Kraken build.\nIf omitted: Required. Accepted alternate spellings: -a.\nConditions: Sequence IDs must match the reference-classification input.\nExample: Use \"seqid2taxid.map\" in the typed example for this entry.",
          "taffish:cli": {
            "origin": "local",
            "long": "--seqid2taxid",
            "short": "-a"
          }
        },
        {
          "id": "taxonomy",
          "label": "Taxonomy directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 11,
            "prefix": "--taxonomy",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load the taxonomy tree used to redistribute read-length windows.\nValue: An existing directory containing nodes.dmp.\nIf omitted: Required. Accepted alternate spellings: -b.\nConditions: This option takes the directory, not nodes.dmp itself.\nExample: Use \"taxonomy\" in the typed example for this entry.",
          "taffish:cli": {
            "origin": "local",
            "long": "--taxonomy",
            "short": "-b"
          }
        },
        {
          "id": "kraken",
          "label": "Reference classifications",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 12,
            "prefix": "--kraken",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Provide classifications of every reference library sequence.\nValue: A database.kraken file generated by classifying the reference library against its own database.\nIf omitted: Required. Accepted alternate spellings: -c.\nConditions: This is not a sample Kraken report. Sequence identities must match seqid2taxid.map.\nExample: Use \"database.kraken\" in the typed example for this entry.",
          "taffish:cli": {
            "origin": "local",
            "long": "--kraken",
            "short": "-c"
          }
        },
        {
          "id": "output",
          "label": "Intermediate read counts",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 13,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write per-reference simulated read assignments for generate_kmer_distribution.py.\nValue: A writable output filename. It is a string, not an existing input File.\nIf omitted: Required. Accepted alternate spellings: -o.\nConditions: The parent directory must exist. Existing output can be replaced; choose a destination distinct from all inputs and other outputs. The output is not the final .kmer_distrib probability table.\nExample: Use \"database75mers.kraken\" in the typed example for this entry.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output",
            "short": "-o"
          }
        },
        {
          "id": "threads",
          "label": "Window-counting workers",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--threads"
          },
          "doc": "Purpose: Set parallel workers for evaluating reference read windows.\nValue: A positive integer no larger than visible processors.\nIf omitted: Use 1. Accepted alternate spellings: -t.\nConditions: The program rejects zero and counts above omp_get_num_procs().\nExample: Use 1 in the typed example for this entry.",
          "taffish:cli": {
            "origin": "local",
            "long": "--threads",
            "short": "-t"
          }
        },
        {
          "id": "kmer_length",
          "label": "Database k-mer length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--kmerlen"
          },
          "doc": "Purpose: Interpret reference classifications using their original k-mer span.\nValue: An integer greater than 1.\nIf omitted: Use 31; bracken-build instead passes its default 35. Accepted alternate spellings: -k.\nConditions: Match the database and keep the modeled read length at least this large.\nExample: Use 21 in the typed example for this entry.",
          "taffish:cli": {
            "origin": "local",
            "long": "--kmerlen",
            "short": "-k"
          }
        },
        {
          "id": "read_length",
          "label": "Simulated read length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "--readlen"
          },
          "doc": "Purpose: Count classification outcomes for windows of this length.\nValue: An integer greater than 1.\nIf omitted: Use 100. Accepted alternate spellings: -l.\nConditions: The source rejects 1 despite its error message saying >= 1.\nExample: Use 75 in the typed example for this entry.",
          "taffish:cli": {
            "origin": "local",
            "long": "--readlen",
            "short": "-l"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Standard output is captured as capture.stdout; its content depends on the selected task and result cards.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "result_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Collected named products",
          "doc": "Collect matching files in the CWL working directory or one immediate non-hidden subdirectory. Examples use these suffixes. External, hidden, deeper or differently suffixed products need a persistent mounted destination or separate retrieval. Read the result card for file meanings.",
          "outputBinding": {
            "glob": [
              "*.kraken",
              "*/*.kraken",
              "*.tsv",
              "*/*.tsv"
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
          "doc": "Standard output is captured as capture.stdout; its content depends on the selected task and result cards."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Keep native stderr and exit status. Some released scripts return zero despite missing outputs or child failures; inspect diagnostics and products."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "CWL collects matching, non-hidden outputs in its working directory and one immediate non-hidden subdirectory. Nested, external, hidden or differently suffixed results require separate retrieval. Standard error is in the runner log."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/upstream/src/kmer2read_distr.cpp"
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
                "input": "help"
              },
              {
                "input": "seqid_map"
              },
              {
                "input": "taxonomy"
              },
              {
                "input": "kraken"
              },
              {
                "input": "output"
              },
              {
                "input": "threads"
              },
              {
                "input": "kmer_length"
              },
              {
                "input": "read_length"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "required-data",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "seqid_map"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "taxonomy"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "kraken"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "output"
                  }
                }
              ]
            },
            "doc": "Supply the data and destinations required by this native operation.",
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/upstream/src/kmer2read_distr.cpp"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "emitted",
                "ref": {
                  "input": "help"
                }
              }
            }
          },
          {
            "key": "threads-range",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "threads"
              },
              "value": 1
            },
            "doc": "Use the source-supported numeric range for threads.",
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/upstream/src/kmer2read_distr.cpp"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "help"
                    }
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "threads"
                  }
                }
              ]
            }
          },
          {
            "key": "kmer_length-range",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "kmer_length"
              },
              "value": 2
            },
            "doc": "Use the source-supported numeric range for kmer_length.",
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/upstream/src/kmer2read_distr.cpp"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "help"
                    }
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "kmer_length"
                  }
                }
              ]
            }
          },
          {
            "key": "read_length-range",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "read_length"
              },
              "value": 2
            },
            "doc": "Use the source-supported numeric range for read_length.",
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/upstream/src/kmer2read_distr.cpp"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "help"
                    }
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "read_length"
                  }
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read help",
            "doc": "Print the native help text and exit. No dataset is needed.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "help"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the native help text and exit. No dataset is needed.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-help",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "help"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/upstream/src/kmer2read_distr.cpp"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/upstream/src/kmer2read_distr.cpp"
            ]
          },
          {
            "key": "run",
            "label": "Count read windows over references",
            "doc": "Use classifications of the actual reference library and its matching taxonomy/map; match the k-mer length used for that classification.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "seqid_map"
              },
              {
                "input": "taxonomy"
              },
              {
                "input": "kraken"
              },
              {
                "input": "output"
              },
              {
                "input": "kmer_length"
              },
              {
                "input": "read_length"
              },
              {
                "input": "threads"
              }
            ],
            "common": [
              {
                "input": "seqid_map"
              },
              {
                "input": "taxonomy"
              },
              {
                "input": "kraken"
              },
              {
                "input": "output"
              },
              {
                "input": "kmer_length"
              },
              {
                "input": "read_length"
              },
              {
                "input": "threads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use classifications of the actual reference library and its matching taxonomy/map; match the k-mer length used for that classification.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "seqid_map"
                    },
                    "value": {
                      "class": "File",
                      "location": "seqid2taxid.map"
                    }
                  },
                  {
                    "ref": {
                      "input": "taxonomy"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "taxonomy"
                    }
                  },
                  {
                    "ref": {
                      "input": "kraken"
                    },
                    "value": {
                      "class": "File",
                      "location": "database.kraken"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "database75mers.kraken"
                  },
                  {
                    "ref": {
                      "input": "kmer_length"
                    },
                    "value": 21
                  },
                  {
                    "ref": {
                      "input": "read_length"
                    },
                    "value": 75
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
                "key": "select-run",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "seqid_map"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "taxonomy"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "kraken"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "output"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/upstream/src/kmer2read_distr.cpp"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/upstream/src/kmer2read_distr.cpp"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Standard output is captured as capture.stdout; its content depends on the selected task and result cards.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/upstream/src/kmer2read_distr.cpp"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Keep native stderr and exit status. Some released scripts return zero despite missing outputs or child failures; inspect diagnostics and products.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/upstream/src/kmer2read_distr.cpp"
            ]
          },
          {
            "key": "products",
            "label": "Results and side effects",
            "doc": "Write four-column per-reference read-window assignments to output. This intermediate feeds generate_kmer_distribution.py, not est_abundance.py. Source classifications, taxonomy and map must agree. CWL exports matching named products through result_files; inspect its declared suffixes and retrieval limits.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/upstream/src/kmer2read_distr.cpp"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "partial",
          "basis": "Rules cover declared presence, selected exclusivity and numeric bounds. Paths, native runtime mounts, paired record/file consistency, reference identities, rank content, sample-name uniqueness, cross-field numeric relationships and remote availability still require independent checking."
        }
      },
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
      "id": "#generate-distribution",
      "class": "CommandLineTool",
      "label": "Aggregate read-assignment counts",
      "doc": "Convert the four-column Bracken intermediate into the final distribution model. It is not a general Kraken sample-output converter. These forms use the published taf-bracken launcher in explicit command mode. CWL File/Directory resources are staged; expose both staging paths and resolved sources to the runtime with a shared same-path bind. Text database and output paths are not staged. Leave input and output locations distinct. Tests use tiny fixtures in the fixed linux/arm64 image with no network; production databases, amd64, other backends, GUI and scientific accuracy are not validated.",
      "baseCommand": [
        "taf-bracken",
        "generate_kmer_distribution.py"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "-h"
          },
          "doc": "Purpose: Print the native help text and exit.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable -h.",
          "taffish:cli": {
            "origin": "local",
            "short": "-h",
            "long": "--help"
          }
        },
        {
          "id": "input",
          "label": "Per-reference read counts",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "-i",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Aggregate reference read assignments into a Bracken distribution.\nValue: Tab-separated intermediate rows from kmer2read_distr: the second column is the reference taxid and the fourth contains taxid:count pairs.\nIf omitted: Required. Accepted alternate spellings: --input.\nConditions: A usual five-column Kraken sample classification file is not interchangeable; it can produce only a header with exit 0.\nExample: Use \"database75mers.kraken\" in the typed example for this entry.",
          "taffish:cli": {
            "origin": "local",
            "short": "-i",
            "long": "--input"
          }
        },
        {
          "id": "output",
          "label": "Bracken distribution table",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 11,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write mapped_taxid and genome_taxids:kmers_mapped:total_genome_kmers fields.\nValue: A writable output filename. It is a string, not an existing input File.\nIf omitted: Required. Accepted alternate spellings: --output.\nConditions: The parent directory must exist. Existing output can be replaced; choose a destination distinct from all inputs and other outputs.\nExample: Use \"database75mers.kmer_distrib\" in the typed example for this entry.",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--output"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Standard output is captured as capture.stdout; its content depends on the selected task and result cards.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "result_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Collected named products",
          "doc": "Collect matching files in the CWL working directory or one immediate non-hidden subdirectory. Examples use these suffixes. External, hidden, deeper or differently suffixed products need a persistent mounted destination or separate retrieval. Read the result card for file meanings.",
          "outputBinding": {
            "glob": [
              "*.kmer_distrib",
              "*/*.kmer_distrib",
              "*.tsv",
              "*/*.tsv"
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
          "doc": "Standard output is captured as capture.stdout; its content depends on the selected task and result cards."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Keep native stderr and exit status. Some released scripts return zero despite missing outputs or child failures; inspect diagnostics and products."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "CWL collects matching, non-hidden outputs in its working directory and one immediate non-hidden subdirectory. Nested, external, hidden or differently suffixed results require separate retrieval. Standard error is in the runner log."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/src/generate_kmer_distribution.py"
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
                "input": "help"
              },
              {
                "input": "input"
              },
              {
                "input": "output"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "required-data",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "input"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "output"
                  }
                }
              ]
            },
            "doc": "Supply the data and destinations required by this native operation.",
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/src/generate_kmer_distribution.py"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "emitted",
                "ref": {
                  "input": "help"
                }
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read help",
            "doc": "Print the native help text and exit. No dataset is needed.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "help"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the native help text and exit. No dataset is needed.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-help",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "help"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/src/generate_kmer_distribution.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/src/generate_kmer_distribution.py"
            ]
          },
          {
            "key": "run",
            "label": "Generate a read distribution",
            "doc": "Prepare kmer2read_distr output from the same database and selected read length.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "output"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare kmer2read_distr output from the same database and selected read length.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "database75mers.kraken"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "database75mers.kmer_distrib"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-run",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "input"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "output"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/src/generate_kmer_distribution.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/src/generate_kmer_distribution.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Standard output is captured as capture.stdout; its content depends on the selected task and result cards.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/src/generate_kmer_distribution.py"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Keep native stderr and exit status. Some released scripts return zero despite missing outputs or child failures; inspect diagnostics and products.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/src/generate_kmer_distribution.py"
            ]
          },
          {
            "key": "products",
            "label": "Results and side effects",
            "doc": "Write a two-column table with mapped_taxid and space-separated genome_taxid:count:total entries. Lines without suitable fourth-column pairs are skipped; zero processed genomes can still produce only the header and exit zero. CWL exports matching named products through result_files; inspect its declared suffixes and retrieval limits.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/src/generate_kmer_distribution.py"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "partial",
          "basis": "Rules cover declared presence, selected exclusivity and numeric bounds. Paths, native runtime mounts, paired record/file consistency, reference identities, rank content, sample-name uniqueness, cross-field numeric relationships and remote availability still require independent checking."
        }
      },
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
      "id": "#combine",
      "class": "CommandLineTool",
      "label": "Combine abundance tables",
      "doc": "Combine sample tables sharing one target rank and consistent taxon identities. Sample names must be unique, including when derived from basenames. These forms use the published taf-bracken launcher in explicit command mode. CWL File/Directory resources are staged; expose both staging paths and resolved sources to the runtime with a shared same-path bind. Text database and output paths are not staged. Leave input and output locations distinct. Tests use tiny fixtures in the fixed linux/arm64 image with no network; production databases, amd64, other backends, GUI and scientific accuracy are not validated.",
      "baseCommand": [
        "taf-bracken",
        "combine_bracken_outputs.py"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "-h"
          },
          "doc": "Purpose: Print the native help text and exit.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable -h.",
          "taffish:cli": {
            "origin": "local",
            "short": "-h",
            "long": "--help"
          }
        },
        {
          "id": "files",
          "label": "Per-sample abundance tables",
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
            "prefix": "--files",
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Combine matching-rank Bracken estimates across samples.\nValue: One or more seven-column Bracken tables, each with a header; array order sets output sample-column order.\nIf omitted: Required.\nConditions: All rows must share one taxonomy level and names must map consistently to taxids. Counts use new_est_reads; fractions are recalculated from integer totals. Use unique sample names.\nExample: Use [\"S1.bracken\", \"S2.bracken\"] in the typed example for this entry.",
          "taffish:cli": {
            "origin": "local",
            "long": "--files"
          }
        },
        {
          "id": "names",
          "label": "Sample column names",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--names",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the labels for count/fraction pairs.\nValue: One comma-separated name per input table, in the same order; no CSV quoting.\nIf omitted: Use each input basename, including its extension.\nConditions: Keep names unique and the count equal to the input count. Duplicate names share internal counters; too few names fail and extra names can silently create zero columns. Commas cannot occur within a name.\nExample: Use \"S1,S2\" in the typed example for this entry.",
          "taffish:cli": {
            "origin": "local",
            "long": "--names"
          }
        },
        {
          "id": "output",
          "label": "Combined abundance table",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 12,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write name, taxonomy_id, taxonomy_lvl and a _num/_frac pair for each sample.\nValue: A writable output filename. It is a string, not an existing input File.\nIf omitted: Required. Accepted alternate spellings: --output.\nConditions: The parent directory must exist. Existing output can be replaced; choose a destination distinct from all inputs and other outputs. Fractions use each sample sum of integer estimated reads, which can differ from Bracken fractions.\nExample: Use \"combined.tsv\" in the typed example for this entry.",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--output"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Standard output is captured as capture.stdout; its content depends on the selected task and result cards.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "result_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Collected named products",
          "doc": "Collect matching files in the CWL working directory or one immediate non-hidden subdirectory. Examples use these suffixes. External, hidden, deeper or differently suffixed products need a persistent mounted destination or separate retrieval. Read the result card for file meanings.",
          "outputBinding": {
            "glob": [
              "*.tsv",
              "*/*.tsv"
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
          "doc": "Standard output is captured as capture.stdout; its content depends on the selected task and result cards."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Keep native stderr and exit status. Some released scripts return zero despite missing outputs or child failures; inspect diagnostics and products."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "CWL collects matching, non-hidden outputs in its working directory and one immediate non-hidden subdirectory. Nested, external, hidden or differently suffixed results require separate retrieval. Standard error is in the runner log."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/analysis_scripts/combine_bracken_outputs.py"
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
                "input": "help"
              },
              {
                "input": "files"
              },
              {
                "input": "names"
              },
              {
                "input": "output"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "required-data",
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
                  "op": "defined",
                  "ref": {
                    "input": "output"
                  }
                }
              ]
            },
            "doc": "Supply the data and destinations required by this native operation.",
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/analysis_scripts/combine_bracken_outputs.py"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "emitted",
                "ref": {
                  "input": "help"
                }
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read help",
            "doc": "Print the native help text and exit. No dataset is needed.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "help"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the native help text and exit. No dataset is needed.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-help",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "help"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/analysis_scripts/combine_bracken_outputs.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/analysis_scripts/combine_bracken_outputs.py"
            ]
          },
          {
            "key": "run",
            "label": "Combine with explicit sample names",
            "doc": "Give same-rank abundance tables and one unique comma-free sample name per input, preserving order.",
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
                "input": "names"
              },
              {
                "input": "output"
              }
            ],
            "common": [
              {
                "input": "files"
              },
              {
                "input": "names"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give same-rank abundance tables and one unique comma-free sample name per input, preserving order.",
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
                        "location": "S1.bracken"
                      },
                      {
                        "class": "File",
                        "location": "S2.bracken"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "names"
                    },
                    "value": "S1,S2"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "combined.tsv"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-run",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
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
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "output"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "names"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/analysis_scripts/combine_bracken_outputs.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/analysis_scripts/combine_bracken_outputs.py"
            ]
          },
          {
            "key": "basenames",
            "label": "Use unique input basenames",
            "doc": "Use files with different basenames, which become sample-column labels including extensions.",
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
                "input": "output"
              }
            ],
            "common": [
              {
                "input": "files"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use files with different basenames, which become sample-column labels including extensions.",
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
                        "location": "S1.bracken"
                      },
                      {
                        "class": "File",
                        "location": "S2.bracken"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "combined.tsv"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-basenames",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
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
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "output"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "names"
                            }
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/analysis_scripts/combine_bracken_outputs.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/analysis_scripts/combine_bracken_outputs.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Standard output is captured as capture.stdout; its content depends on the selected task and result cards.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/analysis_scripts/combine_bracken_outputs.py"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Keep native stderr and exit status. Some released scripts return zero despite missing outputs or child failures; inspect diagnostics and products.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/analysis_scripts/combine_bracken_outputs.py"
            ]
          },
          {
            "key": "products",
            "label": "Results and side effects",
            "doc": "Write one combined TSV containing taxon identifiers and each sample num/frac pair. Fractions are recomputed using the sum of that sample integer new_est_reads; they can differ from the input fractions. Taxa absent from a sample receive zeros. Duplicate names corrupt grouping, too few names fail, extra names create unused zero columns; validate names/counts yourself. CWL exports matching named products through result_files; inspect its declared suffixes and retrieval limits.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bracken/3.1-r1/rev-1/source/release/opt/bracken/analysis_scripts/combine_bracken_outputs.py"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "partial",
          "basis": "Rules cover declared presence, selected exclusivity and numeric bounds. Paths, native runtime mounts, paired record/file consistency, reference identities, rank content, sample-name uniqueness, cross-field numeric relationships and remote availability still require independent checking."
        }
      },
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
