{
  "cwlVersion": "v1.2",
  "$namespaces": {
    "taffish": "https://taffish.com/ns/cwl#"
  },
  "taffish:profile": "help-v1-draft5",
  "taffish:app": {
    "name": "bam-qc-flow",
    "command": "taf-bam-qc-flow",
    "version": "0.1.0-r1",
    "repository": "https://github.com/taffish/bam-qc-flow"
  },
  "taffish:revision": 2,
  "taffish:status": "ready",
  "taffish:entryCoverage": "complete",
  "taffish:entryBasis": "The release declares one public command and no analysis subcommands. The frozen launcher dispatches its own help, version and compile controls before the analysis arguments.",
  "taffish:baseLanguage": "en",
  "class": "CommandLineTool",
  "id": "#main",
  "baseCommand": [
    "taf-bam-qc-flow"
  ],
  "label": "Check alignment quality in indexed BAM files",
  "doc": "Give a table of coordinate-sorted, indexed short-read BAMs or give one BAM and its sample ID. Choose a new output directory. Open 04_reports/multiqc_report.html for the QC report and 04_reports/flow_summary.tsv to locate each sample’s metrics. Both modes require the versioned TAFFISH wrappers for Samtools 1.23.1-r1, mosdepth 0.3.14-r1 and MultiQC 1.35-r2 on PATH. At the native launcher, a leading --help (-h) prints the packaged help, --version (-v) prints package identity, and --compile followed by analysis arguments prints generated shell. The help and version queries take no sample input. These launcher controls are documented here for manual use.",
  "inputs": [
    {
      "id": "samples",
      "type": "File?",
      "label": "Sample table",
      "doc": "Purpose: Collect QC metrics for the samples named in a tab-separated text file.\nValue: Give one TSV with a header of sample_id, bam and index in that order. Supply one or more data rows with a unique ID, a coordinate-sorted BAM path and an optional BAI or CSI path. Use ASCII letters, digits, dots, underscores and hyphens in IDs.\nIf omitted: Give one BAM and a sample ID directly.\nConditions: Keep --bam, --sample and --index out of table mode. Relative BAM and index paths are resolved from the table directory. When the index cell is empty the Flow searches beside the BAM. A CWL runner staging only the TSV will need its referenced files accessible with this layout. Choose a unique, ordinary directory name for each sample ID. Avoid the reserved directory names . and ..; the native ID check accepts them.\nExample: fixtures/samples.tsv in the sample-table / minimal-table example lists S1 and S2 with one BAM per row.",
      "inputBinding": {
        "prefix": "--samples",
        "position": 1
      },
      "taffish:cli": {
        "long": "--samples",
        "origin": "local"
      },
      "taffish:inputRole": "input-path"
    },
    {
      "id": "bam",
      "type": "File?",
      "label": "Coordinate-sorted BAM",
      "doc": "Purpose: Identify the alignment for a single sample directly.\nValue: Give one readable, coordinate-sorted short-read BAM. Relative paths are resolved from the native invocation directory.\nIf omitted: Use --samples with a prepared TSV instead.\nConditions: Supply --sample and a matching BAI or CSI. A CWL runner staging only the BAM may leave the adjacent index behind. Use --index to pass it explicitly if needed. This release accepts previously aligned BAMs and provides no CRAM conversion, sorting or indexing.\nExample: fixtures/S1.sorted.bam supplies the alignments for sample S1.",
      "inputBinding": {
        "prefix": "--bam",
        "position": 2
      },
      "taffish:cli": {
        "long": "--bam",
        "origin": "local"
      },
      "taffish:inputRole": "input-path"
    },
    {
      "id": "sample",
      "type": "string?",
      "label": "Single BAM sample ID",
      "doc": "Purpose: Give the single BAM a stable ID in result filenames and tables.\nValue: Provide one nonempty string made from ASCII letters, digits, dots, underscores or hyphens.\nIf omitted: Single-BAM mode fails. In table mode each ID comes from the sample_id column.\nConditions: Use with --bam. Each table row must have a unique ID in the same character set. Choose an ordinary directory name such as S1 for the BAM and index links. Avoid the reserved directory names . and ..; the native ID check accepts them.\nExample: S1 identifies one sample in single-bam / minimal-single.",
      "inputBinding": {
        "prefix": "--sample",
        "position": 3
      },
      "taffish:cli": {
        "long": "--sample",
        "origin": "local"
      }
    },
    {
      "id": "index",
      "type": "File?",
      "label": "Single BAM index",
      "doc": "Purpose: Choose the existing index for the single BAM, including a file held in another directory.\nValue: Give one readable matching BAI or CSI file. A relative path is measured from the native invocation directory.\nIf omitted: Search beside the BAM. For X.bam, try X.bam.bai, X.bai, X.bam.csi and X.csi in that order. If no readable index is found, the run stops.\nConditions: Use with --bam. An explicitly supplied unreadable index is an error. For table input set the optional index column in the corresponding row.\nExample: fixtures/S1.sorted.bam.bai selects the index for fixtures/S1.sorted.bam.",
      "inputBinding": {
        "prefix": "--index",
        "position": 4
      },
      "taffish:cli": {
        "long": "--index",
        "origin": "local"
      },
      "taffish:inputRole": "input-path"
    },
    {
      "id": "outdir",
      "type": "string",
      "label": "New output directory",
      "doc": "Purpose: Create a directory for the reports, per-sample metrics, logs and input records.\nValue: Give one nonempty path. The native CLI accepts a path relative to the invocation directory or an absolute path.\nIf omitted: The launcher cannot compile an analysis invocation without an output path.\nConditions: Choose a path that does not already exist. A failed run may leave partial files, so use a new path on retry. For portable CWL output collection use a relative path inside the runner output directory. Absolute native paths can be outside the runner’s permitted glob scope.\nExample: qc-single creates qc-single/04_reports/multiqc_report.html on success.",
      "inputBinding": {
        "prefix": "--outdir",
        "position": 5
      },
      "taffish:cli": {
        "long": "--outdir",
        "origin": "local",
        "short": "-o"
      },
      "taffish:inputRole": "output-path"
    },
    {
      "id": "regions_bed",
      "type": "File?",
      "label": "Target intervals",
      "doc": "Purpose: Add per-interval coverage and counts at the fixed depth thresholds 1, 10, 20 and 30.\nValue: Give one readable BED file with intervals on the BAM reference. A relative path is measured from the native invocation directory.\nIf omitted: Produce genome-wide mosdepth summaries only.\nConditions: Available in either input mode. The region pass requests mosdepth --by and the fixed thresholds. Both mosdepth calls suppress per-base depth.\nExample: fixtures/targets.bed adds target summaries under 03_results/mosdepth/regions/.",
      "inputBinding": {
        "prefix": "--regions-bed",
        "position": 6
      },
      "taffish:cli": {
        "long": "--regions-bed",
        "origin": "local"
      },
      "taffish:inputRole": "input-path"
    },
    {
      "id": "threads",
      "type": "int?",
      "label": "Samtools threads",
      "doc": "Purpose: Set the thread count passed with -@ to Samtools flagstat, stats and idxstats.\nValue: Supply a positive integer number of threads.\nIf omitted: The Flow uses 1.\nConditions: Use at least 1. This option applies to those three Samtools commands.\nExample: 4 sets their thread argument to -@ 4.",
      "inputBinding": {
        "prefix": "--threads",
        "position": 7
      },
      "taffish:cli": {
        "long": "--threads",
        "origin": "local",
        "short": "-t"
      },
      "taffish:nativeDefault": {
        "doc": "The wrapper uses 1 if --threads/-t is omitted."
      }
    },
    {
      "id": "keep_intermediate",
      "type": "boolean?",
      "label": "Retain intermediate records",
      "doc": "Purpose: Keep the intermediate sample table and metadata JSON after the Flow succeeds.\nValue: Supply this switch without an argument.\nIf omitted: Success removes 02_intermediate/samples.raw.tsv and 02_intermediate/samples.json. The normalized TSV and BAM links remain.\nConditions: Available in either input mode. The switch changes cleanup after successful reporting.\nExample: Enable --keep-intermediate when checking how S1 was recorded.",
      "inputBinding": {
        "prefix": "--keep-intermediate",
        "position": 8
      },
      "taffish:cli": {
        "long": "--keep-intermediate",
        "origin": "local"
      }
    }
  ],
  "outputs": [
    {
      "id": "qc_directory",
      "type": "Directory",
      "label": "Run directory",
      "doc": "The run directory named by --outdir after successful completion. The result descriptions locate the report, tables and logs within it.",
      "outputBinding": {
        "glob": "$(inputs.outdir)"
      }
    }
  ],
  "taffish:streams": {
    "stdout": {
      "role": "diagnostic",
      "doc": "On successful analysis the completion line names the output directory."
    },
    "stderr": {
      "role": "diagnostic",
      "doc": "Receives progress and errors. Steps redirect their own diagnostics into individual logs."
    }
  },
  "taffish:coverage": {
    "inputs": "partial",
    "outputs": "partial",
    "missingInputs": [
      "Native launcher --help (-h)",
      "Native launcher --version (-v)",
      "Native launcher --compile"
    ],
    "missingOutputs": [
      "Only the run directory has a CWL output port. Report files, logs, working links and the completion line are documented results."
    ],
    "basis": "All eight analysis options and both short aliases are bound. The three leading launcher controls are described for manual use. A leading -- bypasses the launcher dispatch and lets the remaining arguments go to the Flow. File validity, table layout and index availability depend on the native working tree."
  },
  "taffish:verification": [
    {
      "kind": "documentation",
      "result": "pass",
      "scope": [
        "Compared command, eight options, sample modes, index search, reports and completion behavior to the frozen wrapper, package and Flow source."
      ],
      "evidence": "https://github.com/taffish/bam-qc-flow/blob/f6020a8027a26279fde6689af537e7f0a3968d63/docs/help.md",
      "date": "2026-11-17"
    },
    {
      "kind": "documentation",
      "result": "pass",
      "scope": [
        "Compared sample ID checks for the table and direct BAM with the construction of per-sample working link directories."
      ],
      "evidence": "https://github.com/taffish/bam-qc-flow/blob/f6020a8027a26279fde6689af537e7f0a3968d63/src/main.taf#L336-L355",
      "date": "2026-11-17"
    }
  ],
  "taffish:form": {
    "entry": {
      "kind": "callable",
      "targets": []
    },
    "aliases": [],
    "groups": [],
    "rules": [
      {
        "key": "input-mode",
        "assert": {
          "op": "any",
          "args": [
            {
              "op": "defined",
              "ref": {
                "input": "samples"
              }
            },
            {
              "op": "defined",
              "ref": {
                "input": "bam"
              }
            }
          ]
        },
        "severity": "error",
        "doc": "Provide a sample table or a single BAM.",
        "evidence": [
          "https://github.com/taffish/bam-qc-flow/blob/f6020a8027a26279fde6689af537e7f0a3968d63/src/main.taf#L162-L169"
        ]
      },
      {
        "key": "table-exclusive",
        "assert": {
          "op": "not",
          "arg": {
            "op": "any",
            "args": [
              {
                "op": "defined",
                "ref": {
                  "input": "bam"
                }
              },
              {
                "op": "defined",
                "ref": {
                  "input": "index"
                }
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
          }
        },
        "severity": "error",
        "doc": "Keep the single-BAM parameters out of a table invocation.",
        "evidence": [
          "https://github.com/taffish/bam-qc-flow/blob/f6020a8027a26279fde6689af537e7f0a3968d63/src/main.taf#L162-L169"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "samples"
          }
        }
      },
      {
        "key": "bam-name",
        "assert": {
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
        },
        "severity": "error",
        "doc": "Name the sample when supplying a single BAM.",
        "evidence": [
          "https://github.com/taffish/bam-qc-flow/blob/f6020a8027a26279fde6689af537e7f0a3968d63/src/main.taf#L162-L169"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "bam"
          }
        }
      },
      {
        "key": "new-path-text",
        "assert": {
          "op": "ne",
          "ref": {
            "input": "outdir"
          },
          "value": ""
        },
        "severity": "error",
        "doc": "Provide a nonempty output path. Existence is checked by the Flow at run time.",
        "evidence": [
          "https://github.com/taffish/bam-qc-flow/blob/f6020a8027a26279fde6689af537e7f0a3968d63/src/main.taf#L171-L174"
        ]
      },
      {
        "key": "positive-threads",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "threads"
          },
          "value": 1
        },
        "severity": "error",
        "doc": "Use at least one Samtools thread.",
        "evidence": [
          "https://github.com/taffish/bam-qc-flow/blob/f6020a8027a26279fde6689af537e7f0a3968d63/src/main.taf#L155-L160"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "threads"
          }
        }
      }
    ],
    "scenarios": [
      {
        "key": "sample-table",
        "level": "basic",
        "kind": "analysis",
        "label": "Check BAMs listed in a sample table",
        "doc": "Choose this mode to check a group of BAMs listed in one TSV, including a cohort of one. Supply the table and a new output path. Each row gives a sample ID, a BAM and an optional explicit index.",
        "context": {
          "stdin": "unused",
          "doc": "Read input files from their paths. The Flow takes no stdin."
        },
        "inputs": [
          {
            "input": "samples"
          },
          {
            "input": "outdir"
          },
          {
            "input": "regions_bed"
          },
          {
            "input": "threads"
          },
          {
            "input": "keep_intermediate"
          }
        ],
        "common": [
          {
            "input": "samples"
          },
          {
            "input": "outdir"
          }
        ],
        "rules": [
          {
            "key": "sample-table-mode",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "samples"
              }
            },
            "severity": "error",
            "doc": "Select this source of input for this usage.",
            "evidence": [
              "https://github.com/taffish/bam-qc-flow/blob/f6020a8027a26279fde6689af537e7f0a3968d63/docs/help.md#L9-L24",
              "https://github.com/taffish/bam-qc-flow/blob/f6020a8027a26279fde6689af537e7f0a3968d63/src/main.taf#L162-L169"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal-table",
            "doc": "Prepare fixtures/samples.tsv with tab-separated lines: sample_id\tbam\tindex\nS1\tS1.sorted.bam\tS1.sorted.bam.bai\nS2\tS2.sorted.bam\t\nPlace both coordinate-sorted BAMs beside the table, with readable S1.sorted.bam.bai and S2.sorted.bam.csi. Start with no qc-cohort directory.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "samples"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/samples.tsv"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "qc-cohort"
              }
            ]
          },
          {
            "key": "add-targets",
            "doc": "Use the same prepared table, BAMs and indexes as minimal-table plus a readable BED on the same reference. Start with no qc-targets directory.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "samples"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/samples.tsv"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "qc-targets"
              },
              {
                "ref": {
                  "input": "regions_bed"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/targets.bed"
                }
              },
              {
                "ref": {
                  "input": "threads"
                },
                "value": 4
              }
            ]
          }
        ],
        "results": [
          "tree",
          "report",
          "multiqc-data",
          "summary",
          "regions",
          "audit",
          "retained",
          "completion",
          "diagnostics"
        ],
        "evidence": [
          "https://github.com/taffish/bam-qc-flow/blob/f6020a8027a26279fde6689af537e7f0a3968d63/docs/help.md#L9-L62",
          "https://github.com/taffish/bam-qc-flow/blob/f6020a8027a26279fde6689af537e7f0a3968d63/src/main.taf#L254-L325"
        ]
      },
      {
        "key": "single-bam",
        "level": "basic",
        "kind": "analysis",
        "label": "Check one BAM by sample ID",
        "doc": "Choose this mode to check one indexed BAM directly. Supply the BAM, a sample ID and a new output path. Add --index if the matching file is outside the adjacent-name search.",
        "context": {
          "stdin": "unused",
          "doc": "Read input files from their paths. The Flow takes no stdin."
        },
        "inputs": [
          {
            "input": "bam"
          },
          {
            "input": "sample"
          },
          {
            "input": "index"
          },
          {
            "input": "outdir"
          },
          {
            "input": "regions_bed"
          },
          {
            "input": "threads"
          },
          {
            "input": "keep_intermediate"
          }
        ],
        "common": [
          {
            "input": "bam"
          },
          {
            "input": "sample"
          },
          {
            "input": "outdir"
          }
        ],
        "rules": [
          {
            "key": "single-bam-mode",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "bam"
              }
            },
            "severity": "error",
            "doc": "Select this source of input for this usage.",
            "evidence": [
              "https://github.com/taffish/bam-qc-flow/blob/f6020a8027a26279fde6689af537e7f0a3968d63/docs/help.md#L9-L24",
              "https://github.com/taffish/bam-qc-flow/blob/f6020a8027a26279fde6689af537e7f0a3968d63/src/main.taf#L162-L169"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal-single",
            "doc": "Prepare one readable coordinate-sorted fixtures/S1.sorted.bam and the matching adjacent fixtures/S1.sorted.bam.bai. Start with no qc-single directory.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "bam"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/S1.sorted.bam"
                }
              },
              {
                "ref": {
                  "input": "sample"
                },
                "value": "S1"
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "qc-single"
              }
            ]
          },
          {
            "key": "explicit-index",
            "doc": "Use the same BAM and BAI as minimal-single. Select the BAI explicitly, retain intermediate records and choose an unused qc-inspect path.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "bam"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/S1.sorted.bam"
                }
              },
              {
                "ref": {
                  "input": "sample"
                },
                "value": "S1"
              },
              {
                "ref": {
                  "input": "index"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/S1.sorted.bam.bai"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "qc-inspect"
              },
              {
                "ref": {
                  "input": "keep_intermediate"
                },
                "value": true
              }
            ]
          }
        ],
        "results": [
          "tree",
          "report",
          "multiqc-data",
          "summary",
          "regions",
          "audit",
          "retained",
          "completion",
          "diagnostics"
        ],
        "evidence": [
          "https://github.com/taffish/bam-qc-flow/blob/f6020a8027a26279fde6689af537e7f0a3968d63/docs/help.md#L9-L62",
          "https://github.com/taffish/bam-qc-flow/blob/f6020a8027a26279fde6689af537e7f0a3968d63/src/main.taf#L254-L325"
        ]
      }
    ],
    "results": [
      {
        "key": "tree",
        "label": "Inspect the run directory",
        "doc": "The new --outdir contains input records in 00_inputs/, logs in 01_logs/, sample metrics in 03_results/ and reports in 04_reports/. For an ordinary sample ID, the BAM and index working links are in 02_intermediate/bam_links/<sample_id>/. A failed run can leave a partial directory.",
        "kind": "directory",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/bam-qc-flow/blob/f6020a8027a26279fde6689af537e7f0a3968d63/src/main.taf#L184-L224",
          "https://github.com/taffish/bam-qc-flow/blob/f6020a8027a26279fde6689af537e7f0a3968d63/src/main.taf#L336-L355"
        ],
        "output": "qc_directory"
      },
      {
        "key": "report",
        "label": "Open the MultiQC HTML report",
        "doc": "Open 04_reports/multiqc_report.html after success. Its accompanying MultiQC data are in 04_reports/multiqc_data/.",
        "kind": "file",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/bam-qc-flow/blob/f6020a8027a26279fde6689af537e7f0a3968d63/src/main.taf#L428-L437"
        ]
      },
      {
        "key": "multiqc-data",
        "label": "Find the MultiQC data export",
        "doc": "The report directory includes 04_reports/multiqc_data/. For the machine-readable summary, read multiqc_data.json inside it.",
        "kind": "directory",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/bam-qc-flow/blob/f6020a8027a26279fde6689af537e7f0a3968d63/src/main.taf#L493-L502",
          "https://github.com/taffish/bam-qc-flow/blob/f6020a8027a26279fde6689af537e7f0a3968d63/tests/smoke.sh#L112-L122"
        ]
      },
      {
        "key": "summary",
        "label": "Find per-sample metrics",
        "doc": "04_reports/flow_summary.tsv lists each sample’s original BAM and index, Samtools quickcheck, flagstat, stats, idxstats and coverage files, the genome-wide mosdepth summary and, when applicable, the regional summary.",
        "kind": "file",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/bam-qc-flow/blob/f6020a8027a26279fde6689af537e7f0a3968d63/src/main.taf#L404-L426"
        ]
      },
      {
        "key": "regions",
        "label": "Inspect target-region depth",
        "doc": "With a BED, each sample gains mosdepth interval and threshold outputs under 03_results/mosdepth/regions/. The flow summary gives the path to its regional summary. Genome-wide metrics are still produced.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/bam-qc-flow/blob/f6020a8027a26279fde6689af537e7f0a3968d63/src/main.taf#L391-L412"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "regions_bed"
          }
        }
      },
      {
        "key": "audit",
        "label": "Trace inputs, tool versions and commands",
        "doc": "Read run.manifest.json at the output root for recorded inputs, tool versions and output paths. In 04_reports/ read commands.sh for per-step shell commands, versions.tsv for package versions and methods.txt for the analysis description.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/bam-qc-flow/blob/f6020a8027a26279fde6689af537e7f0a3968d63/src/main.taf#L473-L506"
        ]
      },
      {
        "key": "retained",
        "label": "Inspect retained sample records",
        "doc": "With --keep-intermediate, successful cleanup preserves 02_intermediate/samples.raw.tsv and 02_intermediate/samples.json.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/bam-qc-flow/blob/f6020a8027a26279fde6689af537e7f0a3968d63/src/main.taf#L508-L510"
        ],
        "when": {
          "op": "eq",
          "ref": {
            "input": "keep_intermediate"
          },
          "value": true
        }
      },
      {
        "key": "completion",
        "label": "Find the finished run",
        "doc": "On success the Flow prints “bam-qc-flow complete:” followed by the output directory on stdout. Open 04_reports/multiqc_report.html within that directory.",
        "kind": "stdout",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/bam-qc-flow/blob/f6020a8027a26279fde6689af537e7f0a3968d63/src/main.taf#L512-L513"
        ]
      },
      {
        "key": "diagnostics",
        "label": "Find a failed step",
        "doc": "Progress and Flow errors go to stderr. Once initialized, 01_logs/flow.log records steps, and 01_logs/steps/<step>.log holds each command’s output and errors. A failing step propagates its exit status.",
        "kind": "stderr",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/bam-qc-flow/blob/f6020a8027a26279fde6689af537e7f0a3968d63/src/main.taf#L140-L152"
        ]
      }
    ],
    "coverage": {
      "rules": "partial",
      "scenarios": "partial",
      "results": "partial",
      "bindings": "partial",
      "basis": "Both documented analysis modes and all eight analysis options are covered. Launcher queries and compilation are manual. Structured rules cover input choice, output-path text and thread range. Verify sample ID characters, table contents, read access, data order, matching index and unused output path with the actual resources. Collection of individual files and portable cross-runner staging are outside this description."
    }
  }
}
