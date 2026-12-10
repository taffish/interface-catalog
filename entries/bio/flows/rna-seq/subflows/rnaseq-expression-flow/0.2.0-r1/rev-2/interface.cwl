{
  "cwlVersion": "v1.2",
  "$namespaces": {
    "taffish": "https://taffish.com/ns/cwl#"
  },
  "taffish:profile": "help-v1-draft5",
  "taffish:app": {
    "name": "rnaseq-expression-flow",
    "command": "taf-rnaseq-expression-flow",
    "version": "0.2.0-r1",
    "repository": "https://github.com/taffish/rnaseq-expression-flow"
  },
  "taffish:revision": 2,
  "taffish:status": "ready",
  "taffish:entryCoverage": "complete",
  "taffish:entryBasis": "The fixed package exposes one callable command without a subcommand.",
  "taffish:baseLanguage": "en",
  "class": "CommandLineTool",
  "id": "#main",
  "baseCommand": [
    "taf-rnaseq-expression-flow"
  ],
  "label": "Quantify RNA-seq samples against a prebuilt Salmon index",
  "doc": "Supply a tab-delimited FASTQ sample table, prebuilt Salmon index, matching transcript-to-gene table and a dedicated output directory. Read per-sample estimates and both gene and transcript matrices. For any single-end rows use --skip-fastqc and verify the original sample layout in 00_inputs/samples.normalized.tsv. Native help, version and --compile are available from the launcher. This release also accepts ten optional native step argument blocks. Open the exact @step-name:, supply the native words, then close with @: before the next Flow option. Blocks default to empty. Inspect the native --compile plan before use: an unknown block may be ignored, and an unclosed block may consume the next Flow option.\n\nTo pass extra arguments on the native Flow command line, add @NAME: followed by the child arguments and close the block with @:. Use the matching package version and command below for option help. The Flow supplies its own inputs, outputs and step settings. These slots are manual and have no typed CWL input. Omitting a block passes no extra arguments for that slot. A block takes effect only when its step runs.\n@fastqc-pe-step: → fastqc 0.12.1-r1 / fastqc\n@fastqc-se-step: → fastqc 0.12.1-r1 / fastqc\n@fastp-pe-step: → fastp 1.3.3-r3 / fastp\n@fastp-se-step: → fastp 1.3.3-r3 / fastp\n@salmon-quant-pe-step: → salmon 1.11.4-r1 / salmon quant\n@salmon-quant-se-step: → salmon 1.11.4-r1 / salmon quant\n@tximport-step: → bioconductor-rnaseq 3.23-r1 / rnaseq-tximport\n@salmon-quantmerge-counts-step: → salmon 1.11.4-r1 / salmon quantmerge\n@salmon-quantmerge-tpm-step: → salmon 1.11.4-r1 / salmon quantmerge\n@multiqc-step: → multiqc 1.35-r2 / multiqc",
  "inputs": [
    {
      "id": "samples",
      "type": "File",
      "label": "FASTQ sample table and read layout",
      "doc": "Purpose: Identify the libraries and the one or two read files to quantify for each sample.\nValue: A tab-delimited table with exact sample_id and read1 headers. An optional read2 column supplies the second mate. A blank read2 cell or an omitted column means single-end. At least one sample row is required. Relative read paths resolve beside this table.\nIf omitted: Required for every use. Input comes from named files.\nConditions: Use unique sample IDs made of ASCII letters, digits, underscore, dot or hyphen. Reserve . and .. and use distinct sample directory names. Keep all referenced FASTQs visible beside the staged table or at readable absolute paths. A dot in read2 is a path. With any single-end row enable skip-fastqc. Before trimming mixed rows, ensure that a single-end ID does not equal a paired ID plus _R1 or _R2, because their cleaned filenames coincide.\nExample: Use fixtures/single.tsv, fixtures/paired.tsv or fixtures/mixed.tsv as prepared in the corresponding example.",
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
      "id": "index",
      "type": "Directory",
      "label": "Prebuilt Salmon transcriptome index",
      "doc": "Purpose: Choose the transcript reference used by every sample.\nValue: A complete prebuilt Salmon index directory, such as the salmon_index directory from rnaseq-index-flow. Keep all members together; pass the directory itself.\nIf omitted: Required for every use. The Flow consumes an existing index.\nConditions: The native guard requires a directory and a nonempty info.json. This marker alone cannot establish that Salmon can load the index, that the reads are appropriate, or that its transcript names match the mapping. Use the mapping belonging to the same reference.\nExample: Use fixtures/reference/salmon_index from the prepared reference bundle in the single-end teaching example.",
      "inputBinding": {
        "position": 2,
        "prefix": "--index"
      },
      "taffish:cli": {
        "long": "--index",
        "origin": "local"
      },
      "taffish:inputRole": "input-path"
    },
    {
      "id": "tx2gene",
      "type": "File",
      "label": "Transcript-to-gene table from the same reference",
      "doc": "Purpose: Tell tximport which gene should receive each transcript estimate in the three gene-level matrices.\nValue: A table with a header and columns tx_id and gene_id. Use tab-separated exact reference IDs; include transcript version suffixes where present.\nIf omitted: Required even if only the transcript-level matrices will be used.\nConditions: The release first checks file readability. Its fixed helper selects the two named columns; if either name is absent it uses the first two columns in transcript, gene order, and rejects a one-column fallback. Supply unambiguous pairs and the same transcript IDs as quant.sf Name. The default invocation keeps version suffixes. Passing @tximport-step: --ignore-tx-version @: forwards a different matching policy to the gene-level helper.\nExample: Use fixtures/reference/tx2gene.tsv from the same bundle as fixtures/reference/salmon_index.",
      "inputBinding": {
        "position": 3,
        "prefix": "--tx2gene"
      },
      "taffish:cli": {
        "long": "--tx2gene",
        "origin": "local"
      },
      "taffish:inputRole": "input-path"
    },
    {
      "id": "outdir",
      "type": "string",
      "label": "Dedicated expression result directory",
      "doc": "Purpose: Choose where to collect sample estimates, matrices, QC and run provenance.\nValue: A new writable directory. Relative paths are resolved from the native launch directory. Use a relative child for collecting the CWL Directory output.\nIf omitted: Required for every use.\nConditions: The wrapper rejects an empty value, dot, dot-dot and the root directory. An existing path requires force and must be a directory. Keep the index, reads and mapping outside managed output subtrees.\nExample: leaf-expression names a fresh directory for the single-end example.",
      "inputBinding": {
        "position": 4,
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
      "label": "Worker threads for read processing and Salmon quant",
      "doc": "Purpose: Set the worker count passed to FastQC, fastp and Salmon quant.\nValue: A positive whole number of threads.\nIf omitted: The native default is 1.\nConditions: The tximport helper, the two Salmon quantmerge scripts and MultiQC get no thread option from this parameter.\nExample: 2 requests two threads for the supported commands.",
      "inputBinding": {
        "position": 5,
        "prefix": "--threads"
      },
      "taffish:cli": {
        "long": "--threads",
        "origin": "local",
        "short": "-t"
      },
      "taffish:nativeDefault": {
        "doc": "1"
      }
    },
    {
      "id": "library_type",
      "type": "string?",
      "label": "Salmon library type",
      "doc": "Purpose: Choose how Salmon interprets the orientation of reads in each library.\nValue: A Salmon library-type code. Uppercase A asks Salmon to infer the type.\nIf omitted: The native default is A.\nConditions: The same string is passed to every per-sample call. Use A or a code compatible with all participating libraries. The Flow itself does not enumerate preparation-specific Salmon codes.\nExample: A enables the automatic mode used in the release smoke script.",
      "inputBinding": {
        "position": 6,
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
      "doc": "Purpose: Choose the quantification program used with the prebuilt index.\nValue: salmon is the sole supported machine value in this release.\nIf omitted: The native default is salmon.\nConditions: The wrapper rejects another value before opening the samples or reference.\nExample: Set salmon to make the requested engine explicit.",
      "inputBinding": {
        "position": 7,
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
      "id": "min_assigned_frags",
      "type": "int?",
      "label": "Minimum assigned fragments per sample",
      "doc": "Purpose: Set the minimum number of assigned fragments for each Salmon quant call.\nValue: A non-negative integer in fragments. Zero is accepted by the wrapper.\nIf omitted: The native default is 10.\nConditions: This threshold concerns per-sample quantification. Use a suitable value for the data size. It does not set the number of genes or transcripts kept in later matrices.\nExample: 1 is used for the small release teaching libraries.",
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
      "id": "counts_from_abundance",
      "type": [
        "null",
        {
          "type": "enum",
          "symbols": [
            "no",
            "scaledTPM",
            "lengthScaledTPM",
            "dtuScaledTPM"
          ]
        }
      ],
      "label": "How tximport derives gene counts",
      "doc": "Purpose: Choose the countsFromAbundance mode for tximport when constructing the gene count matrix.\nValue: The case-sensitive modes are no (use estimated counts), scaledTPM (scale abundance to library size), lengthScaledTPM (account for average transcript length before library-size scaling), and dtuScaledTPM (a transcript-usage-oriented scaling mode).\nIf omitted: The native default is the literal string no.\nConditions: All four strings are accepted by the wrapper. The helper requests gene-level summarization with tx2gene and does not set txOut. A successful dtuScaledTPM run in this configuration is unverified. Consult 01_logs/steps/05_tximport.log for a helper error. The independent transcript NumReads and TPM merges use the original Salmon files.\nExample: lengthScaledTPM requests length-scaled gene counts in the paired example.",
      "inputBinding": {
        "position": 9,
        "prefix": "--counts-from-abundance"
      },
      "taffish:cli": {
        "long": "--counts-from-abundance",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "no"
      }
    },
    {
      "id": "trim",
      "type": "boolean?",
      "label": "Clean the reads before quantification",
      "doc": "Purpose: Run fastp per sample and pass cleaned files to Salmon instead of the original reads.\nValue: An enabled switch takes no additional argument.\nIf omitted: The native default quantifies the original read paths.\nConditions: Before enabling, check the output names for every sample. Single-end reads use <id>.clean.fastq.gz and paired reads use <id>_R1.clean.fastq.gz and <id>_R2.clean.fastq.gz. Their names must be distinct across the run. Fastp also writes sample-specific HTML and JSON.\nExample: Enable trim in the mixed teaching example with distinct Leaf_S and Petal_P sample IDs.",
      "inputBinding": {
        "position": 10,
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
      "label": "Skip the raw FastQC stage",
      "doc": "Purpose: Bypass raw FastQC for the entire table and keep quantification and MultiQC enabled.\nValue: An enabled switch takes no additional argument.\nIf omitted: The native Flow attempts FastQC on each row.\nConditions: For any single-end row use this switch in this version. Although its normalized read2 field is empty, the POSIX tab reader can collapse it and attempt to pass literal single to FastQC as another filename. Paired rows with two real paths retain their fields.\nExample: Enable skip-fastqc for fixtures/single.tsv or fixtures/mixed.tsv.",
      "inputBinding": {
        "position": 11,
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
      "label": "Replace an existing managed run",
      "doc": "Purpose: Permit a rerun in a dedicated result directory.\nValue: An enabled switch takes no additional argument.\nIf omitted: An existing destination causes an error.\nConditions: The Flow removes 00_inputs, 01_logs, 02_intermediate, 03_results, 04_reports and run.manifest.json under that destination before detailed sample validation; any files inside those trees are removed. Use a directory dedicated to this run.\nExample: Enable force only for the disposable leaf-expression-refresh example.",
      "inputBinding": {
        "position": 12,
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
      "doc": "Progress and errors. The Flow also keeps step-specific diagnostic files."
    }
  },
  "taffish:coverage": {
    "inputs": "partial",
    "outputs": "partial",
    "missingInputs": [
      "Use native launcher controls -h/--help, -v/--version, --compile and -- manually.",
      "@fastqc-pe-step: ... @: forwards tokens to raw FastQC after both read filenames when the native shell sees a second field; a single-end row with an empty read2 can accidentally enter this branch.",
      "@fastqc-se-step: ... @: forwards tokens to raw FastQC after the sole filename when the shell actually sees an empty read2; for single-end examples skip raw FastQC.",
      "@fastp-pe-step: ... @: forwards tokens to paired-end fastp after the fixed thread count when trimming is enabled.",
      "@fastp-se-step: ... @: forwards tokens to single-end fastp after the fixed thread count when trimming is enabled.",
      "@salmon-quant-pe-step: ... @: forwards tokens to paired Salmon quant after the quiet option.",
      "@salmon-quant-se-step: ... @: forwards tokens to single-end Salmon quant after the quiet option.",
      "@tximport-step: ... @: forwards tokens to the rnaseq-tximport helper after --force; its optional --ignore-tx-version can override exact matching for the gene summary.",
      "@salmon-quantmerge-counts-step: ... @: forwards tokens to the generated counts merge script, which forwards these tokens to Salmon quantmerge before --quants and selects NumReads.",
      "@salmon-quantmerge-tpm-step: ... @: forwards tokens to the generated TPM merge script, which forwards these tokens to Salmon quantmerge before --quants and selects TPM.",
      "@multiqc-step: ... @: forwards tokens to the MultiQC command after the fixed --quiet."
    ],
    "missingOutputs": [
      "Individual estimates, matrices and reports are contained in run_directory."
    ],
    "basis": "All twelve ordinary options are bound. Checking referenced read files, a loadable index and reference ID correspondence requires user data. The ten manual blocks have separate native delimiters, call sites and tool-specific arguments."
  },
  "taffish:verification": [
    {
      "kind": "documentation",
      "result": "pass",
      "scope": [
        "Compared release sources, native help, teaching setup and the pinned tximport helper for reference, input and matrix interpretation.",
        "Compared the ten native step blocks to their declarations, logged and dispatched commands, and both generated quantmerge scripts. The typed examples use default child arguments."
      ],
      "evidence": "https://github.com/taffish/rnaseq-expression-flow/blob/919b315ad3a21068c2b6aacc3afada85b4199efd/src/main.taf",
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
        "doc": "Choose a dedicated result directory.",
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
          "https://github.com/taffish/rnaseq-expression-flow/blob/919b315ad3a21068c2b6aacc3afada85b4199efd/src/main.taf#L162-L175"
        ]
      },
      {
        "key": "positive-threads",
        "severity": "error",
        "doc": "Use at least one worker thread.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "threads"
          },
          "value": 1
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-expression-flow/blob/919b315ad3a21068c2b6aacc3afada85b4199efd/src/main.taf#L148-L151"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "threads"
          }
        }
      },
      {
        "key": "fragment-threshold",
        "severity": "error",
        "doc": "Use a non-negative per-sample fragment threshold.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "min_assigned_frags"
          },
          "value": 0
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-expression-flow/blob/919b315ad3a21068c2b6aacc3afada85b4199efd/src/main.taf#L153-L155"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "min_assigned_frags"
          }
        }
      }
    ],
    "scenarios": [
      {
        "key": "single-end",
        "label": "Quantify single-end libraries with the reference bundle",
        "doc": "Choose this use for a table with one read file per sample. Supply the sample table, prebuilt index, matching transcript-to-gene map and new output directory. Enable skip-fastqc for this release. Both gene and transcript matrices are generated.",
        "level": "basic",
        "kind": "analysis",
        "context": {
          "stdin": "unused",
          "doc": "Use named files and a complete prebuilt index. Make the FASTQs referenced by the table visible in the run environment."
        },
        "inputs": [
          {
            "input": "samples"
          },
          {
            "input": "index"
          },
          {
            "input": "tx2gene"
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
            "input": "min_assigned_frags"
          },
          {
            "input": "counts_from_abundance"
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
            "input": "index"
          },
          {
            "input": "tx2gene"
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
            "key": "skip-single-fastqc",
            "severity": "error",
            "doc": "Enable skip-fastqc for this use to avoid interpreting the single-end layout field as another input path.",
            "assert": {
              "op": "eq",
              "ref": {
                "input": "skip_fastqc"
              },
              "value": true
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-expression-flow/blob/919b315ad3a21068c2b6aacc3afada85b4199efd/src/main.taf#L340-L377"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Copy this release’s testdata/samples.tsv as fixtures/single.tsv and its two reads S1.fq and S2.fq under fixtures/reads/. Prepare a complete Salmon index and matching tx2gene.tsv from the teaching transcripts.fa and tx2gene.tsv, as in the setup in tests/smoke.sh. Place that bundle at fixtures/reference/salmon_index and fixtures/reference/tx2gene.tsv. The tiny dataset uses a minimum of one assigned fragment. Quantify the untrimmed reads and open each quant.sf.",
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
                  "input": "index"
                },
                "value": {
                  "class": "Directory",
                  "location": "fixtures/reference/salmon_index"
                }
              },
              {
                "ref": {
                  "input": "tx2gene"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/reference/tx2gene.tsv"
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
                  "input": "min_assigned_frags"
                },
                "value": 1
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "leaf-expression"
              }
            ]
          },
          {
            "key": "refresh",
            "doc": "Copy this release’s testdata/samples.tsv as fixtures/single.tsv and its two reads S1.fq and S2.fq under fixtures/reads/. Prepare a complete Salmon index and matching tx2gene.tsv from the teaching transcripts.fa and tx2gene.tsv, as in the setup in tests/smoke.sh. Place that bundle at fixtures/reference/salmon_index and fixtures/reference/tx2gene.tsv. The tiny dataset uses a minimum of one assigned fragment. Use only a disposable existing leaf-expression-refresh directory. Replace its managed outputs, clean the reads with fastp, and verify the final trimmed field in quant_inputs.tsv.",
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
                  "input": "index"
                },
                "value": {
                  "class": "Directory",
                  "location": "fixtures/reference/salmon_index"
                }
              },
              {
                "ref": {
                  "input": "tx2gene"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/reference/tx2gene.tsv"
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
                  "input": "min_assigned_frags"
                },
                "value": 1
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "leaf-expression-refresh"
              },
              {
                "ref": {
                  "input": "trim"
                },
                "value": true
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
          "run-tree",
          "quants",
          "gene-matrices",
          "transcript-matrices",
          "sample-layout",
          "raw-qc",
          "preprocessing",
          "qc-report",
          "inputs-reports",
          "messages",
          "replacement"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-expression-flow/blob/919b315ad3a21068c2b6aacc3afada85b4199efd/docs/help.md",
          "https://github.com/taffish/rnaseq-expression-flow/blob/919b315ad3a21068c2b6aacc3afada85b4199efd/README.md",
          "https://github.com/taffish/rnaseq-expression-flow/blob/919b315ad3a21068c2b6aacc3afada85b4199efd/tests/smoke.sh",
          "https://github.com/taffish/rnaseq-expression-flow/blob/919b315ad3a21068c2b6aacc3afada85b4199efd/src/main.taf#L261-L377",
          "https://github.com/taffish/bioconductor-rnaseq/blob/cb26b858867006d8646b15b5452e45ad75763b59/docker/R/rnaseq_tximport.R#L65-L85"
        ]
      },
      {
        "key": "paired-end",
        "label": "Quantify matched paired-end libraries",
        "doc": "Choose this use if every row has real read1 and read2 files. A matching prebuilt reference and transcript-to-gene mapping are required. Raw FastQC reads both mates, then Salmon quantifies the pair by sample.",
        "level": "basic",
        "kind": "analysis",
        "context": {
          "stdin": "unused",
          "doc": "Use named files and a complete prebuilt index. Make the FASTQs referenced by the table visible in the run environment."
        },
        "inputs": [
          {
            "input": "samples"
          },
          {
            "input": "index"
          },
          {
            "input": "tx2gene"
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
            "input": "min_assigned_frags"
          },
          {
            "input": "counts_from_abundance"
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
            "input": "index"
          },
          {
            "input": "tx2gene"
          },
          {
            "input": "outdir"
          }
        ],
        "rules": [],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Prepare a local plant transcriptome bundle with its complete matching Salmon index and tx2gene.tsv at fixtures/plant-reference/. Provide matching paired RNA-seq reads in fixtures/reads/. Create fixtures/paired.tsv with actual tabs:\nsample_id\tread1\tread2\nPetal_P\treads/left.fq\treads/right.fq\nThe mate order is left then right, and the library must have enough assignable fragments for the requested threshold. Use a new output directory; keep the default gene-count mode.",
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
                  "input": "index"
                },
                "value": {
                  "class": "Directory",
                  "location": "fixtures/plant-reference/salmon_index"
                }
              },
              {
                "ref": {
                  "input": "tx2gene"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/plant-reference/tx2gene.tsv"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "petal-expression"
              }
            ]
          },
          {
            "key": "scaled-gene-counts",
            "doc": "Prepare a local plant transcriptome bundle with its complete matching Salmon index and tx2gene.tsv at fixtures/plant-reference/. Provide matching paired RNA-seq reads in fixtures/reads/. Create fixtures/paired.tsv with actual tabs:\nsample_id\tread1\tread2\nPetal_P\treads/left.fq\treads/right.fq\nThe mate order is left then right, and the library must have enough assignable fragments for the requested threshold. Request length-scaled tximport counts with the same index and map. Set two worker threads, name Salmon explicitly and infer library type.",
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
                  "input": "index"
                },
                "value": {
                  "class": "Directory",
                  "location": "fixtures/plant-reference/salmon_index"
                }
              },
              {
                "ref": {
                  "input": "tx2gene"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/plant-reference/tx2gene.tsv"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "petal-length-scaled"
              },
              {
                "ref": {
                  "input": "quantifier"
                },
                "value": "salmon"
              },
              {
                "ref": {
                  "input": "library_type"
                },
                "value": "A"
              },
              {
                "ref": {
                  "input": "threads"
                },
                "value": 2
              },
              {
                "ref": {
                  "input": "counts_from_abundance"
                },
                "value": "lengthScaledTPM"
              }
            ]
          }
        ],
        "results": [
          "run-tree",
          "quants",
          "gene-matrices",
          "transcript-matrices",
          "sample-layout",
          "raw-qc",
          "preprocessing",
          "qc-report",
          "inputs-reports",
          "messages",
          "replacement"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-expression-flow/blob/919b315ad3a21068c2b6aacc3afada85b4199efd/docs/help.md",
          "https://github.com/taffish/rnaseq-expression-flow/blob/919b315ad3a21068c2b6aacc3afada85b4199efd/README.md",
          "https://github.com/taffish/rnaseq-expression-flow/blob/919b315ad3a21068c2b6aacc3afada85b4199efd/tests/smoke.sh",
          "https://github.com/taffish/rnaseq-expression-flow/blob/919b315ad3a21068c2b6aacc3afada85b4199efd/src/main.taf#L441-L509",
          "https://github.com/taffish/bioconductor-rnaseq/blob/cb26b858867006d8646b15b5452e45ad75763b59/docker/R/rnaseq_tximport.R#L65-L85"
        ]
      },
      {
        "key": "mixed-layout",
        "label": "Quantify single-end and paired libraries together",
        "doc": "Choose this use to place both layouts into the same reference-space matrices. A blank read2 marks a single-end row. Enable skip-fastqc for the whole table. Verify original read layouts and actual trimming in the normalized sample and quantification input tables.",
        "level": "basic",
        "kind": "analysis",
        "context": {
          "stdin": "unused",
          "doc": "Use named files and a complete prebuilt index. Make the FASTQs referenced by the table visible in the run environment."
        },
        "inputs": [
          {
            "input": "samples"
          },
          {
            "input": "index"
          },
          {
            "input": "tx2gene"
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
            "input": "min_assigned_frags"
          },
          {
            "input": "counts_from_abundance"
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
            "input": "index"
          },
          {
            "input": "tx2gene"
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
            "key": "skip-single-fastqc",
            "severity": "error",
            "doc": "Enable skip-fastqc for this use to avoid interpreting the single-end layout field as another input path.",
            "assert": {
              "op": "eq",
              "ref": {
                "input": "skip_fastqc"
              },
              "value": true
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-expression-flow/blob/919b315ad3a21068c2b6aacc3afada85b4199efd/src/main.taf#L340-L377"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Use the same compatible plant reference and matching map at fixtures/plant-reference/. Supply one single-end and one paired library under fixtures/reads/. In fixtures/mixed.tsv keep the third column of the first sample empty:\nsample_id\tread1\tread2\nLeaf_S\treads/leaf.fq\t\nPetal_P\treads/left.fq\treads/right.fq\nKeep the mate names and sample IDs distinct. Use reads with enough assignable fragments for the selected settings. Use a fresh destination and inspect both matrix headers.",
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
                  "input": "index"
                },
                "value": {
                  "class": "Directory",
                  "location": "fixtures/plant-reference/salmon_index"
                }
              },
              {
                "ref": {
                  "input": "tx2gene"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/plant-reference/tx2gene.tsv"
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
                  "input": "outdir"
                },
                "value": "leaf-petal-expression"
              }
            ]
          },
          {
            "key": "trim-and-scale",
            "doc": "Use the same compatible plant reference and matching map at fixtures/plant-reference/. Supply one single-end and one paired library under fixtures/reads/. In fixtures/mixed.tsv keep the third column of the first sample empty:\nsample_id\tread1\tread2\nLeaf_S\treads/leaf.fq\t\nPetal_P\treads/left.fq\treads/right.fq\nKeep the mate names and sample IDs distinct. Use reads with enough assignable fragments for the selected settings. The sample IDs here give distinct cleaned filenames. Run fastp and request scaledTPM gene counts. Compare those gene counts with the independently merged transcript NumReads.",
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
                  "input": "index"
                },
                "value": {
                  "class": "Directory",
                  "location": "fixtures/plant-reference/salmon_index"
                }
              },
              {
                "ref": {
                  "input": "tx2gene"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/plant-reference/tx2gene.tsv"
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
                  "input": "outdir"
                },
                "value": "leaf-petal-trimmed"
              },
              {
                "ref": {
                  "input": "trim"
                },
                "value": true
              },
              {
                "ref": {
                  "input": "counts_from_abundance"
                },
                "value": "scaledTPM"
              }
            ]
          }
        ],
        "results": [
          "run-tree",
          "quants",
          "gene-matrices",
          "transcript-matrices",
          "sample-layout",
          "raw-qc",
          "preprocessing",
          "qc-report",
          "inputs-reports",
          "messages",
          "replacement"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-expression-flow/blob/919b315ad3a21068c2b6aacc3afada85b4199efd/docs/help.md",
          "https://github.com/taffish/rnaseq-expression-flow/blob/919b315ad3a21068c2b6aacc3afada85b4199efd/README.md",
          "https://github.com/taffish/rnaseq-expression-flow/blob/919b315ad3a21068c2b6aacc3afada85b4199efd/tests/smoke.sh",
          "https://github.com/taffish/rnaseq-expression-flow/blob/919b315ad3a21068c2b6aacc3afada85b4199efd/src/main.taf#L379-L487",
          "https://github.com/taffish/bioconductor-rnaseq/blob/cb26b858867006d8646b15b5452e45ad75763b59/docker/R/rnaseq_tximport.R#L65-L85"
        ]
      }
    ],
    "results": [
      {
        "key": "run-tree",
        "label": "Collect the complete run",
        "doc": "All managed files are under --outdir: 00_inputs, 01_logs, 02_intermediate, 03_results, 04_reports and run.manifest.json. A failed run can leave a partial tree.",
        "kind": "directory",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-expression-flow/blob/919b315ad3a21068c2b6aacc3afada85b4199efd/src/main.taf#L186-L231"
        ],
        "output": "run_directory"
      },
      {
        "key": "quants",
        "label": "Locate per-sample Salmon estimates",
        "doc": "Open 03_results/salmon/<sample_id>/quant.sf for transcript Name, Length, EffectiveLength, TPM and estimated NumReads. 04_reports/quant_files.tsv pairs sample with the corresponding file in input-row order. For estimated_num_reads the wrapper adds the fifth column of quant.sf and prints three decimals. This is an estimated fragment total, which may be fractional.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-expression-flow/blob/919b315ad3a21068c2b6aacc3afada85b4199efd/src/main.taf#L441-L487",
          "https://github.com/taffish/rnaseq-expression-flow/blob/919b315ad3a21068c2b6aacc3afada85b4199efd/src/main.taf#L135-L137",
          "https://github.com/taffish/rnaseq-expression-flow/blob/919b315ad3a21068c2b6aacc3afada85b4199efd/src/main.taf#L591-L601"
        ]
      },
      {
        "key": "gene-matrices",
        "label": "Read the gene-level tximport matrices",
        "doc": "03_results/matrices/gene_counts.tsv, gene_tpm.tsv and gene_length.tsv are copied from 02_intermediate/tximport/counts.tsv, abundance.tsv and length.tsv. The first column is gene_id, followed by sample columns. The gene count values depend on countsFromAbundance and can be fractional. gene_tpm holds gene abundances and gene_length the sample-specific average transcript length used by tximport. Inspect the helper run.manifest.json and tximport.rds in 02_intermediate/tximport/. The default helper keeps transcript version suffixes. An expert may pass @tximport-step: --ignore-tx-version @: to the gene-level import. The separate transcript merge still reads the original Salmon identifiers.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-expression-flow/blob/919b315ad3a21068c2b6aacc3afada85b4199efd/src/main.taf#L490-L509",
          "https://github.com/taffish/bioconductor-rnaseq/blob/cb26b858867006d8646b15b5452e45ad75763b59/docker/R/rnaseq_tximport.R#L65-L89",
          "https://github.com/taffish/bioconductor-rnaseq/blob/cb26b858867006d8646b15b5452e45ad75763b59/docker/R/rnaseq_common.R#L37-L45",
          "https://github.com/taffish/rnaseq-expression-flow/blob/919b315ad3a21068c2b6aacc3afada85b4199efd/src/main.taf#L489-L498",
          "https://github.com/taffish/bioconductor-rnaseq/blob/cb26b858867006d8646b15b5452e45ad75763b59/docker/R/rnaseq_tximport.R#L23-L26",
          "https://github.com/taffish/bioconductor-rnaseq/blob/cb26b858867006d8646b15b5452e45ad75763b59/docker/R/rnaseq_tximport.R#L75-L81"
        ]
      },
      {
        "key": "transcript-matrices",
        "label": "Read the transcript-level Salmon merges",
        "doc": "03_results/matrices/transcript_counts.tsv uses the NumReads column, and transcript_tpm.tsv uses TPM. Both use the same sample order. The Flow rewrites the first header cell to tx_id and otherwise preserves the merged data. Consult the original 03_results/salmon/<sample_id>/quant.sf for an individual estimate. These merges are independent of countsFromAbundance.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-expression-flow/blob/919b315ad3a21068c2b6aacc3afada85b4199efd/src/main.taf#L511-L572"
        ]
      },
      {
        "key": "sample-layout",
        "label": "Verify read layout and preprocessing",
        "doc": "04_reports/expression_summary.tsv includes sample_id, layout, trimmed, quant_sf and estimated_num_reads. On single-end rows its shell reader may put false in layout and leave trimmed empty when untrimmed; after fastp both fields may be blank. Read 00_inputs/samples.normalized.tsv for original layout, and 02_intermediate/quant_inputs.tsv for actual read paths and its final trimmed field. Check 01_logs/steps/04_salmon_quant.<sample_id>.log for the actual call.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-expression-flow/blob/919b315ad3a21068c2b6aacc3afada85b4199efd/src/main.taf#L591-L601",
          "https://github.com/taffish/rnaseq-expression-flow/blob/919b315ad3a21068c2b6aacc3afada85b4199efd/src/main.taf#L261-L315",
          "https://github.com/taffish/rnaseq-expression-flow/blob/919b315ad3a21068c2b6aacc3afada85b4199efd/src/main.taf#L383-L438",
          "https://github.com/taffish/rnaseq-expression-flow/blob/919b315ad3a21068c2b6aacc3afada85b4199efd/src/main.taf#L441-L487"
        ]
      },
      {
        "key": "raw-qc",
        "label": "Find raw FastQC reports when enabled",
        "doc": "With raw FastQC enabled, find sample-specific results in 03_results/fastqc/<sample_id>/ and logs under 01_logs/steps/02_fastqc.<sample_id>.log. When skipped the Flow still creates the managed fastqc directory and writes a skip notice to 02_fastqc.log.",
        "kind": "file",
        "quantity": "zero-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-expression-flow/blob/919b315ad3a21068c2b6aacc3afada85b4199efd/src/main.taf#L340-L377"
        ],
        "when": {
          "op": "not",
          "arg": {
            "op": "eq",
            "ref": {
              "input": "skip_fastqc"
            },
            "value": true
          }
        }
      },
      {
        "key": "preprocessing",
        "label": "Inspect fastp reports and retained cleaned reads",
        "doc": "When trim is enabled, 03_results/fastp/<id>.fastp.html and .json describe preprocessing; 02_intermediate/trimmed/ contains one or two cleaned reads per sample. Use 02_intermediate/quant_inputs.tsv to identify the files used.",
        "kind": "file",
        "quantity": "zero-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-expression-flow/blob/919b315ad3a21068c2b6aacc3afada85b4199efd/src/main.taf#L383-L438"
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
        "key": "qc-report",
        "label": "Read the run-wide MultiQC report",
        "doc": "Open 04_reports/multiqc_report.html. MultiQC scans the output directory after quantification and matrix construction. A skipped FastQC or fastp stage has no corresponding per-sample report.",
        "kind": "file",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-expression-flow/blob/919b315ad3a21068c2b6aacc3afada85b4199efd/src/main.taf#L574-L589"
        ]
      },
      {
        "key": "inputs-reports",
        "label": "Trace reference, sample and matrix provenance",
        "doc": "00_inputs/samples.tsv and tx2gene.tsv are input copies; samples.normalized.tsv and input_files.tsv record resolved paths. The complete index stays at the supplied location. 04_reports/ contains commands.sh, versions.tsv, methods.txt and flow_summary.tsv. The summary counts data rows in gene_counts.tsv and transcript_counts.tsv; it does not count genes with positive expression. run.manifest.json records parameters and main outputs. 04_reports/commands.sh records the selected child arguments. The FastQC blocks follow the read filenames in their respective command branches. A block in an inactive branch does not enable that step. The two quantmerge launchers invoke sh with a generated script and the extra words. Each script inserts \"$@\" before --quants; the two fixed columns are NumReads and TPM.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-expression-flow/blob/919b315ad3a21068c2b6aacc3afada85b4199efd/src/main.taf#L603-L675",
          "https://github.com/taffish/rnaseq-expression-flow/blob/919b315ad3a21068c2b6aacc3afada85b4199efd/src/main.taf#L219-L256",
          "https://github.com/taffish/bioconductor-rnaseq/blob/cb26b858867006d8646b15b5452e45ad75763b59/docker/R/rnaseq_tximport.R#L90-L111",
          "https://github.com/taffish/rnaseq-expression-flow/blob/919b315ad3a21068c2b6aacc3afada85b4199efd/docs/help.md#L91-L104",
          "https://github.com/taffish/rnaseq-expression-flow/blob/919b315ad3a21068c2b6aacc3afada85b4199efd/src/main.taf#L348-L364",
          "https://github.com/taffish/rnaseq-expression-flow/blob/919b315ad3a21068c2b6aacc3afada85b4199efd/src/main.taf#L392-L423",
          "https://github.com/taffish/rnaseq-expression-flow/blob/919b315ad3a21068c2b6aacc3afada85b4199efd/src/main.taf#L450-L477",
          "https://github.com/taffish/rnaseq-expression-flow/blob/919b315ad3a21068c2b6aacc3afada85b4199efd/src/main.taf#L489-L498",
          "https://github.com/taffish/rnaseq-expression-flow/blob/919b315ad3a21068c2b6aacc3afada85b4199efd/src/main.taf#L526-L563",
          "https://github.com/taffish/rnaseq-expression-flow/blob/919b315ad3a21068c2b6aacc3afada85b4199efd/src/main.taf#L573-L582"
        ]
      },
      {
        "key": "messages",
        "label": "Read progress and diagnostics",
        "doc": "Progress and failure messages go to stderr and, after initialization, to 01_logs/flow.log. Salmon, tximport, the two separate quantmerge steps and MultiQC have their own logs in 01_logs/steps/.",
        "kind": "stderr",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-expression-flow/blob/919b315ad3a21068c2b6aacc3afada85b4199efd/src/main.taf#L52-L64",
          "https://github.com/taffish/rnaseq-expression-flow/blob/919b315ad3a21068c2b6aacc3afada85b4199efd/src/main.taf#L490-L505",
          "https://github.com/taffish/rnaseq-expression-flow/blob/919b315ad3a21068c2b6aacc3afada85b4199efd/src/main.taf#L526-L570"
        ]
      },
      {
        "key": "replacement",
        "label": "Understand replacement on rerun",
        "doc": "With --force an existing result directory loses the five managed subtrees and run.manifest.json, including files stored in them. This cleanup occurs before the full sample table and helper mapping checks.",
        "kind": "side-effect",
        "quantity": "unknown",
        "evidence": [
          "https://github.com/taffish/rnaseq-expression-flow/blob/919b315ad3a21068c2b6aacc3afada85b4199efd/src/main.taf#L186-L193"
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
      "basis": "Three table layouts share the native entry point and always require the index and gene map. File contents determine layout. A Directory binding cannot verify index integrity. Single and mixed uses explicitly enable skip-fastqc because the native FastQC loop can consume the single layout field as a filename. The typed examples use empty step blocks. Changing child options can change the input or downstream output contract. Inspect the command log when comparing runs."
    }
  }
}
