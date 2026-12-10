{
  "cwlVersion": "v1.2",
  "$namespaces": {
    "taffish": "https://taffish.com/ns/cwl#"
  },
  "taffish:profile": "help-v1-draft5",
  "taffish:app": {
    "name": "rnaseq-count-flow",
    "command": "taf-rnaseq-count-flow",
    "version": "0.2.0-r1",
    "repository": "https://github.com/taffish/rnaseq-count-flow"
  },
  "taffish:revision": 2,
  "taffish:status": "ready",
  "taffish:entryCoverage": "complete",
  "taffish:entryBasis": "The tagged wrapper exposes a single callable RNA-seq counting Flow.",
  "taffish:baseLanguage": "en",
  "class": "CommandLineTool",
  "id": "#main",
  "baseCommand": [
    "taf-rnaseq-count-flow"
  ],
  "label": "Count single-end reads or paired fragments from aligned RNA-seq libraries",
  "doc": "Provide a BAM table, matching GTF annotation and a dedicated output directory. Choose the layout and strandedness for the whole cohort. Inspect 03_results/matrices/gene_counts.tsv and the per-sample Assigned rows in 03_results/assignment_summary.tsv. Paths inside the table resolve from its directory and must be visible to the native launcher. The Flow reports one pooled assigned-count threshold, and the matrix header remains gene_id for alternate grouping keys. Use the native launcher for help, version and --compile. The native launcher accepts three optional named step blocks. Delimit the individual argument values with @step-name: and @:, closing each block before the next Flow option. For example the released smoke script adds @multiqc-step: --quiet @:. All blocks may be left empty. The featureCounts block travels through the Subread shell script as positional arguments before the sample BAM paths. Keep any expert arguments compatible with the count matrix and assignment summary expected by this version.\n\nTo pass extra arguments on the native Flow command line, add @NAME: followed by the child arguments and close the block with @:. Use the matching package version and command below for option help. The Flow supplies its own inputs, outputs and step settings. These slots are manual and have no typed CWL input. Omitting a block passes no extra arguments for that slot. A block takes effect only when its step runs.\n@samtools-quickcheck-step: → samtools 1.23.1-r1 / samtools quickcheck\n@featurecounts-step: → subread 2.1.1-r2 / featureCounts\n@multiqc-step: → multiqc 1.35-r2 / multiqc",
  "inputs": [
    {
      "id": "bams",
      "type": "File",
      "label": "Sample table of coordinate-sorted BAMs",
      "doc": "Purpose: Name the BAM files to count and the sample names to put above their count columns.\nValue: Provide a tab-delimited table with an LF header and one row per sample. The exact required columns are sample_id and bam. Optional bai, condition and strandedness are kept. An extra batch column is accepted and dropped from the normalized table.\nIf omitted: Required. There is no input stream or single-BAM command option.\nConditions: Use unique sample IDs made of letters, digits, underscores, dots or hyphens. Choose IDs distinct from the fixed first matrix heading gene_id. Relative BAM and BAI paths resolve from the table directory. A missing, blank or dot bai is filled from the full BAM filename plus .bai when that file is nonempty; otherwise it stays a dot and this release continues. A stated BAI must exist and be nonempty. Its path is recorded but not passed to featureCounts or SAMtools quickcheck. Use coordinate-sorted BAMs from the same reference and one compatible library protocol. The wrapper does not establish sorting or reference compatibility.\nExample: fixtures/single.tsv can contain sample_id and bam with the row LeafA and bam/a.sorted.bam. Arrange for a CWL runner to make the BAM available at this path relative to the staged table.",
      "inputBinding": {
        "position": 1,
        "prefix": "--bams"
      },
      "taffish:cli": {
        "long": "--bams",
        "origin": "local"
      },
      "taffish:inputRole": "input-path"
    },
    {
      "id": "annotation",
      "type": "File",
      "label": "GTF annotation for the matching reference",
      "doc": "Purpose: Identify the reference features and attributes used to group alignments into rows.\nValue: Select a nonempty tab-separated GTF with the desired feature type in column 3 and quoted attributes in column 9. Use the same assembly and contig names as the BAMs.\nIf omitted: Required. The default feature and grouping key are exon and gene_id.\nConditions: The original is copied to 00_inputs/genes.gtf. The prepared GTF is a separate file. For target feature rows missing the selected key, this release tries the corresponding transcript row and can fall back to its transcript_id. Inspect the prepared annotation if the distinction between genes and transcripts matters. The text matcher can match a requested key inside a longer key. Check the actual attribute names even when the fill statistic is zero.\nExample: fixtures/garden.gtf can contain exon rows with gene_id \"LeafGene1\"; transcript_id \"LeafTx1\"; for the teaching BAM reference.",
      "inputBinding": {
        "position": 2,
        "prefix": "--annotation"
      },
      "taffish:cli": {
        "long": "--annotation",
        "origin": "local"
      },
      "taffish:inputRole": "input-path"
    },
    {
      "id": "outdir",
      "type": "string",
      "label": "Dedicated count output directory",
      "doc": "Purpose: Collect the count matrix, per-sample assignment information and associated reports.\nValue: An explicit path to a dedicated run directory. For normal CWL collection, use a fresh relative path in the runner working directory.\nIf omitted: Required. There is no implicit output location.\nConditions: An existing directory is refused unless force is selected. Its managed outputs are cleared before the staged annotation and each BAM are checked. Keep original inputs elsewhere. The root and current-directory guard compares strings; use a dedicated named directory and avoid aliases for the launch directory or root.\nExample: garden-count-single names a fresh relative directory for this classroom batch.",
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
      "label": "Threads for featureCounts",
      "doc": "Purpose: Set the thread count passed to the single featureCounts job that reads the sample BAMs.\nValue: A positive integer.\nIf omitted: The native value is 1.\nConditions: The setting is passed as featureCounts -T. It does not set a pool of SAMtools checks or MultiQC workers.\nExample: 4 requests four featureCounts threads.",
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
        "doc": "1"
      }
    },
    {
      "id": "strand",
      "type": "int?",
      "label": "Library strandedness for the batch",
      "doc": "Purpose: Tell featureCounts how read orientation relates to the annotated features.\nValue: Use 0 for unstranded, 1 for stranded in the forward sense or 2 for reverse stranded.\nIf omitted: The command passes 0 to featureCounts -s.\nConditions: Determine the intended value from the library protocol. This setting applies to all BAMs. The strandedness column in the sample table is recorded as supplied and does not select or override the command value.\nExample: 2 requests reverse-stranded counting for a cohort with that known protocol.",
      "inputBinding": {
        "position": 5,
        "prefix": "--strand"
      },
      "taffish:cli": {
        "long": "--strand",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "0"
      }
    },
    {
      "id": "feature_type",
      "type": "string?",
      "label": "GTF feature type",
      "doc": "Purpose: Select which rows of the annotation are considered by both local preparation and featureCounts -t.\nValue: Use a nonempty feature name exactly as it appears in GTF column 3. The release accepts ASCII letters, digits, underscore, dot, colon and hyphen.\nIf omitted: The native feature type is exon.\nConditions: The feature must occur in the annotation and be compatible with the selected grouping key. Inspect feature_rows and the validation log before interpreting results.\nExample: exon selects exon features from the teaching annotation.",
      "inputBinding": {
        "position": 6,
        "prefix": "--feature-type"
      },
      "taffish:cli": {
        "long": "--feature-type",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "exon"
      }
    },
    {
      "id": "attribute",
      "type": "string?",
      "label": "GTF attribute for grouping the counts",
      "doc": "Purpose: Select the GTF column-9 key passed to featureCounts -g and used by the local preparation step.\nValue: Use a nonempty, unambiguous attribute name. The release accepts ASCII letters, digits, underscore, dot, colon and hyphen.\nIf omitted: The native grouping attribute is gene_id.\nConditions: The matrix keeps gene_id as its first column heading even for a different grouping key. Check the run parameters and prepared GTF to determine what the values identify. Look for exact quoted keys and validate potential fallback transcript IDs.\nExample: transcript_id groups the exon rows by their transcript identifiers if the teaching GTF consistently contains that key.",
      "inputBinding": {
        "position": 7,
        "prefix": "--attribute"
      },
      "taffish:cli": {
        "long": "--attribute",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "gene_id"
      }
    },
    {
      "id": "min_mapq",
      "type": "int?",
      "label": "Minimum mapping quality during counting",
      "doc": "Purpose: Limit assignments to alignments meeting the selected mapping-quality threshold.\nValue: A nonnegative integer.\nIf omitted: The default is 0, which omits featureCounts -Q.\nConditions: A positive value is passed as featureCounts -Q in the single counting command. Input BAM files are read as supplied. The option is independent of the subsequent assigned-count threshold.\nExample: 10 adds -Q 10 to featureCounts.",
      "inputBinding": {
        "position": 8,
        "prefix": "--min-mapq"
      },
      "taffish:cli": {
        "long": "--min-mapq",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "0"
      }
    },
    {
      "id": "paired",
      "type": "boolean?",
      "label": "Count paired-end read pairs",
      "doc": "Purpose: Count paired fragments when all input libraries in this job are paired-end.\nValue: A presence flag without a value.\nIf omitted: Counting proceeds without -p and --countReadPairs.\nConditions: Enabling this flag supplies both featureCounts -p and --countReadPairs for the entire batch. Separate cohorts needing different paired modes. The Flow does not automatically choose the mode from filenames or table metadata.\nExample: Set --paired for paired-end teaching BAMs when the desired unit is a pair.",
      "inputBinding": {
        "position": 9,
        "prefix": "--paired"
      },
      "taffish:cli": {
        "long": "--paired",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "disabled"
      }
    },
    {
      "id": "min_assigned_reads",
      "type": "int?",
      "label": "Minimum assigned count across the batch",
      "doc": "Purpose: Stop the workflow when the sum of Assigned counts is below the requested cutoff.\nValue: A nonnegative integer in the units produced by featureCounts for this run.\nIf omitted: The default is 0. A zero total is allowed by this threshold.\nConditions: The comparison sums all Assigned rows across all samples after writing the matrix and long assignment table. Equality passes. A well-assigned sample can compensate for another with zero. In paired count mode the summary uses the assignment units reported for paired fragments. Inspect the per-sample Assigned rows separately.\nExample: With sample totals 0 and 7, a threshold of 7 passes; a threshold of 8 stops before the final reports.",
      "inputBinding": {
        "position": 10,
        "prefix": "--min-assigned-reads"
      },
      "taffish:cli": {
        "long": "--min-assigned-reads",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "0"
      }
    },
    {
      "id": "force",
      "type": "boolean?",
      "label": "Replace the managed outputs of an earlier run",
      "doc": "Purpose: Reuse an existing dedicated count directory by clearing its managed products before counting again.\nValue: A presence flag without a value.\nIf omitted: An existing output directory is refused.\nConditions: The entire 00_inputs, 01_logs, 02_intermediate, 03_results and 04_reports trees and root run.manifest.json are removed, including user files placed within those trees. An existing destination must be a directory. A later failure can leave a partial replacement.\nExample: Enable --force only for a dedicated teaching output whose managed contents may be replaced.",
      "inputBinding": {
        "position": 11,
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
      "label": "Run directory",
      "doc": "The complete run tree selected by --outdir inside the CWL working area.",
      "outputBinding": {
        "glob": "$(inputs.outdir)"
      }
    }
  ],
  "taffish:streams": {
    "stderr": {
      "role": "diagnostic",
      "doc": "Progress, failures and output locations go to stderr."
    }
  },
  "taffish:coverage": {
    "inputs": "partial",
    "outputs": "partial",
    "missingInputs": [
      "Native launcher controls -h/--help, -v/--version, --compile and the option terminator -- are available on the command line.",
      "@samtools-quickcheck-step: ... @: passes additional native tokens to SAMtools quickcheck before the individual BAM operand during validation.",
      "@featurecounts-step: ... @: passes additional native tokens to the featureCounts invocation inside the generated Subread shell script, after the fixed output path and before the ordered BAM paths.",
      "@multiqc-step: ... @: passes additional native tokens to MultiQC after the fixed reporting options, including --force and --quiet."
    ],
    "missingOutputs": [
      "The matrix, assignment summary, raw featureCounts tables, annotation copies and MultiQC companions are collected inside the Directory rather than as individual output ports."
    ],
    "basis": "All eleven ordinary options are modeled. BAM files referenced by a TSV are not independently staged CWL ports. Reference compatibility, input sort order and grouping-key interpretation need checking in the supplied files. The three native blocks rely on ordered argument tokens and explicit delimiters. Their names, tool positions and manual usage are documented outside the ordinary form fields."
  },
  "taffish:verification": [
    {
      "kind": "documentation",
      "result": "pass",
      "scope": [
        "Compared the fixed release help, input normalization, annotation preparation, native featureCounts command and fixed-source text summarizer.",
        "Checked the three named native blocks against the release help, command log templates and actual tool calls, including the inner featureCounts shell script."
      ],
      "evidence": "https://github.com/taffish/rnaseq-count-flow/blob/9ae73cdde467a0bd71b46f834c9fabc22059c25e/src/main.taf",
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
        "key": "named-output",
        "severity": "error",
        "doc": "Specify a named, dedicated run directory.",
        "assert": {
          "op": "ne",
          "ref": {
            "input": "outdir"
          },
          "value": ""
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-count-flow/blob/9ae73cdde467a0bd71b46f834c9fabc22059c25e/src/main.taf#L160-L176"
        ]
      },
      {
        "key": "output-not-root",
        "severity": "error",
        "doc": "Choose a run directory beneath the filesystem root.",
        "assert": {
          "op": "ne",
          "ref": {
            "input": "outdir"
          },
          "value": "/"
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-count-flow/blob/9ae73cdde467a0bd71b46f834c9fabc22059c25e/src/main.taf#L164-L176"
        ]
      },
      {
        "key": "minimum-threads",
        "severity": "error",
        "doc": "Supply an integer of at least 1.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "threads"
          },
          "value": 1
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-count-flow/blob/9ae73cdde467a0bd71b46f834c9fabc22059c25e/src/main.taf#L150-L152"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "threads"
          }
        }
      },
      {
        "key": "minimum-min-mapq",
        "severity": "error",
        "doc": "Supply an integer of at least 0.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "min_mapq"
          },
          "value": 0
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-count-flow/blob/9ae73cdde467a0bd71b46f834c9fabc22059c25e/src/main.taf#L150-L152"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "min_mapq"
          }
        }
      },
      {
        "key": "minimum-min-assigned-reads",
        "severity": "error",
        "doc": "Supply an integer of at least 0.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "min_assigned_reads"
          },
          "value": 0
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-count-flow/blob/9ae73cdde467a0bd71b46f834c9fabc22059c25e/src/main.taf#L150-L152"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "min_assigned_reads"
          }
        }
      },
      {
        "key": "strand-range",
        "severity": "error",
        "doc": "Choose strand 0, 1 or 2.",
        "assert": {
          "op": "all",
          "args": [
            {
              "op": "ge",
              "ref": {
                "input": "strand"
              },
              "value": 0
            },
            {
              "op": "le",
              "ref": {
                "input": "strand"
              },
              "value": 2
            }
          ]
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-count-flow/blob/9ae73cdde467a0bd71b46f834c9fabc22059c25e/src/main.taf#L135-L138"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "strand"
          }
        }
      },
      {
        "key": "nonempty-feature-type",
        "severity": "error",
        "doc": "Supply a nonempty GTF identifier.",
        "assert": {
          "op": "ne",
          "ref": {
            "input": "feature_type"
          },
          "value": ""
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-count-flow/blob/9ae73cdde467a0bd71b46f834c9fabc22059c25e/src/main.taf#L140-L148"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "feature_type"
          }
        }
      },
      {
        "key": "nonempty-attribute",
        "severity": "error",
        "doc": "Supply a nonempty GTF identifier.",
        "assert": {
          "op": "ne",
          "ref": {
            "input": "attribute"
          },
          "value": ""
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-count-flow/blob/9ae73cdde467a0bd71b46f834c9fabc22059c25e/src/main.taf#L140-L148"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "attribute"
          }
        }
      }
    ],
    "scenarios": [
      {
        "key": "single",
        "level": "basic",
        "kind": "analysis",
        "label": "Count single-end reads from BAMs",
        "doc": "Count a cohort with single-end BAMs. Provide the table, matching GTF and explicit output directory. Confirm the library protocol and row grouping. Open the counts matrix and assignment-by-sample table.",
        "context": {
          "stdin": "unused",
          "doc": "The native command takes its inputs from named files."
        },
        "inputs": [
          {
            "input": "bams"
          },
          {
            "input": "annotation"
          },
          {
            "input": "outdir"
          },
          {
            "input": "threads"
          },
          {
            "input": "strand"
          },
          {
            "input": "feature_type"
          },
          {
            "input": "attribute"
          },
          {
            "input": "min_mapq"
          },
          {
            "input": "paired"
          },
          {
            "input": "min_assigned_reads"
          },
          {
            "input": "force"
          }
        ],
        "common": [
          {
            "input": "bams"
          },
          {
            "input": "annotation"
          },
          {
            "input": "outdir"
          }
        ],
        "rules": [
          {
            "key": "use-single",
            "severity": "error",
            "doc": "Leave paired mode off for this library set.",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "paired"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "paired"
                  },
                  "value": false
                }
              ]
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-count-flow/blob/9ae73cdde467a0bd71b46f834c9fabc22059c25e/src/main.taf#L421-L431"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Use fixtures/single.tsv with literal tabs and LF, for example:\nsample_id\tbam\nLeafA\tbam/leaf-a.sorted.bam\nLeafB\tbam/leaf-b.sorted.bam\nThe row paths resolve beneath fixtures/. Place the two coordinate-sorted garden-plant BAMs there and use a matching fixtures/garden.gtf with exon rows containing gene_id and transcript_id. Choose a fresh output directory. All libraries in this example are single-end.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "bams"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/single.tsv"
                }
              },
              {
                "ref": {
                  "input": "annotation"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/garden.gtf"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "garden-count-single"
              }
            ]
          },
          {
            "key": "group-by-transcript",
            "doc": "Use the single-end inputs from minimal and a known forward-stranded protocol. Supply an annotation whose exon rows have unambiguous transcript_id attributes. The first matrix heading remains gene_id while its data identify transcripts.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "bams"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/single.tsv"
                }
              },
              {
                "ref": {
                  "input": "annotation"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/garden.gtf"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "garden-count-transcripts"
              },
              {
                "ref": {
                  "input": "strand"
                },
                "value": 1
              },
              {
                "ref": {
                  "input": "feature_type"
                },
                "value": "exon"
              },
              {
                "ref": {
                  "input": "attribute"
                },
                "value": "transcript_id"
              }
            ]
          }
        ],
        "results": [
          "tree",
          "matrix",
          "assigned",
          "raw-counts",
          "annotation",
          "report",
          "replace",
          "messages"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-count-flow/blob/9ae73cdde467a0bd71b46f834c9fabc22059c25e/docs/help.md",
          "https://github.com/taffish/rnaseq-count-flow/blob/9ae73cdde467a0bd71b46f834c9fabc22059c25e/README.md",
          "https://github.com/taffish/rnaseq-count-flow/blob/9ae73cdde467a0bd71b46f834c9fabc22059c25e/src/main.taf#L412-L456"
        ]
      },
      {
        "key": "paired",
        "level": "basic",
        "kind": "analysis",
        "label": "Count paired-end fragments from BAMs",
        "doc": "Count read pairs in a cohort with paired-end BAMs. Provide the table, matching GTF and explicit output directory. Confirm the library protocol and row grouping. Open the counts matrix and assignment-by-sample table.",
        "context": {
          "stdin": "unused",
          "doc": "The native command takes its inputs from named files."
        },
        "inputs": [
          {
            "input": "bams"
          },
          {
            "input": "annotation"
          },
          {
            "input": "outdir"
          },
          {
            "input": "threads"
          },
          {
            "input": "strand"
          },
          {
            "input": "feature_type"
          },
          {
            "input": "attribute"
          },
          {
            "input": "min_mapq"
          },
          {
            "input": "paired"
          },
          {
            "input": "min_assigned_reads"
          },
          {
            "input": "force"
          }
        ],
        "common": [
          {
            "input": "bams"
          },
          {
            "input": "annotation"
          },
          {
            "input": "outdir"
          },
          {
            "input": "paired"
          }
        ],
        "rules": [
          {
            "key": "use-paired",
            "severity": "error",
            "doc": "Enable paired mode for the entire library set.",
            "assert": {
              "op": "eq",
              "ref": {
                "input": "paired"
              },
              "value": true
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-count-flow/blob/9ae73cdde467a0bd71b46f834c9fabc22059c25e/src/main.taf#L421-L431"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Use fixtures/paired.tsv with literal tabs and LF, for example:\nsample_id\tbam\nLeafA\tbam/leaf-a.sorted.bam\nLeafB\tbam/leaf-b.sorted.bam\nThe row paths resolve beneath fixtures/. Place the two coordinate-sorted garden-plant BAMs there and use a matching fixtures/garden.gtf with exon rows containing gene_id and transcript_id. Choose a fresh output directory. All libraries in this example are paired-end.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "bams"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/paired.tsv"
                }
              },
              {
                "ref": {
                  "input": "annotation"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/garden.gtf"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "garden-count-paired"
              },
              {
                "ref": {
                  "input": "paired"
                },
                "value": true
              }
            ]
          },
          {
            "key": "reverse-stranded-pairs",
            "doc": "Use the paired teaching table and GTF from minimal with a known reverse-stranded library protocol. Request four featureCounts threads, a mapping quality floor of 10 and a pooled Assigned minimum of 7. Use force only for the named disposable classroom directory.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "bams"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/paired.tsv"
                }
              },
              {
                "ref": {
                  "input": "annotation"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/garden.gtf"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "garden-count-pair-refresh"
              },
              {
                "ref": {
                  "input": "paired"
                },
                "value": true
              },
              {
                "ref": {
                  "input": "threads"
                },
                "value": 4
              },
              {
                "ref": {
                  "input": "strand"
                },
                "value": 2
              },
              {
                "ref": {
                  "input": "min_mapq"
                },
                "value": 10
              },
              {
                "ref": {
                  "input": "min_assigned_reads"
                },
                "value": 7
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
          "matrix",
          "assigned",
          "raw-counts",
          "annotation",
          "report",
          "replace",
          "messages"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-count-flow/blob/9ae73cdde467a0bd71b46f834c9fabc22059c25e/docs/help.md",
          "https://github.com/taffish/rnaseq-count-flow/blob/9ae73cdde467a0bd71b46f834c9fabc22059c25e/README.md",
          "https://github.com/taffish/rnaseq-count-flow/blob/9ae73cdde467a0bd71b46f834c9fabc22059c25e/src/main.taf#L412-L456"
        ]
      }
    ],
    "results": [
      {
        "key": "tree",
        "label": "Collect the output directory",
        "doc": "Open the named directory for the matrix, assignment summaries and audit files. A failure can leave intermediate or partial results. Use a relative working-area path for normal CWL collection.",
        "kind": "directory",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-count-flow/blob/9ae73cdde467a0bd71b46f834c9fabc22059c25e/src/main.taf#L160-L207"
        ],
        "output": "run_directory"
      },
      {
        "key": "matrix",
        "label": "Open the downstream count matrix",
        "doc": "<outdir>/03_results/matrices/gene_counts.tsv has gene_id in its first header cell and one column for each sample in the normalized BAM-table order. The release relabels from that order, checks the number of columns and omits the six featureCounts metadata columns. Row identifiers belong to the selected --attribute even when the heading says gene_id. With --attribute transcript_id or fallback transcript identifiers, confirm the ID level before downstream use. The matrix can be written before a later assigned-count failure.",
        "kind": "file",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-count-flow/blob/9ae73cdde467a0bd71b46f834c9fabc22059c25e/src/main.taf#L468-L500"
        ]
      },
      {
        "key": "assigned",
        "label": "Read assignment status for each sample",
        "doc": "<outdir>/03_results/assignment_summary.tsv gives status, sample_id, count. Read each sample’s Assigned row. 03_results/featurecounts/featureCounts.txt.summary retains the original wide status table. 04_reports/count_summary.tsv and flow_summary.tsv record the pooled total. For example, if LeafB and LeafA have 0 and 7 assigned, --min-assigned-reads 7 passes and 8 fails. The cutoff does not test each sample separately. An absent Assigned label also sums to zero in the tagged text summarizer; check the raw status table when investigating a zero.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-count-flow/blob/9ae73cdde467a0bd71b46f834c9fabc22059c25e/src/main.taf#L502-L539",
          "https://github.com/taffish/rnaseq-count-flow/blob/9ae73cdde467a0bd71b46f834c9fabc22059c25e/src/main.taf#L574-L588"
        ]
      },
      {
        "key": "raw-counts",
        "label": "Inspect the original featureCounts outputs",
        "doc": "03_results/featurecounts/featureCounts.txt preserves the raw rows, feature metadata and BAM columns. The adjacent featureCounts.txt.summary preserves one status column and BAM-specific counts. Use these two files to check the transformed matrix, sample order and assignment labels. For expert runs, 02_intermediate/featurecounts.sh shows where the supplied featureCounts arguments are inserted as positional arguments. 04_reports/commands.sh records the intended command.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-count-flow/blob/9ae73cdde467a0bd71b46f834c9fabc22059c25e/src/main.taf#L431-L466",
          "https://github.com/taffish/rnaseq-count-flow/blob/9ae73cdde467a0bd71b46f834c9fabc22059c25e/src/main.taf#L431-L456"
        ]
      },
      {
        "key": "annotation",
        "label": "Check the actual grouping attributes and input records",
        "doc": "00_inputs/genes.gtf is the supplied annotation copy. Compare 02_intermediate/featurecounts_annotation.gtf with 02_intermediate/featurecounts_annotation_stats.tsv (feature_rows, filled_missing_attribute and unfilled_missing_attribute) and 01_logs/steps/01_validate_inputs.log. A missing key can be filled from a transcript record or from the transcript ID itself. A similarly named attribute can be mistaken for the requested key. An annotation error can leave a nonempty prepared file. Inspect selected feature rows and diagnostics even when the copy exists. 00_inputs/bam_files.tsv records five normalized columns and refers to the original BAMs; input_files.tsv records the paths used.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-count-flow/blob/9ae73cdde467a0bd71b46f834c9fabc22059c25e/src/main.taf#L229-L393",
          "https://github.com/taffish/rnaseq-count-flow/blob/9ae73cdde467a0bd71b46f834c9fabc22059c25e/src/main.taf#L314-L393"
        ]
      },
      {
        "key": "report",
        "label": "Open the report and inspect its provenance",
        "doc": "04_reports/multiqc_report.html is checked for nonempty content on successful completion. Keep the whole run directory for MultiQC data and assets. The methods, versions, commands and flow_summary files in 04_reports and the root run.manifest.json record the run. Four step logs live in 01_logs/steps and flow.log records progress.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-count-flow/blob/9ae73cdde467a0bd71b46f834c9fabc22059c25e/src/main.taf#L556-L637",
          "https://github.com/taffish/rnaseq-count-flow/blob/9ae73cdde467a0bd71b46f834c9fabc22059c25e/src/main.taf#L178-L217"
        ]
      },
      {
        "key": "replace",
        "label": "Check which files will be replaced",
        "doc": "With --force the five standard subtrees and the root run.manifest.json in an existing output directory are removed before sample validation. Other top-level entries remain.",
        "kind": "side-effect",
        "quantity": "unknown",
        "evidence": [
          "https://github.com/taffish/rnaseq-count-flow/blob/9ae73cdde467a0bd71b46f834c9fabc22059c25e/src/main.taf#L164-L176"
        ],
        "when": {
          "op": "eq",
          "ref": {
            "input": "force"
          },
          "value": true
        }
      },
      {
        "key": "messages",
        "label": "Find progress and completion messages",
        "doc": "The native Flow logs progress and failures to stderr and, after initialization, to 01_logs/flow.log. The final messages report the matrix and reports directory. Read files for data results.",
        "kind": "stderr",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-count-flow/blob/9ae73cdde467a0bd71b46f834c9fabc22059c25e/src/main.taf#L638-L640"
        ]
      }
    ],
    "coverage": {
      "rules": "partial",
      "scenarios": "complete",
      "results": "partial",
      "bindings": "partial",
      "basis": "Two basic uses distinguish single reads and paired counts. The typed controls capture the integer domain and minimum cutoffs. Exact GTF key spelling, matching references, output aliases, accessible BAM files and third-party scientific behavior require human or runtime verification. Described outputs assume that native arguments preserve the wrapper's fixed paths, expected table columns and status format."
    }
  }
}
