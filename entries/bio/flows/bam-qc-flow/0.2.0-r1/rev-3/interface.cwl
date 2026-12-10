{
  "cwlVersion": "v1.2",
  "$namespaces": {
    "taffish": "https://taffish.com/ns/cwl#"
  },
  "taffish:profile": "help-v1-draft5",
  "taffish:app": {
    "name": "bam-qc-flow",
    "command": "taf-bam-qc-flow",
    "version": "0.2.0-r1",
    "repository": "https://github.com/taffish/bam-qc-flow"
  },
  "taffish:revision": 3,
  "taffish:status": "ready",
  "taffish:entryCoverage": "complete",
  "taffish:entryBasis": "The fixed-release package declares one wrapper. Its help and src/main.taf expose a callable root and no analysis subcommands.",
  "taffish:baseLanguage": "en",
  "class": "CommandLineTool",
  "id": "#main",
  "baseCommand": [
    "taf-bam-qc-flow"
  ],
  "label": "Check alignment quality and coverage in BAM files",
  "doc": "Use a table of samples or name a single BAM and sample ID. Both paths require coordinate-sorted, indexed BAMs and a new output directory. Open 04_reports/bam_qc_report.html first. The Flow uses pinned Samtools, mosdepth and MultiQC. The eight ordinary options below control the Flow. Advanced step argument blocks are listed under missing inputs.\n\nTo pass extra arguments on the native Flow command line, add @NAME: followed by the child arguments and close the block with @:. Use the matching package version and command below for option help. The Flow supplies its own inputs, outputs and step settings. These slots are manual and have no typed CWL input. Omitting a block passes no extra arguments for that slot. A block takes effect only when its step runs.\n@samtools-quickcheck-step: → samtools 1.23.1-r1 / samtools quickcheck\n@samtools-flagstat-step: → samtools 1.23.1-r1 / samtools flagstat\n@samtools-stats-step: → samtools 1.23.1-r1 / samtools stats\n@samtools-idxstats-step: → samtools 1.23.1-r1 / samtools idxstats\n@samtools-coverage-step: → samtools 1.23.1-r1 / samtools coverage\n@mosdepth-genome-step: → mosdepth 0.3.14-r2 / mosdepth\n@mosdepth-regions-step: → mosdepth 0.3.14-r2 / mosdepth\n@multiqc-step: → multiqc 1.35-r2 / multiqc",
  "inputs": [
    {
      "id": "samples",
      "type": "File?",
      "label": "Sample table",
      "doc": "Purpose: Collect QC metrics for samples listed in a tab-delimited text file.\nValue: Give one TSV with the header sample_id, bam, index (in that order, separated by tabs) and at least one sample row. Each row has a unique ID using ASCII letters, digits, dots, underscores or hyphens, one readable coordinate-sorted BAM and an optional index path. Relative paths in rows are relative to the table. If a CWL runner stages only the TSV, its BAMs and indexes may be absent. Preserve the table’s relative layout or provide reachable absolute paths.\nIf omitted: Supply one BAM and its sample ID directly.\nConditions: Use this option alone as the input mode. Leave an index cell empty only when an adjacent index can be found, in the order given under BAM index. Choose a unique, ordinary directory name such as S1 for each sample ID. Avoid the reserved directory names . and .. because the Flow uses the ID for a working link directory and the native character check accepts both names.\nExample: fixtures/samples.tsv can contain the header followed by a row with S1, S1.sorted.bam and S1.sorted.bam.bai, separated by tabs. Both files then live alongside the table.",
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
      "doc": "Purpose: Collect QC metrics for one aligned sample without writing a table.\nValue: Give one existing, readable BAM file sorted by coordinate. A relative path starts in the invocation directory.\nIf omitted: Use the sample table instead.\nConditions: Supply a sample ID and an existing matching BAI or CSI index, either adjacent to the BAM or explicitly named. Supply an already sorted BAM. A runner staging only that file may omit its adjacent index. Make the index available, for example with --index. CRAM is outside this Flow’s input contract.\nExample: fixtures/S1.sorted.bam identifies the alignment for sample S1.",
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
      "doc": "Purpose: Name the sample in result files, tables and reports for a single BAM.\nValue: Give a nonempty label made from ASCII letters, digits, dots, underscores and hyphens.\nIf omitted: The single-BAM mode stops. In table mode IDs come from the first column.\nConditions: Use only with --bam. The documented character rule applies to every ID. Choose an ordinary directory name such as S1 for the BAM and index links. Avoid the reserved directory names . and .. because the native character check accepts both names.\nExample: S1 labels one BAM and its per-sample outputs.",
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
      "doc": "Purpose: Select the existing index paired with the single BAM, including one stored elsewhere.\nValue: Give one readable matching BAI or CSI file. A relative path starts in the invocation directory.\nIf omitted: Search beside the BAM, in order: append .bai, replace the final .bam with .bai, append .csi, then replace the final .bam with .csi. Stop if none is readable.\nConditions: For --bam only. In table mode put an explicit index in that row or leave the cell empty for the same search. The Flow creates links inside its output tree and does not build a missing index.\nExample: fixtures/S1.sorted.bam.bai explicitly selects the BAI for fixtures/S1.sorted.bam.",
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
      "doc": "Purpose: Gather sample metrics, HTML reports, logs and run records under one path.\nValue: Give one nonempty path for the Flow to create, relative to the invocation directory or absolute in the native CLI.\nIf omitted: Both input modes stop without an output directory.\nConditions: Choose a path that does not already exist. For portable CWL collection, use a relative path inside the runner’s output directory. An absolute path accepted by the native wrapper can be outside the runner’s permitted glob scope. A failed run can leave a partially populated directory. Choose a fresh path for a later run.\nExample: qc-single is created by the minimal single-BAM example. On success open qc-single/04_reports/bam_qc_report.html.",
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
      "doc": "Purpose: Add per-target coverage and read-depth threshold summaries for each sample.\nValue: Give one readable BED file of intervals on the BAM reference, relative to the invocation directory or absolute.\nIf omitted: Produce genome summaries only and skip the region-level mosdepth call.\nConditions: Available in either input mode. The default region call uses thresholds 1, 10, 20 and 30.\nExample: fixtures/targets.bed supplies intervals for the optional table example.",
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
      "doc": "Purpose: Set the thread argument for Samtools flagstat, stats and idxstats.\nValue: Give a positive integer thread count.\nIf omitted: The wrapper uses 1.\nConditions: Counts below 1 are rejected. This option does not change the default mosdepth or MultiQC thread settings.\nExample: 4 passes -@ 4 to those three Samtools commands.",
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
      "doc": "Purpose: Retain the raw sample table and helper JSON files for inspection after success.\nValue: This is a switch with no argument.\nIf omitted: Success removes the raw sample TSV and helper JSON. The normalized manifest, results and reports remain.\nConditions: Available in either mode. The default cleanup applies to those helpers, not every entry in 02_intermediate/.\nExample: Include --keep-intermediate when the sample list and report payload are needed for inspection.",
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
      "doc": "The output directory named by --outdir when the run completes. See the result descriptions for its contents.",
      "outputBinding": {
        "glob": "$(inputs.outdir)"
      }
    }
  ],
  "taffish:streams": {
    "stdout": {
      "role": "diagnostic",
      "doc": "Announces the main report path on success."
    },
    "stderr": {
      "role": "diagnostic",
      "doc": "Reports progress, step failures and input problems."
    }
  },
  "taffish:coverage": {
    "inputs": "partial",
    "outputs": "partial",
    "missingInputs": [
      "@samtools-quickcheck-step: ... @:",
      "@samtools-flagstat-step: ... @:",
      "@samtools-stats-step: ... @:",
      "@samtools-idxstats-step: ... @:",
      "@samtools-coverage-step: ... @:",
      "@mosdepth-genome-step: ... @:",
      "@mosdepth-regions-step: ... @:",
      "@multiqc-step: ... @:"
    ],
    "missingOutputs": [
      "Individual metric, report, intermediate and log files are not separate CWL output ports."
    ],
    "basis": "Eight ordinary analysis options are described. Eight optional raw per-step argument blocks are left unbound. File existence, index contents, data order and sample-table content require the actual resources. One directory output covers the run tree. The original help documents wrapper usage."
  },
  "taffish:verification": [
    {
      "kind": "documentation",
      "result": "pass",
      "scope": [
        "Wrapper identity, eight ordinary options, input modes, index lookup and results compared with the frozen release sources."
      ],
      "evidence": "https://github.com/taffish/bam-qc-flow/blob/27741bad81874b8762b76545520a40a516b87b34/docs/help.md",
      "date": "2026-11-16"
    },
    {
      "kind": "documentation",
      "result": "pass",
      "scope": [
        "Compared both native sample ID character checks with the per-sample directory used for BAM and index working links."
      ],
      "evidence": "https://github.com/taffish/bam-qc-flow/blob/27741bad81874b8762b76545520a40a516b87b34/src/main.taf#L319-L391",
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
          "https://github.com/taffish/bam-qc-flow/blob/27741bad81874b8762b76545520a40a516b87b34/src/main.taf#L213-L220"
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
          "https://github.com/taffish/bam-qc-flow/blob/27741bad81874b8762b76545520a40a516b87b34/src/main.taf#L213-L220"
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
          "https://github.com/taffish/bam-qc-flow/blob/27741bad81874b8762b76545520a40a516b87b34/src/main.taf#L213-L220"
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
          "https://github.com/taffish/bam-qc-flow/blob/27741bad81874b8762b76545520a40a516b87b34/src/main.taf#L222-L225"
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
          "https://github.com/taffish/bam-qc-flow/blob/27741bad81874b8762b76545520a40a516b87b34/src/main.taf#L208-L211"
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
        "doc": "Use one TSV for a cohort or a single listed sample. Each data row names a sample, its coordinate-sorted BAM and an optional index. Start with a fresh output path. Both modes produce the same report layout.",
        "context": {
          "stdin": "unused",
          "doc": "Input comes from the specified files. Supply no stdin stream."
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
              "https://github.com/taffish/bam-qc-flow/blob/27741bad81874b8762b76545520a40a516b87b34/docs/help.md"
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
          "summary",
          "regions",
          "audit",
          "retained",
          "completion",
          "diagnostics"
        ],
        "evidence": [
          "https://github.com/taffish/bam-qc-flow/blob/27741bad81874b8762b76545520a40a516b87b34/docs/help.md",
          "https://github.com/taffish/bam-qc-flow/blob/27741bad81874b8762b76545520a40a516b87b34/README.md"
        ]
      },
      {
        "key": "single-bam",
        "level": "basic",
        "kind": "analysis",
        "label": "Check one BAM by sample ID",
        "doc": "Choose this for one sample when you already have its BAM and matching index. Supply the BAM and sample ID directly, then choose a fresh output path.",
        "context": {
          "stdin": "unused",
          "doc": "Input comes from the specified files. Supply no stdin stream."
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
              "https://github.com/taffish/bam-qc-flow/blob/27741bad81874b8762b76545520a40a516b87b34/docs/help.md"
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
          "summary",
          "regions",
          "audit",
          "retained",
          "completion",
          "diagnostics"
        ],
        "evidence": [
          "https://github.com/taffish/bam-qc-flow/blob/27741bad81874b8762b76545520a40a516b87b34/docs/help.md",
          "https://github.com/taffish/bam-qc-flow/blob/27741bad81874b8762b76545520a40a516b87b34/README.md"
        ]
      }
    ],
    "results": [
      {
        "key": "tree",
        "label": "QC output directory",
        "doc": "The Flow creates the directory named by --outdir. It places input records in 00_inputs/, step logs in 01_logs/, working BAM and index links in 02_intermediate/bam_links/<sample_id>/ for each ordinary sample ID, metrics in 03_results/ and reports in 04_reports/. A failed run can leave partial files.",
        "kind": "directory",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/bam-qc-flow/blob/27741bad81874b8762b76545520a40a516b87b34/src/main.taf#L222-L280",
          "https://github.com/taffish/bam-qc-flow/blob/27741bad81874b8762b76545520a40a516b87b34/src/main.taf#L368-L391"
        ],
        "output": "qc_directory"
      },
      {
        "key": "report",
        "label": "Open the standalone QC report",
        "doc": "After success open 04_reports/bam_qc_report.html inside the new directory. It includes the native MultiQC report, also available separately at 04_reports/multiqc_report.html.",
        "kind": "file",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/bam-qc-flow/blob/27741bad81874b8762b76545520a40a516b87b34/docs/help.md"
        ]
      },
      {
        "key": "summary",
        "label": "Find each sample’s metrics",
        "doc": "04_reports/flow_summary.tsv is a per-sample index of Samtools integrity, flagstat, stats, mapped-reference and coverage files, and mosdepth coverage summaries under 03_results/.",
        "kind": "file",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/bam-qc-flow/blob/27741bad81874b8762b76545520a40a516b87b34/src/main.taf#L493-L515"
        ]
      },
      {
        "key": "regions",
        "label": "Region and threshold coverage",
        "doc": "For each sample the BED adds interval and threshold summaries under 03_results/mosdepth/regions/. Genome-wide summaries are still produced.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/bam-qc-flow/blob/27741bad81874b8762b76545520a40a516b87b34/src/main.taf#L469-L478"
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
        "label": "Review QC decisions and run records",
        "doc": "Read 04_reports/quality_gates.tsv, module_status.tsv, report.manifest.json, commands.sh, versions.tsv and methods.txt. The top-level run.manifest.json links inputs, tool versions and outputs.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/bam-qc-flow/blob/27741bad81874b8762b76545520a40a516b87b34/docs/help.md"
        ]
      },
      {
        "key": "retained",
        "label": "Retained helper files",
        "doc": "On success with --keep-intermediate, the raw sample table and helper JSON files remain in 02_intermediate/.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/bam-qc-flow/blob/27741bad81874b8762b76545520a40a516b87b34/src/main.taf#L959-L961"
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
        "label": "Completion message",
        "doc": "On success stdout gives the path to the main report. Read the files under --outdir for the QC results.",
        "kind": "stdout",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/bam-qc-flow/blob/27741bad81874b8762b76545520a40a516b87b34/src/main.taf#L959-L965"
        ]
      },
      {
        "key": "diagnostics",
        "label": "Progress and diagnostics",
        "doc": "The Flow writes progress and errors to stderr. After creating the directory it also writes 01_logs/flow.log and per-step logs.",
        "kind": "stderr",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/bam-qc-flow/blob/27741bad81874b8762b76545520a40a516b87b34/src/main.taf#L45-L62"
        ]
      }
    ],
    "coverage": {
      "rules": "partial",
      "scenarios": "complete",
      "results": "partial",
      "bindings": "partial",
      "basis": "The two ordinary input modes in the tagged usage are covered. Native binding spellings were read from source. Sample ID character membership, TSV contents, index consistency and filesystem state need separate checks. Advanced step domains and transport through a real wrapper remain outside this evidence."
    }
  }
}
