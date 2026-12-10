{
  "cwlVersion": "v1.2",
  "$namespaces": {
    "taffish": "https://taffish.com/ns/cwl#"
  },
  "taffish:profile": "help-v1-draft5",
  "taffish:app": {
    "name": "rnaseq-denovo-expression-flow",
    "command": "taf-rnaseq-denovo-expression-flow",
    "version": "0.2.0-r1",
    "repository": "https://github.com/taffish/rnaseq-denovo-expression-flow"
  },
  "taffish:revision": 2,
  "taffish:status": "ready",
  "taffish:entryCoverage": "complete",
  "taffish:entryBasis": "One public executable and a single sample-table workflow in the fixed release.",
  "taffish:baseLanguage": "en",
  "class": "CommandLineTool",
  "id": "#main",
  "baseCommand": [
    "taf-rnaseq-denovo-expression-flow"
  ],
  "label": "Quantify eukaryotic RNA-seq samples against assembled transcripts",
  "doc": "Supply a FASTQ sample table, the corresponding transcript FASTA and a dedicated output directory. Choose single-end, paired-end or mixed transcript estimates, or aggregate the same estimates using one transcript-to-gene or cluster map. Keep read paths visible beside the table. With single-end rows enable --skip-fastqc and check the source tables for read layout. For help, version or --compile use the native launcher. The release also accepts eleven optional native argument blocks. Type the exact @step-name: opener, the native argument tokens and the closing @: before the next Flow option. Blocks default to empty. An unknown name may add nothing, and an unclosed block may consume a later Flow option. Inspect --compile for placement before using one.\n\nTo pass extra arguments on the native Flow command line, add @NAME: followed by the child arguments and close the block with @:. Use the matching package version and command below for option help. The Flow supplies its own inputs, outputs and step settings. These slots are manual and have no typed CWL input. Omitting a block passes no extra arguments for that slot. A block takes effect only when its step runs.\n@seqkit-transcript-stats-step: → seqkit 2.13.0-r2 / seqkit stats\n@fastqc-pe-step: → fastqc 0.12.1-r1 / fastqc\n@fastqc-se-step: → fastqc 0.12.1-r1 / fastqc\n@fastp-pe-step: → fastp 1.3.3-r3 / fastp\n@fastp-se-step: → fastp 1.3.3-r3 / fastp\n@salmon-denovo-index-step: → salmon 1.11.4-r1 / salmon index\n@salmon-denovo-quant-pe-step: → salmon 1.11.4-r1 / salmon quant\n@salmon-denovo-quant-se-step: → salmon 1.11.4-r1 / salmon quant\n@salmon-denovo-quantmerge-counts-step: → salmon 1.11.4-r1 / salmon quantmerge\n@salmon-denovo-quantmerge-tpm-step: → salmon 1.11.4-r1 / salmon quantmerge\n@multiqc-step: → multiqc 1.35-r2 / multiqc",
  "inputs": [
    {
      "id": "samples",
      "type": "File",
      "label": "Sample table and read layout",
      "doc": "Purpose: Choose the eukaryotic RNA-seq libraries to quantify against the same assembled transcripts.\nValue: One tab-delimited table with exact sample_id and read1 column names and at least one row. Supply read2 for paired-end rows. Leave the field empty, or omit the column, for single-end reads. Relative read paths resolve against the table directory. Stage those reads with the table when using CWL.\nIf omitted: Required for all uses. The command reads named files.\nConditions: Use unique IDs matching [A-Za-z0-9_.-]+. Avoid . and .. as sample directory names. A literal dot in read2 becomes a path. The parser infers layout solely from read2, even if condition or library_layout is present. With any single-end row use the documented --skip-fastqc path. When trimming mixed data, avoid a single-end ID equal to a paired ID plus _R1 or _R2: the cleaned filename would collide. Use distinct mate basenames for each paired FastQC directory.\nExample: Use fixtures/single.tsv, fixtures/paired.tsv or fixtures/mixed.tsv as prepared in the complete examples.",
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
      "id": "transcripts",
      "type": "File",
      "label": "Assembled transcript FASTA",
      "doc": "Purpose: Supply the reference transcripts against which the sample libraries will be quantified.\nValue: A readable plain FASTA with headers and distinct transcript identifiers. An upstream assembly can provide 03_results/transcripts/assembled_transcripts.filtered.fa. Preserve the identifiers used by the optional mapping file.\nIf omitted: Required for every use. The wrapper builds its local index for the supplied assembly.\nConditions: The first wrapper check looks for a > at the start of a line. Verify names against the Name column in the per-sample quant.sf when interpreting joins. Assemble and quantify libraries from the same reference space.\nExample: Copy the tagged testdata/transcripts.fa to fixtures/transcripts.fa for the release teaching data.",
      "inputBinding": {
        "position": 2,
        "prefix": "--transcripts"
      },
      "taffish:cli": {
        "long": "--transcripts",
        "origin": "local"
      },
      "taffish:inputRole": "input-path"
    },
    {
      "id": "outdir",
      "type": "string",
      "label": "Dedicated result directory",
      "doc": "Purpose: Choose the directory to receive the input snapshots, local index, sample estimates and matrices.\nValue: A new writable directory. Relative native paths resolve from the launch directory. Use a relative child for collecting the CWL directory output.\nIf omitted: Required for every use.\nConditions: The native command rejects an empty string, dot, dot-dot and root. It refuses an existing path unless force is enabled. Keep inputs outside the managed output tree; force removes its contents before every table has been validated.\nExample: leaf-transcript-expression names a fresh run directory.",
      "inputBinding": {
        "position": 3,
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
      "label": "Threads for supported steps",
      "doc": "Purpose: Set the worker count for raw FastQC, optional fastp and Salmon indexing and per-sample quantification.\nValue: A positive whole number of threads for this run.\nIf omitted: The native default is 2.\nConditions: The fixed SeqKit stats, Salmon quantmerge and MultiQC commands do not receive a thread argument from this setting.\nExample: 2 supplies two workers to the supported child commands.",
      "inputBinding": {
        "position": 4,
        "prefix": "--threads"
      },
      "taffish:cli": {
        "long": "--threads",
        "origin": "local",
        "short": "-t"
      },
      "taffish:nativeDefault": {
        "doc": "2"
      }
    },
    {
      "id": "library_type",
      "type": "string?",
      "label": "Salmon library type",
      "doc": "Purpose: Set how Salmon interprets read orientation when quantifying each sample.\nValue: A Salmon library-type code. The uppercase A requests automatic inference.\nIf omitted: The native default is A.\nConditions: The same value is passed to all samples. Use A or a compatible code for the actual preparation of every library. The wrapper forwards the text to Salmon; its own parser does not enumerate the codes.\nExample: A uses the inference mode in the fixed release examples.",
      "inputBinding": {
        "position": 5,
        "prefix": "--library-type"
      },
      "taffish:cli": {
        "long": "--library-type",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "A"
      }
    },
    {
      "id": "quantifier",
      "type": [
        "null",
        {
          "type": "enum",
          "symbols": [
            "salmon"
          ]
        }
      ],
      "label": "Expression quantifier",
      "doc": "Purpose: Select the tool used to quantify reads against the assembled transcripts.\nValue: salmon is the accepted value in this release.\nIf omitted: The native default is salmon.\nConditions: The wrapper rejects another quantifier before opening the inputs.\nExample: Select salmon to make the release default explicit.",
      "inputBinding": {
        "position": 6,
        "prefix": "--quantifier"
      },
      "taffish:cli": {
        "long": "--quantifier",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "salmon"
      }
    },
    {
      "id": "kmer",
      "type": "int?",
      "label": "Salmon index k-mer length",
      "doc": "Purpose: Choose the length of the sequence words used for the local Salmon index.\nValue: A positive whole length in nucleotides. The tagged help documents 31 and the small-fixture value 15.\nIf omitted: The native default is 31.\nConditions: Choose a length supported by the pinned indexer and the read/reference lengths. The wrapper checks positivity. Its numeric guard alone does not certify that every positive integer works in Salmon.\nExample: 15 is the index setting used with the fixed short teaching files.",
      "inputBinding": {
        "position": 7,
        "prefix": "--kmer"
      },
      "taffish:cli": {
        "long": "--kmer",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "31"
      }
    },
    {
      "id": "min_assigned_frags",
      "type": "int?",
      "label": "Minimum assigned fragments per sample",
      "doc": "Purpose: Set the Salmon threshold for assigned fragments in each quantification call.\nValue: A non-negative whole number of fragments. Zero is accepted by the wrapper and forwarded.\nIf omitted: The native default is 10.\nConditions: The threshold applies to quantification, not to the later count or TPM matrix rows. For teaching fixtures use the setting appropriate to their small size.\nExample: 1 is the threshold used by the tagged smoke and formal scripts.",
      "inputBinding": {
        "position": 8,
        "prefix": "--min-assigned-frags"
      },
      "taffish:cli": {
        "long": "--min-assigned-frags",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "10"
      }
    },
    {
      "id": "tx2gene",
      "type": "File?",
      "label": "Transcript-to-gene membership table",
      "doc": "Purpose: Sum transcript estimates by the supplied target gene identifier as well as retaining the primary transcript matrices.\nValue: A tab-delimited file with tx_id or transcript_id and gene_id. If both transcript columns are present, tx_id is used. Give at least one nonempty transcript-to-target pair.\nIf omitted: Gene grouping is skipped unless a cluster map is supplied instead.\nConditions: Supply at most one mapping file. Identical duplicate pairs collapse; one transcript assigned to two targets is rejected. Only IDs overlapping the matrix are summed. The aggregation code skips the literal transcript ID tx_id as it skips a header. The gene label is meaningful only to the extent supported by this mapping.\nExample: Use fixtures/tx2gene.tsv with the matching teaching transcript FASTA.",
      "inputBinding": {
        "position": 9,
        "prefix": "--tx2gene"
      },
      "taffish:cli": {
        "long": "--tx2gene",
        "origin": "local"
      },
      "taffish:inputRole": "input-path"
    },
    {
      "id": "cluster_map",
      "type": "File?",
      "label": "Transcript-to-cluster membership table",
      "doc": "Purpose: Sum expression estimates over the supplied pseudo-gene clusters.\nValue: A tab-delimited table with tx_id or transcript_id plus cluster_id. The reader also accepts gene_id as the target when cluster_id is absent. It prefers tx_id and cluster_id when both alternatives are present.\nIf omitted: Cluster grouping is skipped. Transcript-level estimates remain available.\nConditions: Use a single mapping source, with nonempty IDs and one consistent target per transcript. Match transcript IDs exactly. Output gene_id denotes the supplied cluster, even when the column name matches that of a reference gene matrix.\nExample: Use fixtures/cluster_map.tsv for the matching teaching assembly.",
      "inputBinding": {
        "position": 10,
        "prefix": "--cluster-map"
      },
      "taffish:cli": {
        "long": "--cluster-map",
        "origin": "local"
      },
      "taffish:inputRole": "input-path"
    },
    {
      "id": "trim",
      "type": "boolean?",
      "label": "Preprocess reads before quantification",
      "doc": "Purpose: Run fastp for each sample and feed its cleaned FASTQs to Salmon.\nValue: An enabled switch takes no additional token.\nIf omitted: Salmon receives the original read paths.\nConditions: Cleaned single-end files use <id>.clean.fastq.gz and paired files use <id>_R1.clean.fastq.gz and <id>_R2.clean.fastq.gz. Ensure those names are distinct across the whole table before using trim. Fastp HTML and JSON filenames use the sample ID.\nExample: Enable --trim in the mixed example only after checking the cleaned filenames.",
      "inputBinding": {
        "position": 11,
        "prefix": "--trim"
      },
      "taffish:cli": {
        "long": "--trim",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "disabled"
      }
    },
    {
      "id": "skip_fastqc",
      "type": "boolean?",
      "label": "Skip raw FastQC",
      "doc": "Purpose: Bypass raw FastQC while retaining the quantification and MultiQC route.\nValue: An enabled switch takes no additional token.\nIf omitted: The native command attempts raw FastQC for each sample.\nConditions: Use this switch for a table with any single-end row in this release. The normalized TSV correctly leaves read2 empty but a shell read can collapse that field and send the literal word single as a second FastQC filename. Paired rows with two named mates retain their positions.\nExample: Enable --skip-fastqc for the released single-end sample table.",
      "inputBinding": {
        "position": 12,
        "prefix": "--skip-fastqc"
      },
      "taffish:cli": {
        "long": "--skip-fastqc",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "disabled"
      }
    },
    {
      "id": "force",
      "type": "boolean?",
      "label": "Replace the managed run outputs",
      "doc": "Purpose: Allow reuse of an existing dedicated destination.\nValue: An enabled switch takes no additional token.\nIf omitted: The Flow refuses an existing destination.\nConditions: The Flow removes 00_inputs, 01_logs, 02_intermediate, 03_results, 04_reports and run.manifest.json inside the destination, including other files inside those subtrees. Original input files must remain readable outside them.\nExample: Enable --force for a previous disposable leaf-cluster-refresh directory.",
      "inputBinding": {
        "position": 13,
        "prefix": "--force"
      },
      "taffish:cli": {
        "long": "--force",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "disabled"
      }
    }
  ],
  "outputs": [
    {
      "id": "run_directory",
      "type": "Directory",
      "label": "Complete expression run",
      "doc": "The named --outdir child of the CWL working area.",
      "outputBinding": {
        "glob": "$(inputs.outdir)"
      }
    }
  ],
  "taffish:streams": {
    "stderr": {
      "role": "diagnostic",
      "doc": "Progress, failures and completion paths. Tool details are retained in step logs."
    }
  },
  "taffish:coverage": {
    "inputs": "partial",
    "outputs": "partial",
    "missingInputs": [
      "Use native launcher controls -h/--help, -v/--version, --compile and -- manually.",
      "@seqkit-transcript-stats-step: ... @: forwards tokens to SeqKit stats, after -a -T and before the copied transcript FASTA.",
      "@fastqc-pe-step: ... @: forwards tokens to raw FastQC before the two filenames when the shell reader sees a nonempty second field for the mate; an intended single-end row can enter this branch because the empty TSV field collapses.",
      "@fastqc-se-step: ... @: forwards tokens to raw FastQC before its input file when the shell reader actually sees an empty read2; use skip-fastqc for a single-end row in the normal release table.",
      "@fastp-pe-step: ... @: forwards tokens to the paired fastp call after its fixed arguments when trimming a paired library.",
      "@fastp-se-step: ... @: forwards tokens to the single-end fastp call after its fixed arguments when trimming a single-end library.",
      "@salmon-denovo-index-step: ... @: forwards tokens to the Salmon index command after its fixed -k option and value.",
      "@salmon-denovo-quant-pe-step: ... @: forwards tokens to the paired Salmon quant command after its fixed quiet option.",
      "@salmon-denovo-quant-se-step: ... @: forwards tokens to the single-end Salmon quant command after its fixed quiet option.",
      "@salmon-denovo-quantmerge-counts-step: ... @: forwards tokens to the generated Salmon quantmerge command before --quants, for the NumReads counts matrix.",
      "@salmon-denovo-quantmerge-tpm-step: ... @: forwards tokens to the generated Salmon quantmerge command before --quants, for the TPM abundance matrix.",
      "@multiqc-step: ... @: forwards tokens to MultiQC after its fixed report options."
    ],
    "missingOutputs": [
      "Per-sample and conditional matrices remain within run_directory."
    ],
    "basis": "All thirteen ordinary options have bindings. The form cannot inspect referenced FASTQs, mate order, map overlap or sample ID collisions. Ordered manual blocks have explicit native delimiters and branch-specific call sites."
  },
  "taffish:verification": [
    {
      "kind": "documentation",
      "result": "pass",
      "scope": [
        "Checked source, help, teaching data, the two map modes and transcript and group reporting against the fixed release.",
        "Compared the eleven native blocks to the fixed command log statements and child calls, including the two inner quantmerge scripts and the raw FastQC read2 test."
      ],
      "evidence": "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/src/main.taf",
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
        "key": "dedicated-output",
        "severity": "error",
        "doc": "Use a dedicated output directory.",
        "assert": {
          "op": "all",
          "args": [
            {
              "op": "ne",
              "ref": {
                "input": "outdir"
              },
              "value": ""
            },
            {
              "op": "ne",
              "ref": {
                "input": "outdir"
              },
              "value": "."
            },
            {
              "op": "ne",
              "ref": {
                "input": "outdir"
              },
              "value": ".."
            },
            {
              "op": "ne",
              "ref": {
                "input": "outdir"
              },
              "value": "/"
            }
          ]
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/src/main.taf#L209-L216"
        ]
      },
      {
        "key": "positive-threads",
        "severity": "error",
        "doc": "Supply at least one thread.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "threads"
          },
          "value": 1
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/src/main.taf#L195-L198"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "threads"
          }
        }
      },
      {
        "key": "positive-kmer",
        "severity": "error",
        "doc": "Supply a positive index word length.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "kmer"
          },
          "value": 1
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/src/main.taf#L200-L203"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "kmer"
          }
        }
      },
      {
        "key": "fragment-threshold",
        "severity": "error",
        "doc": "Supply zero or more assigned fragments.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "min_assigned_frags"
          },
          "value": 0
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/src/main.taf#L205-L207"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "min_assigned_frags"
          }
        }
      },
      {
        "key": "one-map",
        "severity": "error",
        "doc": "Supply at most one of the two mapping files.",
        "assert": {
          "op": "not",
          "arg": {
            "op": "all",
            "args": [
              {
                "op": "defined",
                "ref": {
                  "input": "tx2gene"
                }
              },
              {
                "op": "defined",
                "ref": {
                  "input": "cluster_map"
                }
              }
            ]
          }
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/src/main.taf#L224-L239"
        ]
      }
    ],
    "scenarios": [
      {
        "key": "single-end",
        "label": "Quantify single-end libraries by transcript",
        "doc": "Choose this use when each row has a first read only and you need transcript estimates. Supply a table, corresponding transcriptome and a fresh output directory. Enable skip-fastqc for this release and use the dedicated result card to verify any single-end summary fields.",
        "level": "basic",
        "kind": "analysis",
        "context": {
          "stdin": "unused",
          "doc": "Use named local files. Keep FASTQs visible at the paths referenced by the sample table."
        },
        "inputs": [
          {
            "input": "samples"
          },
          {
            "input": "transcripts"
          },
          {
            "input": "outdir"
          },
          {
            "input": "threads"
          },
          {
            "input": "library_type"
          },
          {
            "input": "quantifier"
          },
          {
            "input": "kmer"
          },
          {
            "input": "min_assigned_frags"
          },
          {
            "input": "tx2gene"
          },
          {
            "input": "cluster_map"
          },
          {
            "input": "trim"
          },
          {
            "input": "skip_fastqc"
          },
          {
            "input": "force"
          }
        ],
        "common": [
          {
            "input": "samples"
          },
          {
            "input": "transcripts"
          },
          {
            "input": "outdir"
          },
          {
            "input": "skip_fastqc"
          }
        ],
        "rules": [
          {
            "key": "transcripts-only",
            "severity": "error",
            "doc": "Leave both maps unset for transcript-only results.",
            "assert": {
              "op": "not",
              "arg": {
                "op": "any",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "tx2gene"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "cluster_map"
                    }
                  }
                ]
              }
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/src/main.taf#L224-L239"
            ]
          },
          {
            "key": "skip-single-fastqc",
            "severity": "error",
            "doc": "Enable skip-fastqc for this use because the raw FastQC reader can collapse the empty mate field.",
            "assert": {
              "op": "eq",
              "ref": {
                "input": "skip_fastqc"
              },
              "value": true
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/src/main.taf#L482-L508"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Copy release testdata/samples.tsv as fixtures/single.tsv, testdata/transcripts.fa as fixtures/transcripts.fa, and testdata/reads/{S1,S2}.fq to fixtures/reads/. Use both single-end teaching libraries. The two short fixture settings below follow the tagged tests. Skip raw FastQC and open the per-sample quant.sf files.",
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
                  "location": "fixtures/single.tsv"
                }
              },
              {
                "ref": {
                  "input": "transcripts"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/transcripts.fa"
                }
              },
              {
                "ref": {
                  "input": "skip_fastqc"
                },
                "value": true
              },
              {
                "ref": {
                  "input": "kmer"
                },
                "value": 15
              },
              {
                "ref": {
                  "input": "min_assigned_frags"
                },
                "value": 1
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "leaf-transcript-expression"
              }
            ]
          }
        ],
        "results": [
          "tree",
          "sample-quants",
          "transcript-matrices",
          "semantics",
          "raw-qc",
          "trimmed",
          "layout",
          "reports",
          "diagnostics",
          "replacement"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/docs/help.md",
          "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/src/main.taf#L482-L519",
          "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/README.md"
        ]
      },
      {
        "key": "paired-end",
        "label": "Quantify paired libraries by transcript",
        "doc": "Choose this use when every row provides both ordered mate files and no mapping is needed. Supply the table, transcriptome and a new directory. Raw FastQC can use the two named mates.",
        "level": "basic",
        "kind": "analysis",
        "context": {
          "stdin": "unused",
          "doc": "Use named local files. Keep FASTQs visible at the paths referenced by the sample table."
        },
        "inputs": [
          {
            "input": "samples"
          },
          {
            "input": "transcripts"
          },
          {
            "input": "outdir"
          },
          {
            "input": "threads"
          },
          {
            "input": "library_type"
          },
          {
            "input": "quantifier"
          },
          {
            "input": "kmer"
          },
          {
            "input": "min_assigned_frags"
          },
          {
            "input": "tx2gene"
          },
          {
            "input": "cluster_map"
          },
          {
            "input": "trim"
          },
          {
            "input": "skip_fastqc"
          },
          {
            "input": "force"
          }
        ],
        "common": [
          {
            "input": "samples"
          },
          {
            "input": "transcripts"
          },
          {
            "input": "outdir"
          }
        ],
        "rules": [
          {
            "key": "transcripts-only",
            "severity": "error",
            "doc": "Leave both maps unset for transcript-only results.",
            "assert": {
              "op": "not",
              "arg": {
                "op": "any",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "tx2gene"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "cluster_map"
                    }
                  }
                ]
              }
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/src/main.taf#L224-L239"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Prepare fixtures/paired.tsv with these tab-separated lines:\nsample_id\tread1\tread2\nPetal_P\treads/left.fq\treads/right.fq\nProvide the matching, ordered plant mates at these paths relative to fixtures/ and the corresponding assembled plant reference at fixtures/plant-transcripts.fa. Use a new destination and the inferred library type.",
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
                  "location": "fixtures/paired.tsv"
                }
              },
              {
                "ref": {
                  "input": "transcripts"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/plant-transcripts.fa"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "petal-transcript-expression"
              }
            ]
          },
          {
            "key": "explicit-quantifier",
            "doc": "Prepare fixtures/paired.tsv with these tab-separated lines:\nsample_id\tread1\tread2\nPetal_P\treads/left.fq\treads/right.fq\nProvide the matching, ordered plant mates at these paths relative to fixtures/ and the corresponding assembled plant reference at fixtures/plant-transcripts.fa. Identify the supported quantifier explicitly, ask for two threads and infer library type for each paired library.",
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
                  "location": "fixtures/paired.tsv"
                }
              },
              {
                "ref": {
                  "input": "transcripts"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/plant-transcripts.fa"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "petal-expression-settings"
              },
              {
                "ref": {
                  "input": "quantifier"
                },
                "value": "salmon"
              },
              {
                "ref": {
                  "input": "threads"
                },
                "value": 2
              },
              {
                "ref": {
                  "input": "library_type"
                },
                "value": "A"
              }
            ]
          }
        ],
        "results": [
          "tree",
          "sample-quants",
          "transcript-matrices",
          "semantics",
          "raw-qc",
          "trimmed",
          "layout",
          "reports",
          "diagnostics",
          "replacement"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/docs/help.md",
          "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/src/main.taf#L606-L647",
          "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/README.md"
        ]
      },
      {
        "key": "mixed-layout",
        "label": "Quantify single-end and paired libraries together",
        "doc": "Choose this use to keep both layouts in one transcript matrix. Leave the single-end mate field empty and supply both true mates for paired rows. Enable skip-fastqc for the whole table, then check single-end provenance against the normalized table and actual read paths.",
        "level": "basic",
        "kind": "analysis",
        "context": {
          "stdin": "unused",
          "doc": "Use named local files. Keep FASTQs visible at the paths referenced by the sample table."
        },
        "inputs": [
          {
            "input": "samples"
          },
          {
            "input": "transcripts"
          },
          {
            "input": "outdir"
          },
          {
            "input": "threads"
          },
          {
            "input": "library_type"
          },
          {
            "input": "quantifier"
          },
          {
            "input": "kmer"
          },
          {
            "input": "min_assigned_frags"
          },
          {
            "input": "tx2gene"
          },
          {
            "input": "cluster_map"
          },
          {
            "input": "trim"
          },
          {
            "input": "skip_fastqc"
          },
          {
            "input": "force"
          }
        ],
        "common": [
          {
            "input": "samples"
          },
          {
            "input": "transcripts"
          },
          {
            "input": "outdir"
          },
          {
            "input": "skip_fastqc"
          }
        ],
        "rules": [
          {
            "key": "transcripts-only",
            "severity": "error",
            "doc": "Leave both maps unset for transcript-only results.",
            "assert": {
              "op": "not",
              "arg": {
                "op": "any",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "tx2gene"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "cluster_map"
                    }
                  }
                ]
              }
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/src/main.taf#L224-L239"
            ]
          },
          {
            "key": "skip-single-fastqc",
            "severity": "error",
            "doc": "Enable skip-fastqc for this use because the raw FastQC reader can collapse the empty mate field.",
            "assert": {
              "op": "eq",
              "ref": {
                "input": "skip_fastqc"
              },
              "value": true
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/src/main.taf#L482-L508"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Prepare fixtures/mixed.tsv with these tab-separated lines, leaving the third field of the first sample empty:\nsample_id\tread1\tread2\nLeaf_S\treads/leaf.fq\t\nPetal_P\treads/left.fq\treads/right.fq\nKeep these reads together under fixtures/reads/, with matched paired mates and their compatible assembled reference at fixtures/plant-transcripts.fa. Use a fresh directory and skip raw FastQC.",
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
                  "location": "fixtures/mixed.tsv"
                }
              },
              {
                "ref": {
                  "input": "transcripts"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/plant-transcripts.fa"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "leaf-petal-expression"
              },
              {
                "ref": {
                  "input": "skip_fastqc"
                },
                "value": true
              }
            ]
          },
          {
            "key": "clean-reads",
            "doc": "Prepare fixtures/mixed.tsv with these tab-separated lines, leaving the third field of the first sample empty:\nsample_id\tread1\tread2\nLeaf_S\treads/leaf.fq\t\nPetal_P\treads/left.fq\treads/right.fq\nKeep these reads together under fixtures/reads/, with matched paired mates and their compatible assembled reference at fixtures/plant-transcripts.fa. These two distinct IDs produce distinct cleaned filenames. Apply fastp and inspect the final field of quant_inputs.tsv for each sample.",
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
                  "location": "fixtures/mixed.tsv"
                }
              },
              {
                "ref": {
                  "input": "transcripts"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/plant-transcripts.fa"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "leaf-petal-cleaned"
              },
              {
                "ref": {
                  "input": "skip_fastqc"
                },
                "value": true
              },
              {
                "ref": {
                  "input": "trim"
                },
                "value": true
              }
            ]
          }
        ],
        "results": [
          "tree",
          "sample-quants",
          "transcript-matrices",
          "semantics",
          "raw-qc",
          "trimmed",
          "layout",
          "reports",
          "diagnostics",
          "replacement"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/docs/help.md",
          "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/src/main.taf#L525-L581",
          "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/README.md"
        ]
      },
      {
        "key": "gene-map",
        "label": "Aggregate transcript estimates by supplied gene ID",
        "doc": "Choose this use when an exact transcript-to-gene table is available. Supply the table of reads, matching assembled FASTA, destination and tx2gene. Keep the cluster option unset. For any single-end row enable skip-fastqc. Open matrix_semantics.tsv to identify the reported feature space.",
        "level": "basic",
        "kind": "analysis",
        "context": {
          "stdin": "unused",
          "doc": "Use named local files. Keep FASTQs visible at the paths referenced by the sample table."
        },
        "inputs": [
          {
            "input": "samples"
          },
          {
            "input": "transcripts"
          },
          {
            "input": "outdir"
          },
          {
            "input": "threads"
          },
          {
            "input": "library_type"
          },
          {
            "input": "quantifier"
          },
          {
            "input": "kmer"
          },
          {
            "input": "min_assigned_frags"
          },
          {
            "input": "tx2gene"
          },
          {
            "input": "cluster_map"
          },
          {
            "input": "trim"
          },
          {
            "input": "skip_fastqc"
          },
          {
            "input": "force"
          }
        ],
        "common": [
          {
            "input": "samples"
          },
          {
            "input": "transcripts"
          },
          {
            "input": "outdir"
          },
          {
            "input": "tx2gene"
          }
        ],
        "rules": [
          {
            "key": "supply-genes",
            "severity": "error",
            "doc": "Supply a matching transcript-to-gene table for this use.",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "tx2gene"
              }
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/src/main.taf#L393-L442"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Copy release testdata/samples.tsv as fixtures/single.tsv, testdata/transcripts.fa as fixtures/transcripts.fa, and testdata/reads/{S1,S2}.fq to fixtures/reads/. Use both single-end teaching libraries. The two short fixture settings below follow the tagged tests. Also copy the release testdata/tx2gene.tsv as fixtures/tx2gene.tsv. Its txA and txB IDs match the release reference.",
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
                  "location": "fixtures/single.tsv"
                }
              },
              {
                "ref": {
                  "input": "transcripts"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/transcripts.fa"
                }
              },
              {
                "ref": {
                  "input": "skip_fastqc"
                },
                "value": true
              },
              {
                "ref": {
                  "input": "kmer"
                },
                "value": 15
              },
              {
                "ref": {
                  "input": "min_assigned_frags"
                },
                "value": 1
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "leaf-mapped-genes"
              },
              {
                "ref": {
                  "input": "tx2gene"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/tx2gene.tsv"
                }
              }
            ]
          },
          {
            "key": "clean-genes",
            "doc": "Copy release testdata/samples.tsv as fixtures/single.tsv, testdata/transcripts.fa as fixtures/transcripts.fa, and testdata/reads/{S1,S2}.fq to fixtures/reads/. Use both single-end teaching libraries. The two short fixture settings below follow the tagged tests. Use the same tx2gene.tsv from the fixed release, skip raw FastQC, and align the cleaned-read provenance with the transcript counts.",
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
                  "location": "fixtures/single.tsv"
                }
              },
              {
                "ref": {
                  "input": "transcripts"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/transcripts.fa"
                }
              },
              {
                "ref": {
                  "input": "skip_fastqc"
                },
                "value": true
              },
              {
                "ref": {
                  "input": "kmer"
                },
                "value": 15
              },
              {
                "ref": {
                  "input": "min_assigned_frags"
                },
                "value": 1
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "leaf-mapped-clean"
              },
              {
                "ref": {
                  "input": "tx2gene"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/tx2gene.tsv"
                }
              },
              {
                "ref": {
                  "input": "trim"
                },
                "value": true
              }
            ]
          }
        ],
        "results": [
          "tree",
          "sample-quants",
          "transcript-matrices",
          "mapped-matrices",
          "semantics",
          "raw-qc",
          "trimmed",
          "layout",
          "reports",
          "diagnostics",
          "replacement"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/docs/help.md",
          "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/src/main.taf#L393-L446",
          "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/README.md"
        ]
      },
      {
        "key": "cluster-map",
        "label": "Aggregate transcript estimates by supplied cluster ID",
        "doc": "Choose this use when transcripts have a cluster assignment. Supply the sample table, matching assembled FASTA, destination and cluster-map. Keep tx2gene unset. For any single-end row enable skip-fastqc. The resulting gene_id column stores cluster identifiers.",
        "level": "basic",
        "kind": "analysis",
        "context": {
          "stdin": "unused",
          "doc": "Use named local files. Keep FASTQs visible at the paths referenced by the sample table."
        },
        "inputs": [
          {
            "input": "samples"
          },
          {
            "input": "transcripts"
          },
          {
            "input": "outdir"
          },
          {
            "input": "threads"
          },
          {
            "input": "library_type"
          },
          {
            "input": "quantifier"
          },
          {
            "input": "kmer"
          },
          {
            "input": "min_assigned_frags"
          },
          {
            "input": "tx2gene"
          },
          {
            "input": "cluster_map"
          },
          {
            "input": "trim"
          },
          {
            "input": "skip_fastqc"
          },
          {
            "input": "force"
          }
        ],
        "common": [
          {
            "input": "samples"
          },
          {
            "input": "transcripts"
          },
          {
            "input": "outdir"
          },
          {
            "input": "cluster_map"
          }
        ],
        "rules": [
          {
            "key": "supply-clusters",
            "severity": "error",
            "doc": "Supply a matching transcript-to-cluster map for this use.",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "cluster_map"
              }
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/src/main.taf#L393-L442"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Copy release testdata/samples.tsv as fixtures/single.tsv, testdata/transcripts.fa as fixtures/transcripts.fa, and testdata/reads/{S1,S2}.fq to fixtures/reads/. Use both single-end teaching libraries. The two short fixture settings below follow the tagged tests. Supply release testdata/cluster_map.tsv as fixtures/cluster_map.tsv. Its transcript_id and cluster_id columns name the matching targets.",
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
                  "location": "fixtures/single.tsv"
                }
              },
              {
                "ref": {
                  "input": "transcripts"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/transcripts.fa"
                }
              },
              {
                "ref": {
                  "input": "skip_fastqc"
                },
                "value": true
              },
              {
                "ref": {
                  "input": "kmer"
                },
                "value": 15
              },
              {
                "ref": {
                  "input": "min_assigned_frags"
                },
                "value": 1
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "leaf-mapped-clusters"
              },
              {
                "ref": {
                  "input": "cluster_map"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/cluster_map.tsv"
                }
              }
            ]
          },
          {
            "key": "refresh",
            "doc": "Copy release testdata/samples.tsv as fixtures/single.tsv, testdata/transcripts.fa as fixtures/transcripts.fa, and testdata/reads/{S1,S2}.fq to fixtures/reads/. Use both single-end teaching libraries. The two short fixture settings below follow the tagged tests. Copy the same cluster map and make sure leaf-cluster-refresh is a disposable previous run. Replace its managed outputs.",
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
                  "location": "fixtures/single.tsv"
                }
              },
              {
                "ref": {
                  "input": "transcripts"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/transcripts.fa"
                }
              },
              {
                "ref": {
                  "input": "skip_fastqc"
                },
                "value": true
              },
              {
                "ref": {
                  "input": "kmer"
                },
                "value": 15
              },
              {
                "ref": {
                  "input": "min_assigned_frags"
                },
                "value": 1
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "leaf-cluster-refresh"
              },
              {
                "ref": {
                  "input": "cluster_map"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/cluster_map.tsv"
                }
              },
              {
                "ref": {
                  "input": "force"
                },
                "value": true
              }
            ]
          }
        ],
        "results": [
          "tree",
          "sample-quants",
          "transcript-matrices",
          "mapped-matrices",
          "semantics",
          "raw-qc",
          "trimmed",
          "layout",
          "reports",
          "diagnostics",
          "replacement"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/docs/help.md",
          "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/src/main.taf#L711-L737",
          "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/README.md"
        ]
      }
    ],
    "results": [
      {
        "key": "tree",
        "label": "Collect the run directory",
        "doc": "The explicit output directory contains copied inputs, logs, intermediate indexes and read paths, sample results, reports and run.manifest.json. A partial directory may remain after failure.",
        "kind": "directory",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/src/main.taf#L250-L299"
        ],
        "output": "run_directory"
      },
      {
        "key": "sample-quants",
        "label": "Inspect the original per-sample estimates",
        "doc": "For each sample open 03_results/salmon/<sample_id>/quant.sf or follow its entry in 04_reports/quant_files.tsv. Name identifies the assembled transcript, TPM is relative abundance and NumReads is an estimated count that may be fractional. 04_reports/expression_summary.tsv sums quant.sf column five per sample and prints three decimal places.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/src/main.taf#L601-L648",
          "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/src/main.taf#L129-L131",
          "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/src/main.taf#L757-L767"
        ]
      },
      {
        "key": "transcript-matrices",
        "label": "Read primary transcript counts or TPM",
        "doc": "03_results/matrices/transcript_counts.tsv comes from Salmon NumReads, and transcript_tpm.tsv comes from TPM. The first column is transcript_id; sample columns follow the supplied table order. Use counts for count-based downstream analysis, after checking its numerical requirements. Read matrix_semantics.tsv for the feature space.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/src/main.taf#L650-L712"
        ]
      },
      {
        "key": "mapped-matrices",
        "label": "Find the optional gene or cluster matrices",
        "doc": "03_results/matrices/gene_counts.tsv and gene_tpm.tsv sum matching transcript rows by target. The first column is gene_id for both modes. Cluster IDs describe pseudo-genes. Exact duplicate mappings contribute once; unmatched transcripts contribute nothing. With no matching matrix ID both files can contain headers alone. Inspect 02_intermediate/mapping.normalized.tsv and compare matrix IDs to read the coverage.",
        "kind": "file",
        "quantity": "zero-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/src/main.taf#L714-L737",
          "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/src/main.taf#L133-L184",
          "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/src/main.taf#L401-L442"
        ],
        "when": {
          "op": "any",
          "args": [
            {
              "op": "defined",
              "ref": {
                "input": "tx2gene"
              }
            },
            {
              "op": "defined",
              "ref": {
                "input": "cluster_map"
              }
            }
          ]
        }
      },
      {
        "key": "semantics",
        "label": "Read row counts with their mapping source",
        "doc": "04_reports/matrix_semantics.tsv identifies the unit (denovo_transcript, tx2gene or cluster), ID column, matrix path and mapping source. 04_reports/mapping_summary.tsv gives transcript_rows and gene_rows, including zero for header-only mapped output. The root manifest uses null for both grouped matrices when no map is supplied.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/src/main.taf#L769-L806",
          "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/src/main.taf#L851-L866"
        ]
      },
      {
        "key": "raw-qc",
        "label": "Locate raw read QC when enabled",
        "doc": "Paired-end FastQC reports are in 03_results/fastqc/<sample_id>/ and per-sample logs in 01_logs/steps/03_fastqc.<sample_id>.log. Both mates share one sample directory. For single-end rows use the skip path and consult the input table.",
        "kind": "file",
        "quantity": "zero-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/src/main.taf#L482-L519"
        ],
        "when": {
          "op": "any",
          "args": [
            {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "skip_fastqc"
                }
              }
            },
            {
              "op": "eq",
              "ref": {
                "input": "skip_fastqc"
              },
              "value": false
            }
          ]
        }
      },
      {
        "key": "trimmed",
        "label": "Trace the preprocessed files",
        "doc": "03_results/fastp/<sample_id>.fastp.html and .fastp.json describe fastp runs. Cleaned reads are kept in 02_intermediate/trimmed. In 02_intermediate/quant_inputs.tsv look up the file actually passed for each sample.",
        "kind": "file",
        "quantity": "zero-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/src/main.taf#L521-L581"
        ],
        "when": {
          "op": "eq",
          "ref": {
            "input": "trim"
          },
          "value": true
        }
      },
      {
        "key": "layout",
        "label": "Verify layout and preprocessing for each sample",
        "doc": "Use 00_inputs/samples.normalized.tsv for the original single/paired call. Inspect 02_intermediate/quant_inputs.tsv by tab columns for read paths and its final trimmed flag. With a single-end row 04_reports/expression_summary.tsv can display false as layout and a blank trimmed field without trimming, or leave both fields blank after trimming. The report parser collapses empty tab fields. Use 01_logs/steps/06_salmon_quant.<sample_id>.log and quant.sf for the actual sample command and estimates.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/src/main.taf#L757-L767",
          "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/src/main.taf#L329-L381",
          "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/src/main.taf#L521-L581",
          "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/src/main.taf#L606-L648"
        ]
      },
      {
        "key": "reports",
        "label": "Locate QC and run provenance",
        "doc": "Open 04_reports/multiqc_report.html, transcript_stats.tsv, commands.sh, versions.tsv, methods.txt and flow_summary.tsv. 00_inputs/samples.tsv preserves the original table including extra columns, while samples.normalized.tsv retains only sample_id, resolved read1, resolved read2 and layout. 00_inputs/transcripts.fa is the copied transcriptome. 04_reports/commands.sh records the selected native options. The two quantmerge child launchers receive the generated shell script and the block arguments. Each script expands \"$@\" before --quants and keeps its own NumReads or TPM column. A block in an inactive conditional branch does not enable the tool.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/src/main.taf#L740-L755",
          "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/src/main.taf#L285-L326",
          "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/src/main.taf#L463-L480",
          "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/docs/help.md#L95-L109",
          "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/src/main.taf#L467-L473",
          "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/src/main.taf#L489-L506",
          "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/src/main.taf#L536-L565",
          "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/src/main.taf#L585-L591",
          "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/src/main.taf#L612-L637",
          "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/src/main.taf#L667-L702",
          "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/src/main.taf#L742-L748"
        ]
      },
      {
        "key": "diagnostics",
        "label": "Find progress or failure details",
        "doc": "The launcher reports progress through stderr and 01_logs/flow.log once initialized. 01_logs/steps/ holds tool-specific details. The transcript matrix is named in the completion message.",
        "kind": "stderr",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/src/main.taf#L55-L68"
        ]
      },
      {
        "key": "replacement",
        "label": "Check the scope of force",
        "doc": "Reusing an output directory with --force removes its five managed subtrees and run.manifest.json before detailed sample and mapping validation.",
        "kind": "side-effect",
        "quantity": "unknown",
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-expression-flow/blob/6605ad97bcea7519768f38c174d25baae3b26a49/src/main.taf#L250-L257"
        ],
        "when": {
          "op": "eq",
          "ref": {
            "input": "force"
          },
          "value": true
        }
      }
    ],
    "coverage": {
      "rules": "partial",
      "scenarios": "complete",
      "results": "partial",
      "bindings": "partial",
      "basis": "Five uses cover three FASTQ layouts and two optional alternative maps. File contents establish the actual layout, mappings and feature overlap. Only the two named single/mixed uses require the skip switch in the form; apply the same input-dependent precaution to mapped samples with single-end data. Keep the default TSV columns, filenames, ID space and other downstream contracts when using native arguments manually."
    }
  }
}
