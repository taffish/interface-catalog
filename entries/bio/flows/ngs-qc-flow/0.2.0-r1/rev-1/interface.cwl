{
  "cwlVersion": "v1.2",
  "$namespaces": {
    "taffish": "https://taffish.com/ns/cwl#"
  },
  "taffish:profile": "help-v1-draft5",
  "taffish:app": {
    "name": "ngs-qc-flow",
    "command": "taf-ngs-qc-flow",
    "version": "0.2.0-r1",
    "repository": "https://github.com/taffish/ngs-qc-flow"
  },
  "taffish:revision": 1,
  "taffish:status": "ready",
  "taffish:entryCoverage": "complete",
  "taffish:entryBasis": "The frozen package and help expose a single callable analysis wrapper and no analysis subcommands.",
  "taffish:baseLanguage": "en",
  "class": "CommandLineTool",
  "id": "#main",
  "baseCommand": [
    "taf-ngs-qc-flow"
  ],
  "label": "Check raw or cleaned short-read FASTQ quality",
  "doc": "Check short-read FASTQ from a sample table, one direct single-end sample or one direct pair. Use raw QC alone or add fastp cleaning and repeat QC. In either case choose a new output directory and open 04_reports/ngs_qc_report.html first. The standalone report links embedded native pages; the original MultiQC HTML and machine-readable files remain available. This release uses SeqKit 2.13.0-r2, FastQC 0.12.1-r1, fastp 1.3.3-r3 and MultiQC 1.35-r2. The native launcher accepts leading --help (-h), --version (-v), --compile to print the generated shell, and -- to end launcher-option handling.",
  "inputs": [
    {
      "id": "samples",
      "type": "File?",
      "label": "Sample table",
      "doc": "Purpose: Run QC on one or more samples from a TSV, including a mix of single-end and paired-end samples.\nValue: Use a tab-separated file with the header sample_id, read1, read2, in that order. Supply one unique ID, a first FASTQ path and an optional mate path per data row.\nIf omitted: Supply one sample directly with --reads1 and --sample.\nConditions: IDs use ASCII letters, digits, dots, underscores or hyphens. Paths in a row are relative to the table directory unless absolute. Staging only the table may leave these FASTQs inaccessible. Keep their layout available. Use IDs that form separate sample directories. Avoid the reserved directory names formed by a single dot or two dots. For mixed-layout cleaning, choose IDs whose generated cleaned filenames are also unique; the table check compares IDs only.\nExample: fixtures/samples.tsv lists P1 with P1_R1.fastq and P1_R2.fastq and S2 with S2.fastq and a blank read2 column.",
      "inputBinding": {
        "position": 1,
        "prefix": "--samples"
      },
      "taffish:cli": {
        "long": "--samples",
        "origin": "local"
      },
      "taffish:inputRole": "input-path"
    },
    {
      "id": "reads1",
      "type": "File?",
      "label": "First FASTQ",
      "doc": "Purpose: Check a single sample directly, starting with its only read file or its first mate.\nValue: Supply one readable short-read FASTQ, plain or gzip-compressed. Relative native paths start in the invocation directory.\nIf omitted: Use the sample table instead.\nConditions: Supply --sample. Add --reads2 only for a paired-end library. The mates must correspond to the same sample.\nExample: fixtures/P1_R1.fastq is the first read file for the direct paired-end example.",
      "inputBinding": {
        "position": 2,
        "prefix": "--reads1"
      },
      "taffish:cli": {
        "long": "--reads1",
        "origin": "local"
      },
      "taffish:inputRole": "input-path"
    },
    {
      "id": "reads2",
      "type": "File?",
      "label": "Second FASTQ for a paired sample",
      "doc": "Purpose: Pass the second mate for one paired-end sample.\nValue: Give one readable FASTQ with the matching second reads in paired order. Native relative paths start in the invocation directory.\nIf omitted: A directly supplied sample is treated as single-end. In a table, the optional read2 column controls each row separately.\nConditions: Use with --reads1 and --sample. In table mode, specify mates in the TSV.\nExample: fixtures/P1_R2.fastq supplies the second mates for P1.",
      "inputBinding": {
        "position": 3,
        "prefix": "--reads2"
      },
      "taffish:cli": {
        "long": "--reads2",
        "origin": "local"
      },
      "taffish:inputRole": "input-path"
    },
    {
      "id": "sample",
      "type": "string?",
      "label": "Single sample identifier",
      "doc": "Purpose: Label one direct sample in the output tables, report folders and any cleaned reads.\nValue: Give a nonempty ID containing ASCII letters, digits, dots, underscores or hyphens.\nIf omitted: The direct input mode stops. In table mode sample IDs come from the rows.\nConditions: Use with --reads1. Sample IDs must be unique within a table. Choose an ordinary sample name for the report subdirectory and avoid the reserved directory names formed by a single dot or two dots.\nExample: P1 names a directly supplied pair.",
      "inputBinding": {
        "position": 4,
        "prefix": "--sample"
      },
      "taffish:cli": {
        "long": "--sample",
        "origin": "local"
      }
    },
    {
      "id": "outdir",
      "type": "string",
      "label": "New output directory",
      "doc": "Purpose: Create one run tree for raw and optional cleaned QC products, reports, logs and provenance.\nValue: Supply a nonempty new directory path, relative to the native working directory or absolute.\nIf omitted: The launcher needs an output path for every analysis.\nConditions: An existing path is refused. Failed runs can leave a partial directory. Choose a new path on retry. For CWL Directory collection use a relative path within the runner’s output directory.\nExample: qc-table-raw gives a primary report at qc-table-raw/04_reports/ngs_qc_report.html.",
      "inputBinding": {
        "position": 5,
        "prefix": "--outdir"
      },
      "taffish:cli": {
        "long": "--outdir",
        "origin": "local",
        "short": "-o"
      },
      "taffish:inputRole": "output-path"
    },
    {
      "id": "threads",
      "type": "int?",
      "label": "Threads per tool",
      "doc": "Purpose: Set the thread count used by SeqKit, FastQC and, when enabled, fastp.\nValue: Give a positive integer number of threads.\nIf omitted: The Flow uses 1.\nConditions: Samples are processed serially. The value does not set a MultiQC thread count.\nExample: 2 requests two threads per supported tool invocation.",
      "inputBinding": {
        "position": 6,
        "prefix": "--threads"
      },
      "taffish:cli": {
        "long": "--threads",
        "origin": "local",
        "short": "-t"
      },
      "taffish:nativeDefault": {
        "doc": "The native Flow uses 1 thread when the option is omitted."
      }
    },
    {
      "id": "clean",
      "type": "boolean?",
      "label": "Clean reads and repeat QC",
      "doc": "Purpose: Run fastp after raw QC, then run SeqKit and FastQC on the cleaned reads before aggregation.\nValue: Use this switch with no following value.\nIf omitted: Run raw QC, MultiQC and the standalone reporting stage. The standard clean result directories are created, without cleaned data products.\nConditions: Available for a table or a directly supplied sample, with either read layout. The source FASTQs remain inputs.\nExample: Enable --clean in the paired-clean example to produce two cleaned FASTQ files.",
      "inputBinding": {
        "position": 7,
        "prefix": "--clean"
      },
      "taffish:cli": {
        "long": "--clean",
        "origin": "local"
      }
    },
    {
      "id": "keep_intermediate",
      "type": "boolean?",
      "label": "Retain the sample JSON helper",
      "doc": "Purpose: Keep the per-sample JSON helper after successful completion.\nValue: Use this switch without an argument.\nIf omitted: Success removes 02_intermediate/samples.json. The generated step scripts, clean_files.tsv and HTML indexing helpers remain. The clean-file list contains only its header in raw-only mode.\nConditions: Useful in either raw or clean mode. A failed run may leave intermediate files before the cleanup step.\nExample: Enable --keep-intermediate to keep 02_intermediate/samples.json for inspection.",
      "inputBinding": {
        "position": 8,
        "prefix": "--keep-intermediate"
      },
      "taffish:cli": {
        "long": "--keep-intermediate",
        "origin": "local"
      }
    },
    {
      "id": "qualified_quality_phred",
      "type": "int?",
      "label": "Qualified-base Phred threshold",
      "doc": "Purpose: Forward the minimum Phred quality used by fastp to classify a base as qualified.\nValue: Give a nonnegative integer Phred score when cleaning. The dependency can impose its own accepted range.\nIf omitted: The Flow forwards no threshold and leaves the fastp default in effect when cleaning.\nConditions: Applied and checked only with --clean. Raw-only QC ignores it.\nExample: 15 sends --qualified_quality_phred 15 to fastp.",
      "inputBinding": {
        "position": 9,
        "prefix": "--qualified-quality-phred"
      },
      "taffish:cli": {
        "long": "--qualified-quality-phred",
        "origin": "local"
      }
    },
    {
      "id": "length_required",
      "type": "int?",
      "label": "Minimum retained read length",
      "doc": "Purpose: Set the minimum read length used by fastp during cleaning.\nValue: Give a nonnegative integer number of bases. The Flow forwards the value to the pinned fastp.\nIf omitted: The Flow leaves the fastp length setting at its native default.\nConditions: Applied and checked only with --clean. In raw-only mode it has no effect.\nExample: 10 sends --length_required 10 to fastp.",
      "inputBinding": {
        "position": 10,
        "prefix": "--length-required"
      },
      "taffish:cli": {
        "long": "--length-required",
        "origin": "local"
      }
    },
    {
      "id": "detect_adapter_for_pe",
      "type": "boolean?",
      "label": "Detect adapters in paired reads",
      "doc": "Purpose: Request fastp paired-end adapter detection for samples with two mates.\nValue: Use this switch without a value.\nIf omitted: The Flow adds no explicit --detect_adapter_for_pe option.\nConditions: Effective only during cleaning for a paired row or direct pair. Giving it for raw QC or a single-end sample does not turn on cleaning or create a mate.\nExample: Enable --detect-adapter-for-pe with the paired-clean example.",
      "inputBinding": {
        "position": 11,
        "prefix": "--detect-adapter-for-pe"
      },
      "taffish:cli": {
        "long": "--detect-adapter-for-pe",
        "origin": "local"
      }
    },
    {
      "id": "extra_fastqc_args",
      "type": "string?",
      "label": "Additional FastQC arguments",
      "doc": "Purpose: Add native options to each raw and, if enabled, clean FastQC call.\nValue: Give one text argument containing the FastQC option words. The example binding keeps it in one launcher argument.\nIf omitted: Pass no extra FastQC arguments.\nConditions: The legacy text precedes the raw or clean FastQC step arguments. The Flow appends the managed input FASTQ paths after both. Use syntax appropriate for the pinned FastQC and keep managed paths consistent. Arbitrary quoting has not been tested.\nExample: --noextract requests the HTML and ZIP outputs without extracting the ZIP.",
      "inputBinding": {
        "position": 12,
        "prefix": "--extra-fastqc-args=",
        "separate": false
      },
      "taffish:cli": {
        "long": "--extra-fastqc-args",
        "origin": "local"
      }
    },
    {
      "id": "extra_fastp_args",
      "type": "string?",
      "label": "Additional fastp arguments",
      "doc": "Purpose: Add native options to the per-sample fastp cleaning step.\nValue: Give one text argument containing the fastp option words.\nIf omitted: Pass no extra fastp arguments.\nConditions: Used only with --clean, before the optional native block for the matching PE or SE fastp call. The text is recorded in run provenance. It does not enable cleaning on its own.\nExample: --dont_overwrite asks fastp to preserve existing outputs at its layer.",
      "inputBinding": {
        "position": 13,
        "prefix": "--extra-fastp-args=",
        "separate": false
      },
      "taffish:cli": {
        "long": "--extra-fastp-args",
        "origin": "local"
      }
    },
    {
      "id": "extra_multiqc_args",
      "type": "string?",
      "label": "Additional MultiQC arguments",
      "doc": "Purpose: Append options to the final report aggregation.\nValue: Give one text argument containing options for the pinned MultiQC.\nIf omitted: Aggregate the standard results using the Flow’s normal MultiQC arguments.\nConditions: Available in raw and cleaned runs. The Flow places this legacy string before the optional MultiQC block, then appends a fixed --filename multiqc_report.html. Preserve the managed output directory. Both argument sources are recorded in provenance.\nExample: --title Example-QC sets the report title.",
      "inputBinding": {
        "position": 14,
        "prefix": "--extra-multiqc-args=",
        "separate": false
      },
      "taffish:cli": {
        "long": "--extra-multiqc-args",
        "origin": "local"
      }
    }
  ],
  "outputs": [
    {
      "id": "run_directory",
      "type": "Directory",
      "label": "Completed QC directory",
      "doc": "The run tree selected by the required --outdir.",
      "outputBinding": {
        "glob": "$(inputs.outdir)"
      }
    }
  ],
  "taffish:streams": {
    "stdout": {
      "role": "diagnostic",
      "doc": "Reports the output directory on success."
    },
    "stderr": {
      "role": "diagnostic",
      "doc": "Reports progress, failures and where to find tool logs."
    }
  },
  "taffish:coverage": {
    "inputs": "partial",
    "outputs": "partial",
    "missingInputs": [
      "Native launcher --help (-h), --version (-v), --compile and -- are manual controls.",
      "Native @raw-seqkit-stats-step: ... @: block for raw SeqKit statistics (manual).",
      "Native @raw-fastqc-step: ... @: block for raw FastQC for each sample (manual).",
      "Native @fastp-pe-step: ... @: block for paired fastp cleaning (manual).",
      "Native @fastp-se-step: ... @: block for single-end fastp cleaning (manual).",
      "Native @clean-seqkit-stats-step: ... @: block for SeqKit statistics on cleaned reads (manual).",
      "Native @clean-fastqc-step: ... @: block for FastQC on cleaned reads (manual).",
      "Native @multiqc-step: ... @: block for final MultiQC aggregation (manual)."
    ],
    "missingOutputs": [
      "Individual reports, tabular files, cleaned reads, helper records and logs have no separate CWL ports."
    ],
    "basis": "All fourteen ordinary analysis options are bound. Seven optional native argument blocks use the launcher block syntax with a terminating @:. Example: @multiqc-step: --title Trial-QC @:. Each is empty by default and affects its named call when that stage runs. These blocks and leading launcher controls require native invocation. The single Directory port collects the run tree; a runner staging only the TSV must still make referenced FASTQs available."
  },
  "taffish:verification": [
    {
      "kind": "documentation",
      "result": "pass",
      "scope": [
        "Compared both input modes, read layouts, optional cleaning, native block call sites, retained files, standalone and native reports with the fixed package, public help and implementation."
      ],
      "evidence": "https://github.com/taffish/ngs-qc-flow/blob/7521db5229ddcfa28a286bf4096f4788b7d350aa/docs/help.md",
      "date": "2026-11-17"
    },
    {
      "kind": "documentation",
      "result": "pass",
      "scope": [
        "Checked ordinary sample-directory names and distinct mixed-layout clean output filenames against the frozen per-sample output logic."
      ],
      "evidence": "https://github.com/taffish/ngs-qc-flow/blob/7521db5229ddcfa28a286bf4096f4788b7d350aa/src/main.taf#L484-L569",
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
        "key": "choose-input",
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
                "input": "reads1"
              }
            }
          ]
        },
        "doc": "Give a table or direct reads.",
        "severity": "error",
        "evidence": [
          "https://github.com/taffish/ngs-qc-flow/blob/7521db5229ddcfa28a286bf4096f4788b7d350aa/src/main.taf#L287-L294"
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
                  "input": "reads1"
                }
              },
              {
                "op": "defined",
                "ref": {
                  "input": "reads2"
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
        "doc": "Keep direct-read parameters out of table invocations.",
        "severity": "error",
        "evidence": [
          "https://github.com/taffish/ngs-qc-flow/blob/7521db5229ddcfa28a286bf4096f4788b7d350aa/src/main.taf#L287-L294"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "samples"
          }
        }
      },
      {
        "key": "direct-sample-id",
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
        "doc": "Name a directly supplied sample.",
        "severity": "error",
        "evidence": [
          "https://github.com/taffish/ngs-qc-flow/blob/7521db5229ddcfa28a286bf4096f4788b7d350aa/src/main.taf#L287-L294"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "reads1"
          }
        }
      },
      {
        "key": "nonempty-outdir",
        "assert": {
          "op": "ne",
          "ref": {
            "input": "outdir"
          },
          "value": ""
        },
        "doc": "Give a nonempty new output path.",
        "severity": "error",
        "evidence": [
          "https://github.com/taffish/ngs-qc-flow/blob/7521db5229ddcfa28a286bf4096f4788b7d350aa/src/main.taf#L296-L299"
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
        "doc": "Use at least one thread.",
        "severity": "error",
        "evidence": [
          "https://github.com/taffish/ngs-qc-flow/blob/7521db5229ddcfa28a286bf4096f4788b7d350aa/src/main.taf#L280-L285"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "threads"
          }
        }
      },
      {
        "key": "nonnegative-qualified-quality-phred",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "qualified_quality_phred"
          },
          "value": 0
        },
        "doc": "During cleaning supply a nonnegative --qualified-quality-phred value.",
        "severity": "error",
        "evidence": [
          "https://github.com/taffish/ngs-qc-flow/blob/7521db5229ddcfa28a286bf4096f4788b7d350aa/src/main.taf#L512-L532"
        ],
        "when": {
          "op": "all",
          "args": [
            {
              "op": "eq",
              "ref": {
                "input": "clean"
              },
              "value": true
            },
            {
              "op": "defined",
              "ref": {
                "input": "qualified_quality_phred"
              }
            }
          ]
        }
      },
      {
        "key": "nonnegative-length-required",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "length_required"
          },
          "value": 0
        },
        "doc": "During cleaning supply a nonnegative --length-required value.",
        "severity": "error",
        "evidence": [
          "https://github.com/taffish/ngs-qc-flow/blob/7521db5229ddcfa28a286bf4096f4788b7d350aa/src/main.taf#L512-L532"
        ],
        "when": {
          "op": "all",
          "args": [
            {
              "op": "eq",
              "ref": {
                "input": "clean"
              },
              "value": true
            },
            {
              "op": "defined",
              "ref": {
                "input": "length_required"
              }
            }
          ]
        }
      }
    ],
    "scenarios": [
      {
        "key": "table-raw",
        "level": "basic",
        "kind": "analysis",
        "label": "Check raw reads for samples listed in a TSV",
        "doc": "The table can mix paired and single-end rows. It contains a P1 row with both mates and an S2 row with one read file. Choose this for raw QC and the aggregate report. The standard clean directories do not contain cleaned read products. Start at 04_reports/ngs_qc_report.html inside this run directory.",
        "context": {
          "stdin": "unused",
          "doc": "Supply readable files. The Flow does not read FASTQ from stdin."
        },
        "inputs": [
          {
            "input": "samples"
          },
          {
            "input": "outdir"
          },
          {
            "input": "threads"
          },
          {
            "input": "clean"
          },
          {
            "input": "keep_intermediate"
          },
          {
            "input": "extra_fastqc_args"
          },
          {
            "input": "extra_multiqc_args"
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
            "key": "select-table",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "samples"
              }
            },
            "doc": "Choose the source and read layout for this usage.",
            "severity": "error",
            "evidence": [
              "https://github.com/taffish/ngs-qc-flow/blob/7521db5229ddcfa28a286bf4096f4788b7d350aa/docs/help.md#L19-L34"
            ]
          },
          {
            "key": "select-raw",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "clean"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "clean"
                  },
                  "value": false
                }
              ]
            },
            "doc": "Leave cleaning off for this raw-only usage.",
            "severity": "error",
            "evidence": [
              "https://github.com/taffish/ngs-qc-flow/blob/7521db5229ddcfa28a286bf4096f4788b7d350aa/docs/help.md#L28-L34"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Prepare the readable example files under fixtures/. The table can mix paired and single-end rows. It contains a P1 row with both mates and an S2 row with one read file. Start with no qc-table-raw directory.",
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
                "value": "qc-table-raw"
              }
            ]
          }
        ],
        "results": [
          "run-tree",
          "raw-qc",
          "project-report",
          "multiqc",
          "report-evidence",
          "input-audit",
          "clean-file-list",
          "retained-json",
          "completion",
          "diagnostics"
        ],
        "evidence": [
          "https://github.com/taffish/ngs-qc-flow/blob/7521db5229ddcfa28a286bf4096f4788b7d350aa/docs/help.md#L9-L69",
          "https://github.com/taffish/ngs-qc-flow/blob/7521db5229ddcfa28a286bf4096f4788b7d350aa/src/main.taf#L463-L638"
        ]
      },
      {
        "key": "table-clean",
        "level": "basic",
        "kind": "analysis",
        "label": "Clean and check samples listed in a TSV",
        "doc": "The table can mix paired and single-end rows. It contains a P1 row with both mates and an S2 row with one read file. Inspect raw QC, generate cleaned reads with fastp and compare the before/after reports. Start at 04_reports/ngs_qc_report.html inside this run directory.",
        "context": {
          "stdin": "unused",
          "doc": "Supply readable files. The Flow does not read FASTQ from stdin."
        },
        "inputs": [
          {
            "input": "samples"
          },
          {
            "input": "outdir"
          },
          {
            "input": "threads"
          },
          {
            "input": "clean"
          },
          {
            "input": "keep_intermediate"
          },
          {
            "input": "extra_fastqc_args"
          },
          {
            "input": "extra_multiqc_args"
          },
          {
            "input": "qualified_quality_phred"
          },
          {
            "input": "length_required"
          },
          {
            "input": "extra_fastp_args"
          },
          {
            "input": "detect_adapter_for_pe"
          }
        ],
        "common": [
          {
            "input": "samples"
          },
          {
            "input": "outdir"
          },
          {
            "input": "clean"
          }
        ],
        "rules": [
          {
            "key": "select-table",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "samples"
              }
            },
            "doc": "Choose the source and read layout for this usage.",
            "severity": "error",
            "evidence": [
              "https://github.com/taffish/ngs-qc-flow/blob/7521db5229ddcfa28a286bf4096f4788b7d350aa/docs/help.md#L19-L34"
            ]
          },
          {
            "key": "select-clean",
            "assert": {
              "op": "eq",
              "ref": {
                "input": "clean"
              },
              "value": true
            },
            "doc": "Enable cleaning for this usage.",
            "severity": "error",
            "evidence": [
              "https://github.com/taffish/ngs-qc-flow/blob/7521db5229ddcfa28a286bf4096f4788b7d350aa/docs/help.md#L28-L34"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Prepare the readable example files under fixtures/. The table can mix paired and single-end rows. It contains a P1 row with both mates and an S2 row with one read file. Start with no qc-table-clean directory.",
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
                "value": "qc-table-clean"
              },
              {
                "ref": {
                  "input": "clean"
                },
                "value": true
              }
            ]
          },
          {
            "key": "qc-options",
            "doc": "Use the same table and read files in their relative layout. Choose a fresh directory. Detection applies only to the paired row.",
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
                "value": "qc-table-options"
              },
              {
                "ref": {
                  "input": "clean"
                },
                "value": true
              },
              {
                "ref": {
                  "input": "threads"
                },
                "value": 2
              },
              {
                "ref": {
                  "input": "keep_intermediate"
                },
                "value": true
              },
              {
                "ref": {
                  "input": "qualified_quality_phred"
                },
                "value": 15
              },
              {
                "ref": {
                  "input": "length_required"
                },
                "value": 10
              },
              {
                "ref": {
                  "input": "detect_adapter_for_pe"
                },
                "value": true
              }
            ]
          }
        ],
        "results": [
          "run-tree",
          "raw-qc",
          "project-report",
          "multiqc",
          "report-evidence",
          "input-audit",
          "clean-products",
          "clean-file-list",
          "retained-json",
          "completion",
          "diagnostics"
        ],
        "evidence": [
          "https://github.com/taffish/ngs-qc-flow/blob/7521db5229ddcfa28a286bf4096f4788b7d350aa/docs/help.md#L9-L69",
          "https://github.com/taffish/ngs-qc-flow/blob/7521db5229ddcfa28a286bf4096f4788b7d350aa/src/main.taf#L463-L638"
        ]
      },
      {
        "key": "single-raw",
        "level": "basic",
        "kind": "analysis",
        "label": "Check raw reads for one direct single-end sample",
        "doc": "Provide S2.fastq with no second read file. Choose this for raw QC and the aggregate report. The standard clean directories do not contain cleaned read products. Start at 04_reports/ngs_qc_report.html inside this run directory.",
        "context": {
          "stdin": "unused",
          "doc": "Supply readable files. The Flow does not read FASTQ from stdin."
        },
        "inputs": [
          {
            "input": "reads1"
          },
          {
            "input": "sample"
          },
          {
            "input": "outdir"
          },
          {
            "input": "threads"
          },
          {
            "input": "clean"
          },
          {
            "input": "keep_intermediate"
          },
          {
            "input": "extra_fastqc_args"
          },
          {
            "input": "extra_multiqc_args"
          }
        ],
        "common": [
          {
            "input": "reads1"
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
            "key": "select-single",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "reads1"
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "reads2"
                    }
                  }
                }
              ]
            },
            "doc": "Choose the source and read layout for this usage.",
            "severity": "error",
            "evidence": [
              "https://github.com/taffish/ngs-qc-flow/blob/7521db5229ddcfa28a286bf4096f4788b7d350aa/docs/help.md#L19-L34"
            ]
          },
          {
            "key": "select-raw",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "clean"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "clean"
                  },
                  "value": false
                }
              ]
            },
            "doc": "Leave cleaning off for this raw-only usage.",
            "severity": "error",
            "evidence": [
              "https://github.com/taffish/ngs-qc-flow/blob/7521db5229ddcfa28a286bf4096f4788b7d350aa/docs/help.md#L28-L34"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Prepare the readable example files under fixtures/. Provide S2.fastq with no second read file. Start with no qc-single-raw directory.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "reads1"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/S2.fastq"
                }
              },
              {
                "ref": {
                  "input": "sample"
                },
                "value": "S2"
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "qc-single-raw"
              }
            ]
          }
        ],
        "results": [
          "run-tree",
          "raw-qc",
          "project-report",
          "multiqc",
          "report-evidence",
          "input-audit",
          "clean-file-list",
          "retained-json",
          "completion",
          "diagnostics"
        ],
        "evidence": [
          "https://github.com/taffish/ngs-qc-flow/blob/7521db5229ddcfa28a286bf4096f4788b7d350aa/docs/help.md#L9-L69",
          "https://github.com/taffish/ngs-qc-flow/blob/7521db5229ddcfa28a286bf4096f4788b7d350aa/src/main.taf#L463-L638"
        ]
      },
      {
        "key": "single-clean",
        "level": "basic",
        "kind": "analysis",
        "label": "Clean and check one direct single-end sample",
        "doc": "Provide S2.fastq with no second read file. Inspect raw QC, generate cleaned reads with fastp and compare the before/after reports. Start at 04_reports/ngs_qc_report.html inside this run directory.",
        "context": {
          "stdin": "unused",
          "doc": "Supply readable files. The Flow does not read FASTQ from stdin."
        },
        "inputs": [
          {
            "input": "reads1"
          },
          {
            "input": "sample"
          },
          {
            "input": "outdir"
          },
          {
            "input": "threads"
          },
          {
            "input": "clean"
          },
          {
            "input": "keep_intermediate"
          },
          {
            "input": "extra_fastqc_args"
          },
          {
            "input": "extra_multiqc_args"
          },
          {
            "input": "qualified_quality_phred"
          },
          {
            "input": "length_required"
          },
          {
            "input": "extra_fastp_args"
          }
        ],
        "common": [
          {
            "input": "reads1"
          },
          {
            "input": "sample"
          },
          {
            "input": "outdir"
          },
          {
            "input": "clean"
          }
        ],
        "rules": [
          {
            "key": "select-single",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "reads1"
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "reads2"
                    }
                  }
                }
              ]
            },
            "doc": "Choose the source and read layout for this usage.",
            "severity": "error",
            "evidence": [
              "https://github.com/taffish/ngs-qc-flow/blob/7521db5229ddcfa28a286bf4096f4788b7d350aa/docs/help.md#L19-L34"
            ]
          },
          {
            "key": "select-clean",
            "assert": {
              "op": "eq",
              "ref": {
                "input": "clean"
              },
              "value": true
            },
            "doc": "Enable cleaning for this usage.",
            "severity": "error",
            "evidence": [
              "https://github.com/taffish/ngs-qc-flow/blob/7521db5229ddcfa28a286bf4096f4788b7d350aa/docs/help.md#L28-L34"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Prepare the readable example files under fixtures/. Provide S2.fastq with no second read file. Start with no qc-single-clean directory.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "reads1"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/S2.fastq"
                }
              },
              {
                "ref": {
                  "input": "sample"
                },
                "value": "S2"
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "qc-single-clean"
              },
              {
                "ref": {
                  "input": "clean"
                },
                "value": true
              }
            ]
          }
        ],
        "results": [
          "run-tree",
          "raw-qc",
          "project-report",
          "multiqc",
          "report-evidence",
          "input-audit",
          "clean-products",
          "clean-file-list",
          "retained-json",
          "completion",
          "diagnostics"
        ],
        "evidence": [
          "https://github.com/taffish/ngs-qc-flow/blob/7521db5229ddcfa28a286bf4096f4788b7d350aa/docs/help.md#L9-L69",
          "https://github.com/taffish/ngs-qc-flow/blob/7521db5229ddcfa28a286bf4096f4788b7d350aa/src/main.taf#L463-L638"
        ]
      },
      {
        "key": "paired-raw",
        "level": "basic",
        "kind": "analysis",
        "label": "Check raw reads for one direct paired-end sample",
        "doc": "Provide P1_R1.fastq and its corresponding P1_R2.fastq. Choose this for raw QC and the aggregate report. The standard clean directories do not contain cleaned read products. Start at 04_reports/ngs_qc_report.html inside this run directory.",
        "context": {
          "stdin": "unused",
          "doc": "Supply readable files. The Flow does not read FASTQ from stdin."
        },
        "inputs": [
          {
            "input": "reads1"
          },
          {
            "input": "sample"
          },
          {
            "input": "reads2"
          },
          {
            "input": "outdir"
          },
          {
            "input": "threads"
          },
          {
            "input": "clean"
          },
          {
            "input": "keep_intermediate"
          },
          {
            "input": "extra_fastqc_args"
          },
          {
            "input": "extra_multiqc_args"
          }
        ],
        "common": [
          {
            "input": "reads1"
          },
          {
            "input": "sample"
          },
          {
            "input": "reads2"
          },
          {
            "input": "outdir"
          }
        ],
        "rules": [
          {
            "key": "select-paired",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "reads1"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "reads2"
                  }
                }
              ]
            },
            "doc": "Choose the source and read layout for this usage.",
            "severity": "error",
            "evidence": [
              "https://github.com/taffish/ngs-qc-flow/blob/7521db5229ddcfa28a286bf4096f4788b7d350aa/docs/help.md#L19-L34"
            ]
          },
          {
            "key": "select-raw",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "clean"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "clean"
                  },
                  "value": false
                }
              ]
            },
            "doc": "Leave cleaning off for this raw-only usage.",
            "severity": "error",
            "evidence": [
              "https://github.com/taffish/ngs-qc-flow/blob/7521db5229ddcfa28a286bf4096f4788b7d350aa/docs/help.md#L28-L34"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Prepare the readable example files under fixtures/. Provide P1_R1.fastq and its corresponding P1_R2.fastq. Start with no qc-paired-raw directory.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "reads1"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/P1_R1.fastq"
                }
              },
              {
                "ref": {
                  "input": "sample"
                },
                "value": "P1"
              },
              {
                "ref": {
                  "input": "reads2"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/P1_R2.fastq"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "qc-paired-raw"
              }
            ]
          }
        ],
        "results": [
          "run-tree",
          "raw-qc",
          "project-report",
          "multiqc",
          "report-evidence",
          "input-audit",
          "clean-file-list",
          "retained-json",
          "completion",
          "diagnostics"
        ],
        "evidence": [
          "https://github.com/taffish/ngs-qc-flow/blob/7521db5229ddcfa28a286bf4096f4788b7d350aa/docs/help.md#L9-L69",
          "https://github.com/taffish/ngs-qc-flow/blob/7521db5229ddcfa28a286bf4096f4788b7d350aa/src/main.taf#L463-L638"
        ]
      },
      {
        "key": "paired-clean",
        "level": "basic",
        "kind": "analysis",
        "label": "Clean and check one direct paired-end sample",
        "doc": "Provide P1_R1.fastq and its corresponding P1_R2.fastq. Inspect raw QC, generate cleaned reads with fastp and compare the before/after reports. Start at 04_reports/ngs_qc_report.html inside this run directory.",
        "context": {
          "stdin": "unused",
          "doc": "Supply readable files. The Flow does not read FASTQ from stdin."
        },
        "inputs": [
          {
            "input": "reads1"
          },
          {
            "input": "sample"
          },
          {
            "input": "reads2"
          },
          {
            "input": "outdir"
          },
          {
            "input": "threads"
          },
          {
            "input": "clean"
          },
          {
            "input": "keep_intermediate"
          },
          {
            "input": "extra_fastqc_args"
          },
          {
            "input": "extra_multiqc_args"
          },
          {
            "input": "qualified_quality_phred"
          },
          {
            "input": "length_required"
          },
          {
            "input": "extra_fastp_args"
          },
          {
            "input": "detect_adapter_for_pe"
          }
        ],
        "common": [
          {
            "input": "reads1"
          },
          {
            "input": "sample"
          },
          {
            "input": "reads2"
          },
          {
            "input": "outdir"
          },
          {
            "input": "clean"
          }
        ],
        "rules": [
          {
            "key": "select-paired",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "reads1"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "reads2"
                  }
                }
              ]
            },
            "doc": "Choose the source and read layout for this usage.",
            "severity": "error",
            "evidence": [
              "https://github.com/taffish/ngs-qc-flow/blob/7521db5229ddcfa28a286bf4096f4788b7d350aa/docs/help.md#L19-L34"
            ]
          },
          {
            "key": "select-clean",
            "assert": {
              "op": "eq",
              "ref": {
                "input": "clean"
              },
              "value": true
            },
            "doc": "Enable cleaning for this usage.",
            "severity": "error",
            "evidence": [
              "https://github.com/taffish/ngs-qc-flow/blob/7521db5229ddcfa28a286bf4096f4788b7d350aa/docs/help.md#L28-L34"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Prepare the readable example files under fixtures/. Provide P1_R1.fastq and its corresponding P1_R2.fastq. Start with no qc-paired-clean directory.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "reads1"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/P1_R1.fastq"
                }
              },
              {
                "ref": {
                  "input": "sample"
                },
                "value": "P1"
              },
              {
                "ref": {
                  "input": "reads2"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/P1_R2.fastq"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "qc-paired-clean"
              },
              {
                "ref": {
                  "input": "clean"
                },
                "value": true
              }
            ]
          },
          {
            "key": "tool-options",
            "doc": "Use the same readable matching pair. The three extra strings are passed as distinct launcher arguments and interpreted by the corresponding tools.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "reads1"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/P1_R1.fastq"
                }
              },
              {
                "ref": {
                  "input": "sample"
                },
                "value": "P1"
              },
              {
                "ref": {
                  "input": "reads2"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/P1_R2.fastq"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "qc-tool-options"
              },
              {
                "ref": {
                  "input": "clean"
                },
                "value": true
              },
              {
                "ref": {
                  "input": "extra_fastqc_args"
                },
                "value": "--noextract"
              },
              {
                "ref": {
                  "input": "extra_fastp_args"
                },
                "value": "--dont_overwrite"
              },
              {
                "ref": {
                  "input": "extra_multiqc_args"
                },
                "value": "--title Example-QC"
              }
            ]
          }
        ],
        "results": [
          "run-tree",
          "raw-qc",
          "project-report",
          "multiqc",
          "report-evidence",
          "input-audit",
          "clean-products",
          "clean-file-list",
          "retained-json",
          "completion",
          "diagnostics"
        ],
        "evidence": [
          "https://github.com/taffish/ngs-qc-flow/blob/7521db5229ddcfa28a286bf4096f4788b7d350aa/docs/help.md#L9-L69",
          "https://github.com/taffish/ngs-qc-flow/blob/7521db5229ddcfa28a286bf4096f4788b7d350aa/src/main.taf#L463-L638"
        ]
      }
    ],
    "results": [
      {
        "key": "run-tree",
        "label": "Open the run directory",
        "doc": "--outdir contains 00_inputs/, 01_logs/, 02_intermediate/, 03_results/, 04_reports/ and run.manifest.json. Check 01_logs/flow.log and 01_logs/steps/ after an error. The output path may already contain partial files after a failed run. Start with 04_reports/ngs_qc_report.html.",
        "kind": "directory",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/ngs-qc-flow/blob/7521db5229ddcfa28a286bf4096f4788b7d350aa/src/main.taf#L295-L339"
        ],
        "output": "run_directory"
      },
      {
        "key": "raw-qc",
        "label": "Inspect raw-read quality",
        "doc": "Read 03_results/raw_seqkit/raw_fastq_stats.tsv and each sample’s FastQC HTML/ZIP reports under 03_results/raw_fastqc/<sample_id>/. This stage runs for both raw and cleaning modes.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/ngs-qc-flow/blob/7521db5229ddcfa28a286bf4096f4788b7d350aa/src/main.taf#L463-L506"
        ]
      },
      {
        "key": "project-report",
        "label": "Open the standalone project QC report",
        "doc": "Open 04_reports/ngs_qc_report.html first. This release embeds native MultiQC and raw FastQC pages. Cleaning also makes clean FastQC and fastp pages available. The report bundles fastp Plotly support. See embedded_html_reports.tsv and quality_gates.tsv when a native page still refers to external rendering resources.",
        "kind": "file",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/ngs-qc-flow/blob/7521db5229ddcfa28a286bf4096f4788b7d350aa/src/main.taf#L726-L749",
          "https://github.com/taffish/ngs-qc-flow/blob/7521db5229ddcfa28a286bf4096f4788b7d350aa/src/main.taf#L805-L852",
          "https://github.com/taffish/ngs-qc-flow/blob/7521db5229ddcfa28a286bf4096f4788b7d350aa/src/main.taf#L878-L902"
        ]
      },
      {
        "key": "multiqc",
        "label": "Inspect the native MultiQC report",
        "doc": "Open 04_reports/multiqc_report.html for the original MultiQC output. The Flow renames multiqc_report_data/ to multiqc_data/ within 04_reports/ if the former exists and the latter is absent.",
        "kind": "file",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/ngs-qc-flow/blob/7521db5229ddcfa28a286bf4096f4788b7d350aa/src/main.taf#L626-L637"
        ]
      },
      {
        "key": "report-evidence",
        "label": "Inspect the report evidence and status files",
        "doc": "In 04_reports/, html_reports.tsv and embedded_html_reports.tsv index native pages. report_files.tsv lists report files and report.manifest.json records the report contract. quality_gates.tsv and module_status.tsv describe workflow and report checks. Consult parameters.tsv, warnings.tsv, methods_summary.tsv, glossary.tsv and report_template_version.txt to interpret the run. A warning about external HTML resources concerns viewing that page.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/ngs-qc-flow/blob/7521db5229ddcfa28a286bf4096f4788b7d350aa/src/main.taf#L726-L745",
          "https://github.com/taffish/ngs-qc-flow/blob/7521db5229ddcfa28a286bf4096f4788b7d350aa/src/main.taf#L877-L932"
        ]
      },
      {
        "key": "input-audit",
        "label": "Check inputs and provenance",
        "doc": "00_inputs/samples.normalized.tsv and input_files.tsv identify the source FASTQs. Read 04_reports/flow_summary.tsv for sample layouts and result paths, commands.sh for the tool commands, versions.tsv for pins and methods.txt for the method. run.manifest.json records parameters, input samples, dependencies and output paths. The manifest records the seven advanced step arguments separately from the ordinary parameters.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/ngs-qc-flow/blob/7521db5229ddcfa28a286bf4096f4788b7d350aa/src/main.taf#L1283-L1342"
        ]
      },
      {
        "key": "clean-products",
        "label": "Locate cleaned reads and QC",
        "doc": "Under 03_results/clean_fastq/ a single-end sample yields <id>.clean.fastq.gz; a paired sample yields <id>_R1.clean.fastq.gz and <id>_R2.clean.fastq.gz. For a mixed table, check these generated filenames across all samples so the SE and PE files stay distinct. 03_results/fastp/ contains per-sample .fastp.html/.fastp.json. Read clean_seqkit/clean_fastq_stats.tsv and clean_fastqc/<id>/ under 03_results/ for QC of the cleaned reads.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/ngs-qc-flow/blob/7521db5229ddcfa28a286bf4096f4788b7d350aa/src/main.taf#L512-L621"
        ],
        "when": {
          "op": "eq",
          "ref": {
            "input": "clean"
          },
          "value": true
        }
      },
      {
        "key": "clean-file-list",
        "label": "Inspect the clean-file list",
        "doc": "02_intermediate/clean_files.tsv remains in both modes. Raw-only runs write the header; cleaning adds one row per cleaned read file. Generated step scripts in this directory also remain available after success.",
        "kind": "file",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/ngs-qc-flow/blob/7521db5229ddcfa28a286bf4096f4788b7d350aa/src/main.taf#L507-L570"
        ]
      },
      {
        "key": "retained-json",
        "label": "Inspect the retained sample helper",
        "doc": "02_intermediate/samples.json remains after successful completion when --keep-intermediate is enabled. Other intermediate files remain by default, including clean_files.tsv, step_scripts/, html_reports.candidates.tsv, html_reports.sources.tsv and html_bundles/. Cleaning also writes the bundled Plotly library to this directory.",
        "kind": "file",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/ngs-qc-flow/blob/7521db5229ddcfa28a286bf4096f4788b7d350aa/src/main.taf#L1344-L1346",
          "https://github.com/taffish/ngs-qc-flow/blob/7521db5229ddcfa28a286bf4096f4788b7d350aa/src/main.taf#L726-L749"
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
        "label": "Find the completed run",
        "doc": "On success stdout prints ngs-qc-flow complete: followed by the chosen output directory. Open 04_reports/ngs_qc_report.html inside it.",
        "kind": "stdout",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/ngs-qc-flow/blob/7521db5229ddcfa28a286bf4096f4788b7d350aa/src/main.taf#L1344-L1349"
        ]
      },
      {
        "key": "diagnostics",
        "label": "Read progress and errors",
        "doc": "Progress and Flow errors use stderr. Once initialized, 01_logs/flow.log records steps. Each tool sends its output and diagnostics to 01_logs/steps/<step>.log. A failed tool step propagates its status.",
        "kind": "stderr",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/ngs-qc-flow/blob/7521db5229ddcfa28a286bf4096f4788b7d350aa/src/main.taf#L239-L257"
        ]
      }
    ],
    "coverage": {
      "rules": "partial",
      "scenarios": "partial",
      "results": "partial",
      "bindings": "partial",
      "basis": "The six analysis usages cover input layout and raw-only versus cleaned outputs. The Flow checks the two fastp thresholds only in cleaning mode. The paired-end detection option has no effect for a single-end sample or for raw-only QC. File contents, table-row constraints, new path state and downstream option semantics require additional checks. Optional native step blocks are outside structured binding. Legacy extras precede the matching step block, and MultiQC appends a fixed HTML filename."
    }
  }
}
