{
  "cwlVersion": "v1.2",
  "$namespaces": {
    "taffish": "https://taffish.com/ns/cwl#"
  },
  "taffish:profile": "help-v1-draft5",
  "taffish:app": {
    "name": "rnaseq-yeast-get-data",
    "command": "taf-rnaseq-yeast-get-data",
    "version": "0.1.0-r1",
    "repository": "https://github.com/taffish/rnaseq-yeast-get-data"
  },
  "taffish:revision": 1,
  "taffish:status": "ready",
  "taffish:entryCoverage": "complete",
  "taffish:entryBasis": "One callable packaged Flow command handles seven preparation stages through --stage. It has no subcommands.",
  "taffish:baseLanguage": "en",
  "class": "CommandLineTool",
  "id": "#main",
  "baseCommand": [
    "taf-rnaseq-yeast-get-data"
  ],
  "label": "Prepare yeast RNA-seq teaching datasets",
  "doc": "Prepare resources for the fixed yeast WT/SNF2 RNA-seq cohort (12 samples per condition). Begin with an offline plan. Choose a data stage to populate its named package, or continue in a dedicated directory. There are no positional data arguments, stdin inputs or sample uploads. The public launcher has -h/--help, -v/--version, --compile, and -- to end wrapper control parsing. Its packaged help lists nine business options. The fixed source additionally accepts --profile. The released scripts/run-streaming.sh helper compiles the same source after changing to the App directory, so relative native output paths there are relative to that directory. The description binds the public launcher.",
  "inputs": [
    {
      "id": "outdir",
      "type": "string",
      "label": "Dataset destination",
      "doc": "Purpose: Create the directory that will hold the source plan, stage products and preparation records.\nValue: One writable output path. In portable CWL use a fresh simple child name such as yeast-plan so the runner can return the resulting Directory. The native launcher also accepts a path on the local filesystem.\nIf omitted: The launcher requires --outdir or -o.\nConditions: Use a dedicated path. An existing directory needs --resume true or --force true. A plain string does not stage an existing directory into a CWL job. For native continuation, run in the filesystem that contains the earlier directory.\nExample: Use yeast-plan for the offline plan. To extend a native run, supply its exact previous destination.",
      "inputBinding": {
        "position": 1,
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
      "id": "stage",
      "type": [
        "null",
        {
          "type": "enum",
          "symbols": [
            "plan",
            "metadata",
            "counts",
            "reference",
            "genesets",
            "fastq",
            "all"
          ]
        }
      ],
      "label": "Preparation stage",
      "doc": "Purpose: Choose which resources to prepare and which external sources may be read.\nValue: plan writes the selection and source plan. metadata resolves accessions. counts retrieves metadata then builds counts. reference prepares the SGD assembly and annotation. genesets derives gene sets and a background. fastq produces sampled reads. all runs the five data stages in order.\nIf omitted: The launcher uses plan and performs no transfer.\nConditions: Non-plan stages may fetch external sources. genesets obtains the reference and counts if its inputs are missing. fastq first builds metadata if its accession table is missing. No stage consumes stdin or a user-supplied data argument.\nExample: Set reference for the FASTA, its .fai and the matching feature-only GFF3.",
      "inputBinding": {
        "position": 2,
        "prefix": "--stage"
      },
      "taffish:cli": {
        "long": "--stage",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "plan"
      }
    },
    {
      "id": "profile",
      "type": [
        "null",
        {
          "type": "enum",
          "symbols": [
            "standard",
            "lite"
          ]
        }
      ],
      "label": "Recorded preparation profile",
      "doc": "Purpose: Label the run in its manifest, log and summary.\nValue: Use standard or lite. Both use the same fixed replicate list and the same sources in this release.\nIf omitted: The launcher records standard.\nConditions: The tagged source accepts this option although the packaged help omits it. Neither name reduces the number of planned samples or requested reads. Use the FASTQ-specific limit and read target to size a trial.\nExample: Set lite in the plan example and inspect the profile in run.manifest.json alongside the 24 rows in 00_inputs/selected_replicates.tsv.",
      "inputBinding": {
        "position": 3,
        "prefix": "--profile"
      },
      "taffish:cli": {
        "long": "--profile",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "standard"
      }
    },
    {
      "id": "reads_per_sample",
      "type": "long?",
      "label": "Requested reads per sampled FASTQ",
      "doc": "Purpose: Set the target read count for each newly sampled single-end biological sample.\nValue: A positive whole number of reads per sample, passed to SeqKit sample -n after the lane files are merged.\nIf omitted: The native target is 500000 reads per sample.\nConditions: Validated in every stage and used by fastq or all. A target is not a guarantee of an exact read count. Check expected/fastq_stats.tsv in the FASTQ package. A resumed gzip-valid final file is reused without comparing this setting.\nExample: Use 5 with --limit-samples 1 for the single-sample teaching trial.",
      "inputBinding": {
        "position": 4,
        "prefix": "--reads-per-sample"
      },
      "taffish:cli": {
        "long": "--reads-per-sample",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "500000 reads"
      }
    },
    {
      "id": "seed",
      "type": "long?",
      "label": "Seed for sampling the merged reads",
      "doc": "Purpose: Pass a seed to SeqKit when sampling a new final FASTQ.\nValue: A nonnegative whole number. Zero is accepted by the Flow and forwarded as 0.\nIf omitted: The native seed is 20260522.\nConditions: Used by fastq or all on samples that need generation. Changing it does not resample a gzip-valid file during a normal resume. No reproducibility across SeqKit builds or backends is established here.\nExample: Use 0 for the one-sample FASTQ example.",
      "inputBinding": {
        "position": 5,
        "prefix": "--seed"
      },
      "taffish:cli": {
        "long": "--seed",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "20260522"
      }
    },
    {
      "id": "threads",
      "type": "long?",
      "label": "Thread budget recorded for the run",
      "doc": "Purpose: Record a requested thread count in the manifest and progress log.\nValue: A positive whole number of threads, written with --threads or -t.\nIf omitted: The launcher records 4.\nConditions: This packaging revision reserves the value. Its native commands do not pass it to SeqKit or start parallel lane downloads. It is validated even during plan.\nExample: Set 2 for the labelled plan and inspect parameters.threads in run.manifest.json.",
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
        "doc": "4 threads"
      }
    },
    {
      "id": "limit_samples",
      "type": "long?",
      "label": "Maximum number of biological samples to process for reads",
      "doc": "Purpose: Limit the number of distinct samples processed by the FASTQ step, in first-occurrence order in source_accessions.tsv.\nValue: A nonnegative whole number of samples. Zero processes every distinct sample in that table.\nIf omitted: The native value is 0, so there is no FASTQ sample cap.\nConditions: Only fastq and the FASTQ portion of all use this limit. The fixed plan, metadata selection and count matrix still cover the full cohort. On resume, older reads may remain in the directory and statistics can include them.\nExample: Use 1 to generate reads for the first available sample while retaining the 24-row selection.",
      "inputBinding": {
        "position": 7,
        "prefix": "--limit-samples"
      },
      "taffish:cli": {
        "long": "--limit-samples",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "0 (all available FASTQ samples)"
      }
    },
    {
      "id": "force",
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
      "label": "Refresh managed files in an existing destination",
      "doc": "Purpose: Permit an existing directory and force the active stage to refresh managed downloads or regenerate products where its code checks force.\nValue: Pass the literal word true or false after --force. Both spellings take a value.\nIf omitted: The launcher uses false.\nConditions: true can overwrite cache and output files without deleting the entire directory. With both force and resume true, forced download or regeneration still takes effect in the applicable steps. Unrelated files and old unselected sample products can persist. A failed refresh may leave partial results.\nExample: Use --force true for an intentional refresh of the teaching plan. A plain --force lacks the required value.",
      "inputBinding": {
        "position": 8,
        "prefix": "--force"
      },
      "taffish:cli": {
        "long": "--force",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "false"
      }
    },
    {
      "id": "resume",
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
      "label": "Continue in the same working directory",
      "doc": "Purpose: Allow the selected stage to reuse an earlier run directory and eligible cached data.\nValue: Pass the literal word true or false after --resume.\nIf omitted: The launcher uses false and ordinarily refuses an existing destination unless force is true.\nConditions: Use the native path to the original run. A gzip-valid final sample is accepted without checking seed or read target. Reference sequence IDs can match even when cached FASTA or GFF3 bytes differ from the archive. The run manifest, summary and command record are rewritten, and flow.log is appended. A portable CWL string cannot import an old run by itself.\nExample: After a native plan in yeast-continued, choose that directory, --stage metadata and --resume true.",
      "inputBinding": {
        "position": 9,
        "prefix": "--resume"
      },
      "taffish:cli": {
        "long": "--resume",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "false"
      }
    },
    {
      "id": "keep_lanes",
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
      "label": "Retain lane FASTQs and merged intermediate files",
      "doc": "Purpose: Keep the cached lane files and the merged FASTQ after sampling a biological sample.\nValue: Pass the literal word true or false after --keep-lanes.\nIf omitted: The launcher uses false and removes the sample lane directory and merged file after successful processing.\nConditions: Relevant during fastq or all and may require extra disk space. A gzip-valid existing final FASTQ can short-circuit processing before this cleanup or retention branch.\nExample: Use --keep-lanes true in the one-sample FASTQ trial, then inspect 02_intermediate/cache/lanes and 02_intermediate/merged_fastq.",
      "inputBinding": {
        "position": 10,
        "prefix": "--keep-lanes"
      },
      "taffish:cli": {
        "long": "--keep-lanes",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "false"
      }
    }
  ],
  "outputs": [
    {
      "id": "run_directory",
      "type": "Directory",
      "label": "Preparation directory",
      "doc": "Collect the complete named child directory, with its stage-specific products and provenance files. For an existing native directory see the continuation use.",
      "outputBinding": {
        "glob": "$(inputs.outdir)"
      }
    }
  ],
  "taffish:streams": {
    "stdout": {
      "role": "diagnostic",
      "doc": "Stage, sample, transfer, checksum and completion messages. The native Flow also appends its own progress messages to 01_logs/flow.log. Some launcher modes buffer output."
    },
    "stderr": {
      "role": "diagnostic",
      "doc": "Parameter, resource, dependency and integrity errors. A failure can leave some files in the destination."
    }
  },
  "taffish:coverage": {
    "inputs": "partial",
    "outputs": "partial",
    "missingInputs": [
      "Use -h/--help, -v/--version, --compile and -- as native launcher controls. The optional streaming helper is a separate script."
    ],
    "missingOutputs": [
      "Individual source, cache, intermediate, work log and result files are returned inside run_directory. Some products depend on the previously existing contents and source availability."
    ],
    "basis": "All ten business options, both short aliases, all seven stage values and native continuation are described against the fixed release."
  },
  "taffish:verification": [
    {
      "kind": "documentation",
      "result": "pass",
      "scope": [
        "Matched the tagged launcher, hidden sources, 10 options, seven stage branches, reports and package filenames. The release tests and small offline data exercise stage I/O. Live source availability and scientific validation are untested."
      ],
      "evidence": "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L1-L1715",
      "date": "2026-11-18"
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
        "key": "nonempty-destination",
        "severity": "error",
        "doc": "Use a nonempty destination for this directory-producing Flow.",
        "assert": {
          "op": "ne",
          "ref": {
            "input": "outdir"
          },
          "value": ""
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L268-L297"
        ]
      },
      {
        "key": "range-reads-per-sample",
        "severity": "error",
        "doc": "If supplied, reads per sample must be positive.",
        "assert": {
          "op": "gt",
          "ref": {
            "input": "reads_per_sample"
          },
          "value": 0
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L149-L157",
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L279-L290"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "reads_per_sample"
          }
        }
      },
      {
        "key": "range-seed",
        "severity": "error",
        "doc": "If supplied, seed must be nonnegative.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "seed"
          },
          "value": 0
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L149-L157",
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L279-L290"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "seed"
          }
        }
      },
      {
        "key": "range-threads",
        "severity": "error",
        "doc": "If supplied, threads must be positive.",
        "assert": {
          "op": "gt",
          "ref": {
            "input": "threads"
          },
          "value": 0
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L149-L157",
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L279-L290"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "threads"
          }
        }
      },
      {
        "key": "range-limit-samples",
        "severity": "error",
        "doc": "If supplied, limit samples must be nonnegative.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "limit_samples"
          },
          "value": 0
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L149-L157",
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L279-L290"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "limit_samples"
          }
        }
      }
    ],
    "scenarios": [
      {
        "key": "plan",
        "label": "Write the offline selection and download plan",
        "doc": "Choose this before acquiring any resources. It lists the fixed 12 WT and 12 SNF2 replicates, the sources and the planned packages. Starting this stage creates directories and provenance files. A fresh plan has zero lanes and zero generated FASTQs.",
        "level": "basic",
        "kind": "generation",
        "context": {
          "stdin": "unused",
          "doc": "No input files, network transfer or stdin. Supply a new writable destination. Leaving stage absent selects plan."
        },
        "inputs": [
          {
            "input": "outdir"
          },
          {
            "input": "stage"
          },
          {
            "input": "profile"
          },
          {
            "input": "threads"
          },
          {
            "input": "limit_samples"
          },
          {
            "input": "force"
          },
          {
            "input": "resume"
          }
        ],
        "common": [
          {
            "input": "outdir"
          }
        ],
        "rules": [
          {
            "key": "select-plan",
            "severity": "error",
            "doc": "Omit stage or select plan to write the offline plan.",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "stage"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "stage"
                  },
                  "value": "plan"
                }
              ]
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L1-L47",
              "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L1669-L1685",
              "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/docs/help.md"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "fresh-plan",
            "doc": "Supply just the fresh child name. Read the listed 24 biological samples and seven source URLs. The four data products are missing in a clean plan.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "yeast-plan"
              }
            ]
          },
          {
            "key": "labelled-plan",
            "doc": "Record the lite label, two reserved threads and a nominal one-sample FASTQ cap. The fresh plan still lists 24 samples and downloads nothing.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "yeast-lite-plan"
              },
              {
                "ref": {
                  "input": "stage"
                },
                "value": "plan"
              },
              {
                "ref": {
                  "input": "profile"
                },
                "value": "lite"
              },
              {
                "ref": {
                  "input": "threads"
                },
                "value": 2
              },
              {
                "ref": {
                  "input": "limit_samples"
                },
                "value": 1
              },
              {
                "ref": {
                  "input": "force"
                },
                "value": "false"
              },
              {
                "ref": {
                  "input": "resume"
                },
                "value": "false"
              }
            ]
          }
        ],
        "results": [
          "tree",
          "plan-files",
          "audit",
          "progress",
          "diagnostics",
          "reuse"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L1-L47",
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L1669-L1685",
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/docs/help.md",
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L1-L21"
        ]
      },
      {
        "key": "metadata",
        "label": "Build the source accession and sample tables",
        "doc": "Choose this to map the 24 selected biological samples to ENA lanes and produce the single-end sample and metadata tables before fetching reads. The source check counts distinct samples and total lanes. Membership in samples.tsv describes a planned read path.",
        "level": "basic",
        "kind": "generation",
        "context": {
          "stdin": "unused",
          "doc": "No local input argument or stdin. Supply a new output name, or use native continuation. The ENA read-run table, the pinned author mapping and the excluded-replicate list must be reachable or cached."
        },
        "inputs": [
          {
            "input": "outdir"
          },
          {
            "input": "stage"
          },
          {
            "input": "profile"
          },
          {
            "input": "threads"
          },
          {
            "input": "force"
          },
          {
            "input": "resume"
          }
        ],
        "common": [
          {
            "input": "outdir"
          },
          {
            "input": "stage"
          }
        ],
        "rules": [
          {
            "key": "select-metadata",
            "severity": "error",
            "doc": "Set stage to metadata for this use.",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "stage"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "stage"
                  },
                  "value": "metadata"
                }
              ]
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L653-L760",
              "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L1678-L1691",
              "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/docs/help.md"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "map-samples",
            "doc": "Use a fresh destination and the release’s ENA and author sources. Look for 24 sample rows and 168 lane rows. Reads remain ungenerated.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "yeast-metadata"
              },
              {
                "ref": {
                  "input": "stage"
                },
                "value": "metadata"
              }
            ]
          }
        ],
        "results": [
          "tree",
          "plan-files",
          "audit",
          "progress",
          "diagnostics",
          "reuse",
          "accessions"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L653-L760",
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L1678-L1691",
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/docs/help.md"
        ]
      },
      {
        "key": "counts",
        "label": "Build the 12-by-12-cohort gene count table",
        "doc": "Choose this for a gene-by-sample matrix with 12 WT and 12 SNF2 sample columns. The public counts stage runs metadata first, then selects one count file for each of the 24 samples, fills an absent gene/sample combination with zero, and sorts gene rows.",
        "level": "basic",
        "kind": "generation",
        "context": {
          "stdin": "unused",
          "doc": "No stdin or positional files. ENA and author metadata plus both profDGE48 count archives must be available or already cached. This stage does not require sampled FASTQ files."
        },
        "inputs": [
          {
            "input": "outdir"
          },
          {
            "input": "stage"
          },
          {
            "input": "profile"
          },
          {
            "input": "threads"
          },
          {
            "input": "force"
          },
          {
            "input": "resume"
          }
        ],
        "common": [
          {
            "input": "outdir"
          },
          {
            "input": "stage"
          }
        ],
        "rules": [
          {
            "key": "select-counts",
            "severity": "error",
            "doc": "Set stage to counts for this use.",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "stage"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "stage"
                  },
                  "value": "counts"
                }
              ]
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L761-L985",
              "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L1685-L1693",
              "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/docs/help.md"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "cohort-matrix",
            "doc": "With the pinned author count archives and release metadata available, open the TSV under the counts package. A complete selection has 24 sample columns in addition to gene_id.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "yeast-counts"
              },
              {
                "ref": {
                  "input": "stage"
                },
                "value": "counts"
              }
            ]
          }
        ],
        "results": [
          "tree",
          "plan-files",
          "audit",
          "progress",
          "diagnostics",
          "reuse",
          "accessions",
          "counts-matrix"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L761-L985",
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L1685-L1693",
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/docs/help.md"
        ]
      },
      {
        "key": "reference",
        "label": "Prepare the matching genome and annotation",
        "doc": "Choose this for the genome FASTA, its .fai and the feature-only annotation. A fresh directory or a forced reference run derives the FASTA from the archive annotation's embedded sequence block. When resuming, an older feature-only GFF3 and FASTA can be retained if their sequence IDs are compatible. Read the reference result cards before attributing existing files to the archive.",
        "level": "basic",
        "kind": "generation",
        "context": {
          "stdin": "unused",
          "doc": "No stdin or submitted input path. The fixed SGD tarball must contain the named raw FASTA and annotation GFF members, including the annotation's embedded FASTA. This stage needs no count or read data."
        },
        "inputs": [
          {
            "input": "outdir"
          },
          {
            "input": "stage"
          },
          {
            "input": "profile"
          },
          {
            "input": "threads"
          },
          {
            "input": "force"
          },
          {
            "input": "resume"
          }
        ],
        "common": [
          {
            "input": "outdir"
          },
          {
            "input": "stage"
          }
        ],
        "rules": [
          {
            "key": "select-reference",
            "severity": "error",
            "doc": "Set stage to reference for this use.",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "stage"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "stage"
                  },
                  "value": "reference"
                }
              ]
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L986-L1214",
              "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L1686-L1698",
              "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/docs/help.md"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "matched-reference",
            "doc": "Start in a new directory with the fixed SGD archive. Open its derived FASTA, .fai and feature-only GFF3 under the reference package. The sequence IDs in this fresh FASTA come from the GFF3's embedded sequence block.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "yeast-reference"
              },
              {
                "ref": {
                  "input": "stage"
                },
                "value": "reference"
              }
            ]
          }
        ],
        "results": [
          "tree",
          "plan-files",
          "audit",
          "progress",
          "diagnostics",
          "reuse",
          "assembly",
          "annotation"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L986-L1214",
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L1686-L1698",
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/docs/help.md",
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L1047-L1167"
        ]
      },
      {
        "key": "genesets",
        "label": "Build GO gene sets and a background gene list",
        "doc": "Choose this for the BP, MF, CC and combined GMT files. The GO annotation comes from the yeast GFF3. The background is derived separately from the gene IDs in the count matrix, so a gene may be present in the background with no term annotation.",
        "level": "basic",
        "kind": "generation",
        "context": {
          "stdin": "unused",
          "doc": "No stdin or positional files. The stage reads the feature GFF3, the selected count matrix and go-basic.obo. A missing or empty GFF3 invokes reference. A missing or empty matrix invokes the internal counts preparer. Nonempty inputs skip their prerequisite stage even when force is true. A fresh run can fetch those sources. Preserve the checksum of go-basic.obo because its URL follows the current release."
        },
        "inputs": [
          {
            "input": "outdir"
          },
          {
            "input": "stage"
          },
          {
            "input": "profile"
          },
          {
            "input": "threads"
          },
          {
            "input": "force"
          },
          {
            "input": "resume"
          }
        ],
        "common": [
          {
            "input": "outdir"
          },
          {
            "input": "stage"
          }
        ],
        "rules": [
          {
            "key": "select-genesets",
            "severity": "error",
            "doc": "Set stage to genesets for this use.",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "stage"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "stage"
                  },
                  "value": "genesets"
                }
              ]
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L1215-L1504",
              "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L1688-L1700",
              "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/docs/help.md"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "go-resources",
            "doc": "From a new directory supply access to the SGD archive, both count archives from the study authors, the pinned exclusion list and go-basic.obo. Check the gene-set index and background along with the four GMT files.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "yeast-genesets"
              },
              {
                "ref": {
                  "input": "stage"
                },
                "value": "genesets"
              }
            ]
          }
        ],
        "results": [
          "tree",
          "plan-files",
          "audit",
          "progress",
          "diagnostics",
          "reuse",
          "sets",
          "background",
          "counts-matrix",
          "annotation",
          "assembly"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L1215-L1504",
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L1688-L1700",
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/docs/help.md"
        ]
      },
      {
        "key": "fastq",
        "label": "Generate sampled reads for selected biological samples",
        "doc": "Choose this to fetch or reuse lane FASTQs, combine their gzip members, and sample single-end reads. Expected byte counts guide cache reuse and partial transfers. This release logs the size of a fresh transfer and checks MD5 when the accession supplies one. To try one sample set limit_samples to 1. See generated_samples.tsv for this invocation and expected/fastq_stats.tsv for the reads directory.",
        "level": "basic",
        "kind": "generation",
        "context": {
          "stdin": "unused",
          "doc": "No stdin or positional files. A missing or empty accession table triggers metadata. A nonempty old accession table is used directly, even with force true. If it was provided alone, the stage need not create samples.tsv or metadata.tsv. The pinned SeqKit wrapper must be available for sampling and stats. Reads are fetched when absent."
        },
        "inputs": [
          {
            "input": "outdir"
          },
          {
            "input": "stage"
          },
          {
            "input": "profile"
          },
          {
            "input": "reads_per_sample"
          },
          {
            "input": "seed"
          },
          {
            "input": "threads"
          },
          {
            "input": "limit_samples"
          },
          {
            "input": "force"
          },
          {
            "input": "resume"
          },
          {
            "input": "keep_lanes"
          }
        ],
        "common": [
          {
            "input": "outdir"
          },
          {
            "input": "stage"
          }
        ],
        "rules": [
          {
            "key": "select-fastq",
            "severity": "error",
            "doc": "Set stage to fastq for this use.",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "stage"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "stage"
                  },
                  "value": "fastq"
                }
              ]
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L1505-L1657",
              "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L1693-L1703",
              "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/docs/help.md"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "one-sample",
            "doc": "Take the first biological sample in the accession table with a target of five reads, seed zero and retained lane files. Inspect generated_samples.tsv, expected/fastq_stats.tsv and the cache.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "yeast-read-trial"
              },
              {
                "ref": {
                  "input": "stage"
                },
                "value": "fastq"
              },
              {
                "ref": {
                  "input": "reads_per_sample"
                },
                "value": 5
              },
              {
                "ref": {
                  "input": "seed"
                },
                "value": 0
              },
              {
                "ref": {
                  "input": "limit_samples"
                },
                "value": 1
              },
              {
                "ref": {
                  "input": "keep_lanes"
                },
                "value": "true"
              }
            ]
          }
        ],
        "results": [
          "tree",
          "plan-files",
          "audit",
          "progress",
          "diagnostics",
          "reuse",
          "accessions",
          "reads",
          "processed",
          "cache"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L1505-L1657",
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L1693-L1703",
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/docs/help.md"
        ]
      },
      {
        "key": "all",
        "label": "Prepare all four dataset packages",
        "doc": "Choose this to run metadata, counts, reference, genesets and fastq in sequence. For a small read trial on the full cohort, set the number of reads and the FASTQ sample limit. The counts, reference and gene-set stages still prepare their normal products.",
        "level": "basic",
        "kind": "generation",
        "context": {
          "stdin": "unused",
          "doc": "No stdin or external path argument. Supply a writable destination and access to all selected sources or a sufficient cache, including resources for the SeqKit step. A partial failure can leave usable intermediate files."
        },
        "inputs": [
          {
            "input": "outdir"
          },
          {
            "input": "stage"
          },
          {
            "input": "profile"
          },
          {
            "input": "reads_per_sample"
          },
          {
            "input": "seed"
          },
          {
            "input": "threads"
          },
          {
            "input": "limit_samples"
          },
          {
            "input": "force"
          },
          {
            "input": "resume"
          },
          {
            "input": "keep_lanes"
          }
        ],
        "common": [
          {
            "input": "outdir"
          },
          {
            "input": "stage"
          }
        ],
        "rules": [
          {
            "key": "select-all",
            "severity": "error",
            "doc": "Set stage to all for this use.",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "stage"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "stage"
                  },
                  "value": "all"
                }
              ]
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L1505-L1546",
              "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L1698-L1710",
              "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/docs/help.md"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "four-packages",
            "doc": "Prepare all four packages with an explicit one-sample FASTQ trial and five requested reads. The metadata and count matrix still describe all 24 selected biological samples. Check the stage summary and the actual FASTQ statistics.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "yeast-all"
              },
              {
                "ref": {
                  "input": "stage"
                },
                "value": "all"
              },
              {
                "ref": {
                  "input": "reads_per_sample"
                },
                "value": 5
              },
              {
                "ref": {
                  "input": "limit_samples"
                },
                "value": 1
              },
              {
                "ref": {
                  "input": "keep_lanes"
                },
                "value": "false"
              }
            ]
          }
        ],
        "results": [
          "tree",
          "plan-files",
          "audit",
          "progress",
          "diagnostics",
          "reuse",
          "accessions",
          "counts-matrix",
          "assembly",
          "annotation",
          "sets",
          "background",
          "reads",
          "processed",
          "cache"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L1505-L1546",
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L1698-L1710",
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/docs/help.md"
        ]
      },
      {
        "key": "continue-existing",
        "label": "Continue or refresh a previous native preparation",
        "doc": "Choose this when a dedicated directory already contains a run. Supply its path and an explicit true value for resume or force. Choose the next stage. Inspect the existing contents and previous parameters first, particularly before reusing a sampled FASTQ. For a full clean dataset choose a new directory. In the reference stage, a matching sequence ID can permit reuse of different sequence bytes.",
        "level": "basic",
        "kind": "generation",
        "context": {
          "stdin": "unused",
          "doc": "Run in the same native filesystem as the previous output. A plain CWL string does not bring the old directory into a fresh job. A runner must explicitly provision that prerequisite. The examples start from a plan already written at the stated location. No stdin."
        },
        "inputs": [
          {
            "input": "outdir"
          },
          {
            "input": "stage"
          },
          {
            "input": "profile"
          },
          {
            "input": "reads_per_sample"
          },
          {
            "input": "seed"
          },
          {
            "input": "threads"
          },
          {
            "input": "limit_samples"
          },
          {
            "input": "force"
          },
          {
            "input": "resume"
          },
          {
            "input": "keep_lanes"
          }
        ],
        "common": [
          {
            "input": "outdir"
          },
          {
            "input": "stage"
          }
        ],
        "rules": [
          {
            "key": "select-continue-existing",
            "severity": "error",
            "doc": "For an existing native directory pass resume true or force true. The caller must already have that directory.",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "resume"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "resume"
                      },
                      "value": "true"
                    }
                  ]
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "force"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "force"
                      },
                      "value": "true"
                    }
                  ]
                }
              ]
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L268-L305",
              "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L593-L652",
              "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/docs/help.md"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "resume-metadata",
            "doc": "First run a native plan in yeast-continued. Then run this metadata invocation in the same parent directory. The log gains new stage messages, the final manifest says metadata, and the sample tables are populated. In a fresh CWL job the previous directory must be made independently available.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "yeast-continued"
              },
              {
                "ref": {
                  "input": "stage"
                },
                "value": "metadata"
              },
              {
                "ref": {
                  "input": "resume"
                },
                "value": "true"
              }
            ]
          },
          {
            "key": "refresh-plan",
            "doc": "First write a native plan in yeast-refresh. Use force true to allow a fresh plan record in that existing directory. This plan does not redownload data or remove unrelated files.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "yeast-refresh"
              },
              {
                "ref": {
                  "input": "stage"
                },
                "value": "plan"
              },
              {
                "ref": {
                  "input": "force"
                },
                "value": "true"
              }
            ]
          }
        ],
        "results": [
          "tree",
          "plan-files",
          "audit",
          "progress",
          "diagnostics",
          "reuse",
          "accessions",
          "counts-matrix",
          "assembly",
          "annotation",
          "sets",
          "background",
          "reads",
          "processed",
          "cache"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L268-L305",
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L593-L652",
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/docs/help.md"
        ]
      }
    ],
    "results": [
      {
        "key": "tree",
        "label": "Keep the stage output directory",
        "doc": "The named destination contains 00_inputs, 01_logs, 02_intermediate, 03_results and 04_reports. Every stage creates package directory scaffolding. Check the stage summary and the actual files to determine what is usable.",
        "kind": "directory",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L268-L309"
        ],
        "output": "run_directory"
      },
      {
        "key": "plan-files",
        "label": "Read the selection, source list and plan",
        "doc": "00_inputs/selected_replicates.tsv gives the fixed 24 biological samples. 00_inputs/source_urls.tsv lists seven sources. 04_reports/download-plan.md describes the intended work. These are written for each invocation, including the offline plan.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L310-L350"
        ]
      },
      {
        "key": "audit",
        "label": "Check the final manifest and summaries",
        "doc": "After the stage succeeds, inspect run.manifest.json for the stage, profile, native parameter values and package roots. 04_reports/flow_summary.tsv counts lanes and FASTQ files and reports whether selected products are present in the directory. 04_reports/checksums.tsv hashes files under 00_inputs, 03_results and 04_reports except the checksum table itself. The command, methods and version files are under 04_reports. A failed rerun may leave an older final manifest or summary.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L514-L592",
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L1659-L1711"
        ]
      },
      {
        "key": "progress",
        "label": "Read progress and the chronological log",
        "doc": "Progress is written to stdout and appended to 01_logs/flow.log. See the current 04_reports/commands.sh for the invocation command record. It is rewritten on each run.",
        "kind": "stdout",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L131-L148",
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L297-L308"
        ]
      },
      {
        "key": "diagnostics",
        "label": "Locate option or source errors",
        "doc": "Option and data-integrity failures can write to stderr. Inspect 01_logs/flow.log for the stage and sample reached. Early parameter errors can occur before the log or output directory is created.",
        "kind": "stderr",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L131-L160"
        ]
      },
      {
        "key": "accessions",
        "label": "Match biological samples and lanes",
        "doc": "03_results/yeast-snf2-fastq-mini-v1/source_accessions.tsv contains the per-lane run accession, URL, MD5 and byte count. 03_results/yeast-snf2-fastq-mini-v1/samples.tsv and metadata.tsv list planned single-end samples, including read paths before any FASTQ is generated. The normal metadata path requires 24 distinct samples and 168 total rows. fastq can reuse an already present accession table and skip rebuilding the other two tables.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L653-L760"
        ],
        "when": {
          "op": "any",
          "args": [
            {
              "op": "eq",
              "ref": {
                "input": "stage"
              },
              "value": "metadata"
            },
            {
              "op": "eq",
              "ref": {
                "input": "stage"
              },
              "value": "counts"
            },
            {
              "op": "eq",
              "ref": {
                "input": "stage"
              },
              "value": "fastq"
            },
            {
              "op": "eq",
              "ref": {
                "input": "stage"
              },
              "value": "all"
            }
          ]
        }
      },
      {
        "key": "counts-matrix",
        "label": "Open the gene count matrix and source mapping",
        "doc": "03_results/yeast-snf2-counts-medium-v1/counts/gene_counts_12v12.tsv has gene_id followed by 24 selected sample columns. The source/count_file_map.tsv and source/selected_count_files.tsv in that package locate the files. Missing or duplicate selected count files stop the stage. A missing gene in one selected file becomes zero. With an existing matrix, genesets can reuse it without recreating the count source inventory. A native resume can reuse existing condition-specific unpacked directories without comparing their contents with the count archives. Inspect source/selected_count_files.tsv for the inputs used.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L805-L985",
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L761-L804"
        ],
        "when": {
          "op": "any",
          "args": [
            {
              "op": "eq",
              "ref": {
                "input": "stage"
              },
              "value": "counts"
            },
            {
              "op": "eq",
              "ref": {
                "input": "stage"
              },
              "value": "genesets"
            },
            {
              "op": "eq",
              "ref": {
                "input": "stage"
              },
              "value": "all"
            }
          ]
        }
      },
      {
        "key": "assembly",
        "label": "Read the reference genome and FASTA index",
        "doc": "03_results/yeast-reference-sgd-r64.4.1-v1/reference/genome/yeast_s288c_reference_genome_R64-4-1.fa and its .fa.fai index are uncompressed. A fresh or forced reference run derives the FASTA from the annotation's embedded FASTA. On resume, a nonempty old FASTA that covers the feature GFF3 sequence IDs may be kept. Only the identifiers are compared here. The .fai is rebuilt from the actual retained or generated file. reference_summary.tsv and manifest.json still record embedded_fasta_from_annotation_gff3, even if the retained sequences differ from the archive. Use a fresh reference output when you need an archive-derived copy. No transcriptome or aligner index is produced. genesets can skip this stage when it already has its annotation.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L1088-L1192",
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L1047-L1167"
        ],
        "when": {
          "op": "any",
          "args": [
            {
              "op": "eq",
              "ref": {
                "input": "stage"
              },
              "value": "reference"
            },
            {
              "op": "eq",
              "ref": {
                "input": "stage"
              },
              "value": "genesets"
            },
            {
              "op": "eq",
              "ref": {
                "input": "stage"
              },
              "value": "all"
            }
          ]
        }
      },
      {
        "key": "annotation",
        "label": "Open the matching feature annotation",
        "doc": "03_results/yeast-reference-sgd-r64.4.1-v1/reference/annotation/yeast_s288c_gene_annotation_R64-4-1.gff3 normally contains archive features before ##FASTA. On resume, a nonempty old GFF3 without an embedded FASTA block may be kept without comparing feature bytes to that archive. In the direct reference stage, source_files.tsv hashes the current FASTA and GFF3 and labels them as archive-derived even when reused. Compare with a fresh extraction if you need to establish their source. If genesets directly reuses a feature file, the accompanying reference inventory may be absent.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L1088-L1213",
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L1047-L1167"
        ],
        "when": {
          "op": "any",
          "args": [
            {
              "op": "eq",
              "ref": {
                "input": "stage"
              },
              "value": "reference"
            },
            {
              "op": "eq",
              "ref": {
                "input": "stage"
              },
              "value": "genesets"
            },
            {
              "op": "eq",
              "ref": {
                "input": "stage"
              },
              "value": "all"
            }
          ]
        }
      },
      {
        "key": "sets",
        "label": "Open the GMT files and term index",
        "doc": "03_results/yeast-sgd-go-gene-sets-r64.4.1-v1/gene_sets/ contains sgd_go_bp.gmt, sgd_go_mf.gmt, sgd_go_cc.gmt and sgd_go_all.gmt. Each line has the GO ID, a term description, then member genes. Look under metadata/ for go_terms.tsv, gene_go_terms.tsv and gene_set_index.tsv. Inspect source_files.tsv, gene_sets_summary.tsv and manifest.json for resource identity.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L1215-L1335"
        ],
        "when": {
          "op": "any",
          "args": [
            {
              "op": "eq",
              "ref": {
                "input": "stage"
              },
              "value": "genesets"
            },
            {
              "op": "eq",
              "ref": {
                "input": "stage"
              },
              "value": "all"
            }
          ]
        }
      },
      {
        "key": "background",
        "label": "Find genes tested for enrichment",
        "doc": "03_results/yeast-sgd-go-gene-sets-r64.4.1-v1/background/yeast_background_genes.tsv lists unique counted gene IDs with a gene_id header. It excludes diagnostic pseudo-features matching the release filters. This background can contain genes with no GO annotation.",
        "kind": "file",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L1336-L1352"
        ],
        "when": {
          "op": "any",
          "args": [
            {
              "op": "eq",
              "ref": {
                "input": "stage"
              },
              "value": "genesets"
            },
            {
              "op": "eq",
              "ref": {
                "input": "stage"
              },
              "value": "all"
            }
          ]
        }
      },
      {
        "key": "reads",
        "label": "Open sampled single-end reads",
        "doc": "03_results/yeast-snf2-fastq-mini-v1/reads/<sample_id>.fq.gz contains a gzip-compressed FASTQ for each completed sample. The first N distinct IDs in source_accessions.tsv control a limited trial. Existing gzip-valid files may be reused regardless of the requested read target or seed. For a fresh transfer without an expected MD5, a logged size alone does not establish equality to the expected byte count.",
        "kind": "file",
        "quantity": "zero-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L1505-L1655"
        ],
        "when": {
          "op": "any",
          "args": [
            {
              "op": "eq",
              "ref": {
                "input": "stage"
              },
              "value": "fastq"
            },
            {
              "op": "eq",
              "ref": {
                "input": "stage"
              },
              "value": "all"
            }
          ]
        }
      },
      {
        "key": "processed",
        "label": "Distinguish this invocation from cached reads",
        "doc": "03_results/yeast-snf2-fastq-mini-v1/generated_samples.tsv is reset for this FASTQ invocation and includes both newly sampled and reused valid FASTQs. 03_results/yeast-snf2-fastq-mini-v1/expected/fastq_stats.tsv is generated when at least one reads/*.fq.gz exists and describes every matching file still there. A previous larger run can leave more files in stats than in generated_samples.tsv.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L1505-L1558"
        ],
        "when": {
          "op": "any",
          "args": [
            {
              "op": "eq",
              "ref": {
                "input": "stage"
              },
              "value": "fastq"
            },
            {
              "op": "eq",
              "ref": {
                "input": "stage"
              },
              "value": "all"
            }
          ]
        }
      },
      {
        "key": "cache",
        "label": "Locate retained lane and merge files",
        "doc": "When --keep-lanes true is used during processing, 02_intermediate/cache/lanes/<sample_id>/ and 02_intermediate/merged_fastq/<sample_id>.merged.fq.gz remain. With false the stage cleans those paths after successful sampling. A skipped, already complete sample can retain earlier cache contents. A nonempty merged file can be reused without comparing it to the current lane list. When rebuilding a merge, the release concatenates every *.fastq.gz in that sample's cache directory, including older extras. Use a fresh directory for a changed source set.",
        "kind": "side-effect",
        "quantity": "zero-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L1559-L1657"
        ],
        "when": {
          "op": "any",
          "args": [
            {
              "op": "eq",
              "ref": {
                "input": "stage"
              },
              "value": "fastq"
            },
            {
              "op": "eq",
              "ref": {
                "input": "stage"
              },
              "value": "all"
            }
          ]
        }
      },
      {
        "key": "reuse",
        "label": "Check what a new invocation rewrites",
        "doc": "An existing output normally fails before preparation. Explicit resume true permits reuse. Force true permits replacement in the selected stage without clearing the whole tree. The command log, input selection and plan are rewritten, flow.log is appended, and final summaries describe the current directory. Inspect partial products after a failure. A clean directory avoids mixing lane files, merged reads or sampled FASTQs from different source selections.",
        "kind": "side-effect",
        "quantity": "unknown",
        "evidence": [
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L268-L309",
          "https://github.com/taffish/rnaseq-yeast-get-data/blob/1f7bdbc18375792e1684c9a578a8b019d46d0b85/src/main.taf#L1669-L1711"
        ]
      }
    ],
    "coverage": {
      "rules": "partial",
      "scenarios": "complete",
      "results": "partial",
      "bindings": "partial",
      "basis": "The seven native stage choices and native continuation cover normal tasks. Filesystem state, upstream resource contents and checksums, actual read counts and available disk space cannot be established by a form. All business options map to named launcher arguments. Fresh-job CWL cannot import a previous run through a string. Other files remain inside the collected directory."
    }
  }
}
