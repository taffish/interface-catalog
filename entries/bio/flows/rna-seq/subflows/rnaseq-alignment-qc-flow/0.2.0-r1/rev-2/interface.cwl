{
  "cwlVersion": "v1.2",
  "$namespaces": {
    "taffish": "https://taffish.com/ns/cwl#"
  },
  "taffish:profile": "help-v1-draft5",
  "taffish:app": {
    "name": "rnaseq-alignment-qc-flow",
    "command": "taf-rnaseq-alignment-qc-flow",
    "version": "0.2.0-r1",
    "repository": "https://github.com/taffish/rnaseq-alignment-qc-flow"
  },
  "taffish:revision": 2,
  "taffish:status": "ready",
  "taffish:entryCoverage": "complete",
  "taffish:entryBasis": "The tagged help and package expose one callable quality-control Flow with annotation and paired-library modes.",
  "taffish:baseLanguage": "en",
  "class": "CommandLineTool",
  "id": "#main",
  "baseCommand": [
    "taf-rnaseq-alignment-qc-flow"
  ],
  "label": "Inspect RNA-seq alignment quality from coordinate-sorted BAMs and gene annotations",
  "doc": "Provide an indexed BAM sample table and compatible GTF. Choose whether to supply an existing RSeQC gene model and whether the whole cohort uses paired-end Qualimap mode. Open 04_reports/multiqc_report.html and the nine-column per-sample RNA-seq QC summary. For the MAPQ-based unique count inspect 03_results/rseqc/<sample_id>.bam_stat.txt directly: this release can write the literal text mapq_cut or a fallback zero into unique_mapq_ge_cut. CLI paths resolve from the launch directory, row paths from the BAM table. A generic CWL runner must also expose those row-referenced BAMs and indices. Leading -h/--help, -v/--version, --compile and -- are manual launcher controls. Advanced users can pass more arguments on the native command line. Supply separate tokens between @step-name: and @:, then close the block before the next Flow option. For example the tagged smoke script appends @multiqc-step: --quiet @:. All ten blocks default to empty. Selecting a block does not turn on a branch. Keep any additional tool arguments compatible with the Flow's filenames and text parsers.\n\nTo pass extra arguments on the native Flow command line, add @NAME: followed by the child arguments and close the block with @:. Use the matching package version and command below for option help. The Flow supplies its own inputs, outputs and step settings. These slots are manual and have no typed CWL input. Omitting a block passes no extra arguments for that slot. A block takes effect only when its step runs.\n@samtools-quickcheck-step: → samtools 1.23.1-r1 / samtools quickcheck\n@gffread-bed-step: → gffread 0.12.9-r1 / gffread\n@samtools-flagstat-step: → samtools 1.23.1-r1 / samtools flagstat\n@samtools-idxstats-step: → samtools 1.23.1-r1 / samtools idxstats\n@rseqc-bam-stat-step: → rseqc 5.0.4-r2 / bam_stat.py\n@rseqc-infer-experiment-step: → rseqc 5.0.4-r2 / infer_experiment.py\n@rseqc-read-distribution-step: → rseqc 5.0.4-r2 / read_distribution.py\n@qualimap-rnaseq-pe-step: → qualimap 2.3-r1 / qualimap rnaseq\n@qualimap-rnaseq-se-step: → qualimap 2.3-r1 / qualimap rnaseq\n@multiqc-step: → multiqc 1.35-r2 / multiqc",
  "inputs": [
    {
      "id": "bams",
      "type": "File",
      "label": "Indexed RNA-seq BAM sample table",
      "doc": "Purpose: Select the coordinate-sorted BAM files for per-sample QC.\nValue: Supply one LF-delimited TSV with exact column names, at least one data row and the required sample_id and bam columns. Optional bai, condition and strandedness columns are preserved; extra columns, including batch, are dropped.\nIf omitted: Required for every run.\nConditions: Choose unique ordinary IDs such as Leaf1 using letters, digits, underscores, dots or hyphens. Avoid the reserved directory names dot and double dot: the character check accepts them but each ID becomes a Qualimap directory name. BAM/BAI paths within the table resolve relative to the table, independently of CLI paths. Each BAM needs a matching index. An absent, blank or dot bai field triggers lookup of the full BAM filename plus .bai. A nonempty explicit bai is checked for existence and recorded, but tools receive just the BAM path; keep a matching index where they can discover it. The Flow neither symlinks an external index beside the BAM nor verifies sort order or BAM/index correspondence.\nExample: fixtures/single-bams.tsv can contain sample_id and bam columns with a row for Leaf1 and bams/leaf.sorted.bam; provide bams/leaf.sorted.bam.bai alongside that BAM.",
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
      "id": "gtf",
      "type": "File",
      "label": "GTF gene annotation for the aligned genome",
      "doc": "Purpose: Supply the gene features used by Qualimap and, by default, the source for the RSeQC gene model.\nValue: One readable nonempty GTF matching BAM assembly, contig names and coordinates. Relative CLI paths resolve from the launch directory.\nIf omitted: Required even when a BED is supplied explicitly.\nConditions: The Flow copies this file to 00_inputs/genes.gtf. With no annotation BED, GffRead converts the copy into a BED gene model. The Flow checks file presence; validate annotation compatibility separately.\nExample: fixtures/garden.gtf contains transcript/exon annotations for the same garden plant reference as the teaching BAMs.",
      "inputBinding": {
        "position": 2,
        "prefix": "--gtf"
      },
      "taffish:cli": {
        "long": "--gtf",
        "origin": "local"
      },
      "taffish:inputRole": "input-path"
    },
    {
      "id": "annotation_bed",
      "type": "File?",
      "label": "Prepared RSeQC BED gene model",
      "doc": "Purpose: Use an existing gene model for the annotation-dependent RSeQC commands.\nValue: One readable nonempty RSeQC-compatible BED gene model, normally BED12 with transcript and exon blocks.\nIf omitted: GffRead generates 00_inputs/genes.bed from the required GTF.\nConditions: Supply a model compatible with the aligned reference and the required GTF. This file replaces only the BED-generation step; Qualimap still reads the GTF. Copying a file and checking that it is nonempty do not verify its format or reference.\nExample: fixtures/garden-transcripts.bed is a prepared BED12 gene model for bed-paired/minimal.",
      "inputBinding": {
        "position": 3,
        "prefix": "--annotation-bed"
      },
      "taffish:cli": {
        "long": "--annotation-bed",
        "origin": "local"
      },
      "taffish:inputRole": "input-path"
    },
    {
      "id": "outdir",
      "type": "string",
      "label": "Dedicated QC run directory",
      "doc": "Purpose: Collect per-sample results, the combined summary, MultiQC and provenance.\nValue: Provide an explicit dedicated path. Prefer a fresh relative directory within the working area when collecting the CWL Directory output.\nIf omitted: Required for every run.\nConditions: Existing locations are refused by default. With --force an existing directory has its managed contents removed before individual BAMs are validated. Avoid the working directory, aliases or input paths. Native absolute paths need separate collection handling in a CWL runner.\nExample: garden-qc is a fresh output location.",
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
      "label": "Thread count recorded in provenance",
      "doc": "Purpose: Record a requested thread count for the run.\nValue: A positive whole number.\nIf omitted: The native recorded value is 1.\nConditions: This release processes samples serially and does not pass this setting as a thread count to SAMtools, RSeQC, Qualimap or MultiQC.\nExample: 2 records two threads without changing the command-level scheduling.",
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
      "id": "java_mem_size",
      "type": "string?",
      "label": "Qualimap Java memory setting",
      "doc": "Purpose: Pass a JVM memory size to each Qualimap RNA-seq call.\nValue: A Java-compatible size such as 2G, as one value.\nIf omitted: The native default is 4G.\nConditions: The Flow requires nonempty text using ASCII letters, digits, underscore, dot or hyphen. A text value passing its character check can still be rejected by Qualimap or Java. Use memory appropriate for the environment.\nExample: 2G passes a two-gigabyte memory setting to Qualimap.",
      "inputBinding": {
        "position": 6,
        "prefix": "--java-mem-size"
      },
      "taffish:cli": {
        "long": "--java-mem-size",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "4G"
      }
    },
    {
      "id": "mapq",
      "type": "int?",
      "label": "RSeQC mapping-quality cutoff",
      "doc": "Purpose: Set the cutoff used by bam_stat.py and infer_experiment.py.\nValue: A nonnegative whole-number mapping quality score.\nIf omitted: The native default is 30.\nConditions: This value is not a BAM filter. It does not change input BAMs or the SAMtools, Qualimap and RSeQC read_distribution.py calls. See the summary results for the release-specific unique_mapq_ge_cut parsing problem.\nExample: 20 supplies -q 20 to the two RSeQC commands that accept it.",
      "inputBinding": {
        "position": 7,
        "prefix": "--mapq"
      },
      "taffish:cli": {
        "long": "--mapq",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "30"
      }
    },
    {
      "id": "infer_sample_size",
      "type": "int?",
      "label": "Read sample size for protocol inference",
      "doc": "Purpose: Set the read sampling count supplied to RSeQC infer_experiment.py.\nValue: A positive whole number of reads to sample.\nIf omitted: The native default is 200000.\nConditions: Only the inference module takes this setting. Its result is recorded separately; the Flow does not use it to change the Qualimap protocol.\nExample: 100000 is a request to sample up to the tool’s configured count of 100000 reads.",
      "inputBinding": {
        "position": 8,
        "prefix": "--infer-sample-size"
      },
      "taffish:cli": {
        "long": "--infer-sample-size",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "200000"
      }
    },
    {
      "id": "sequencing_protocol",
      "type": [
        "null",
        {
          "type": "enum",
          "symbols": [
            "non-strand-specific",
            "strand-specific-forward",
            "strand-specific-reverse"
          ]
        }
      ],
      "label": "Qualimap library protocol",
      "doc": "Purpose: Set the protocol used by Qualimap for every sample in this run.\nValue: Use non-strand-specific for an unstranded library, strand-specific-forward for a forward-stranded library, or strand-specific-reverse for a reverse-stranded library.\nIf omitted: Qualimap is called with non-strand-specific.\nConditions: This choice is independent of RSeQC inference. The table’s strandedness column is metadata. Group samples by the protocol and paired setting they actually need.\nExample: strand-specific-reverse selects the known protocol of the paired teaching libraries.",
      "inputBinding": {
        "position": 9,
        "prefix": "--sequencing-protocol"
      },
      "taffish:cli": {
        "long": "--sequencing-protocol",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "non-strand-specific"
      }
    },
    {
      "id": "paired",
      "type": "boolean?",
      "label": "Use paired-end mode in Qualimap",
      "doc": "Purpose: Add the Qualimap -pe argument for all listed BAMs.\nValue: Presence switch without a value.\nIf omitted: Qualimap is called without -pe.\nConditions: Use the actual library layout; there is no per-row paired switch or automatic assignment from a BAM, condition or strandedness column. The SAMtools and RSeQC commands do not receive this flag.\nExample: Enable --paired when the listed teaching libraries are paired-end.",
      "inputBinding": {
        "position": 10,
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
      "id": "force",
      "type": "boolean?",
      "label": "Replace existing managed run files",
      "doc": "Purpose: Reuse a dedicated directory by removing earlier managed outputs before rebuilding.\nValue: Presence switch without a value.\nIf omitted: An existing output path is refused.\nConditions: An existing path must be a directory. Its entire 00_inputs, 01_logs, 02_intermediate, 03_results, 04_reports subtrees and root run.manifest.json are removed, including handmade files within them. Other top-level entries remain. Keep inputs outside the managed paths. The root and current path guards compare strings rather than resolving all aliases.\nExample: Enable --force to refresh only a dedicated, disposable teaching run.",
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
      "label": "RNA-seq QC run directory",
      "doc": "The directory named by --outdir inside the CWL working area.",
      "outputBinding": {
        "glob": "$(inputs.outdir)"
      }
    }
  ],
  "taffish:streams": {
    "stderr": {
      "role": "diagnostic",
      "doc": "Progress, failures and the completion summary/report locations go to stderr."
    }
  },
  "taffish:coverage": {
    "inputs": "partial",
    "outputs": "partial",
    "missingInputs": [
      "Native launcher --help (-h), --version (-v), --compile and -- are manual controls.",
      "@samtools-quickcheck-step: ... @: passes native arguments to SAMtools quickcheck before the BAM operand during input validation.",
      "@gffread-bed-step: ... @: passes native arguments to GffRead before the GTF operand, only when the BED model is derived from the GTF.",
      "@samtools-flagstat-step: ... @: passes native arguments to SAMtools flagstat before the BAM operand for each sample.",
      "@samtools-idxstats-step: ... @: passes native arguments to SAMtools idxstats before the BAM operand for each sample.",
      "@rseqc-bam-stat-step: ... @: passes native arguments to RSeQC bam_stat.py before the fixed BAM and MAPQ arguments.",
      "@rseqc-infer-experiment-step: ... @: passes native arguments to RSeQC infer_experiment.py before the BAM, BED, sample size and MAPQ arguments.",
      "@rseqc-read-distribution-step: ... @: passes native arguments to RSeQC read_distribution.py before the BAM and BED arguments.",
      "@qualimap-rnaseq-pe-step: ... @: passes native arguments to Qualimap rnaseq before the fixed arguments in the paired branch selected with --paired.",
      "@qualimap-rnaseq-se-step: ... @: passes native arguments to Qualimap rnaseq before the fixed arguments in the branch used without --paired.",
      "@multiqc-step: ... @: passes native arguments to MultiQC after its fixed output name, JSON export, --force and --quiet arguments."
    ],
    "missingOutputs": [
      "Individual per-sample files and MultiQC companion data remain inside the declared Directory output."
    ],
    "basis": "All eleven ordinary analysis options are bound. The table’s BAM paths and colocated indices are not separate CWL input ports. Native sample validation does not prove correct sort order, index correspondence or annotation compatibility. The ten named blocks preserve an ordered token sequence with explicit native delimiters. They are documented for the native launcher and omitted from ordinary form fields."
  },
  "taffish:verification": [
    {
      "kind": "documentation",
      "result": "pass",
      "scope": [
        "Compared all named options, annotation routes, Qualimap paired branches, index lookup, raw data sources and summary parsing with the fixed source.",
        "Compared all ten optional native blocks with the tagged declarations, recorded commands and actual tool calls."
      ],
      "evidence": "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/src/main.taf",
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
        "doc": "For these usages, name a dedicated output directory explicitly.",
        "assert": {
          "op": "ne",
          "ref": {
            "input": "outdir"
          },
          "value": ""
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/src/main.taf#L195-L222"
        ]
      },
      {
        "key": "output-not-root",
        "severity": "error",
        "doc": "Choose a dedicated output location below the filesystem root.",
        "assert": {
          "op": "ne",
          "ref": {
            "input": "outdir"
          },
          "value": "/"
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/src/main.taf#L205-L222"
        ]
      },
      {
        "key": "memory-nonempty",
        "severity": "error",
        "doc": "Supply a nonempty JVM memory value when using this option.",
        "assert": {
          "op": "ne",
          "ref": {
            "input": "java_mem_size"
          },
          "value": ""
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/src/main.taf#L186-L188"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "java_mem_size"
          }
        }
      },
      {
        "key": "minimum-threads",
        "severity": "error",
        "doc": "Use a whole number of at least 1.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "threads"
          },
          "value": 1
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/src/main.taf#L175-L180"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "threads"
          }
        }
      },
      {
        "key": "minimum-mapq",
        "severity": "error",
        "doc": "Use a whole number of at least 0.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "mapq"
          },
          "value": 0
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/src/main.taf#L175-L180"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "mapq"
          }
        }
      },
      {
        "key": "minimum-infer-sample-size",
        "severity": "error",
        "doc": "Use a whole number of at least 1.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "infer_sample_size"
          },
          "value": 1
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/src/main.taf#L175-L180"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "infer_sample_size"
          }
        }
      }
    ],
    "scenarios": [
      {
        "key": "gtf-single",
        "level": "basic",
        "kind": "analysis",
        "label": "Derive the RSeQC gene model from GTF for single-end BAMs",
        "doc": "Use the GTF as the only annotation input and generate the RSeQC BED with GffRead. Leave --paired off for this single-end cohort. Use the per-sample QC tables, original RSeQC text and combined MultiQC report.",
        "context": {
          "stdin": "unused",
          "doc": "The native Flow reads the named table and annotation files. No stdin stream is used."
        },
        "inputs": [
          {
            "input": "bams"
          },
          {
            "input": "gtf"
          },
          {
            "input": "annotation_bed"
          },
          {
            "input": "outdir"
          },
          {
            "input": "threads"
          },
          {
            "input": "java_mem_size"
          },
          {
            "input": "mapq"
          },
          {
            "input": "infer_sample_size"
          },
          {
            "input": "sequencing_protocol"
          },
          {
            "input": "paired"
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
            "input": "gtf"
          },
          {
            "input": "outdir"
          }
        ],
        "rules": [
          {
            "key": "use-gtf",
            "severity": "error",
            "doc": "Omit the BED to generate it from GTF.",
            "assert": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "annotation_bed"
                }
              }
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/src/main.taf#L374-L392"
            ]
          },
          {
            "key": "use-single",
            "severity": "error",
            "doc": "Use Qualimap without paired-end mode.",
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
              "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/src/main.taf#L492-L527"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Place the following LF/tab-separated table in fixtures/single-bams.tsv:\nsample_id\tbam\nLeaf1\tbams/leaf1.sorted.bam\nProvide a nonempty coordinate-sorted single-end garden plant BAM and matching bams/leaf1.sorted.bam.bai beside it under fixtures/bams/. Provide fixtures/garden.gtf for the same reference. GffRead will generate the RSeQC BED from this annotation. Start with a fresh output directory.",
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
                  "location": "fixtures/single-bams.tsv"
                }
              },
              {
                "ref": {
                  "input": "gtf"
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
                "value": "garden-qc-gtf-single"
              }
            ]
          },
          {
            "key": "rseqc-sampling",
            "doc": "Use the same single-end teaching table, BAM, adjacent index and GTF as minimal. Change the two RSeQC settings. The recorded thread budget does not change serial execution.",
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
                  "location": "fixtures/single-bams.tsv"
                }
              },
              {
                "ref": {
                  "input": "gtf"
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
                "value": "garden-qc-sampling"
              },
              {
                "ref": {
                  "input": "threads"
                },
                "value": 2
              },
              {
                "ref": {
                  "input": "mapq"
                },
                "value": 20
              },
              {
                "ref": {
                  "input": "infer_sample_size"
                },
                "value": 100000
              }
            ]
          }
        ],
        "results": [
          "tree",
          "summary",
          "qc-html",
          "samtools",
          "rseqc",
          "qualimap",
          "annotations",
          "audit",
          "replace",
          "messages"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/docs/help.md",
          "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/README.md",
          "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/src/main.taf#L365-L396",
          "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/src/main.taf#L492-L529"
        ]
      },
      {
        "key": "gtf-paired",
        "level": "basic",
        "kind": "analysis",
        "label": "Derive the RSeQC gene model from GTF for paired-end BAMs",
        "doc": "Use the GTF as the only annotation input and generate the RSeQC BED with GffRead. Select --paired for all BAMs. Use the per-sample QC tables, original RSeQC text and combined MultiQC report.",
        "context": {
          "stdin": "unused",
          "doc": "The native Flow reads the named table and annotation files. No stdin stream is used."
        },
        "inputs": [
          {
            "input": "bams"
          },
          {
            "input": "gtf"
          },
          {
            "input": "annotation_bed"
          },
          {
            "input": "outdir"
          },
          {
            "input": "threads"
          },
          {
            "input": "java_mem_size"
          },
          {
            "input": "mapq"
          },
          {
            "input": "infer_sample_size"
          },
          {
            "input": "sequencing_protocol"
          },
          {
            "input": "paired"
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
            "input": "gtf"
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
            "key": "use-gtf",
            "severity": "error",
            "doc": "Omit the BED to generate it from GTF.",
            "assert": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "annotation_bed"
                }
              }
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/src/main.taf#L374-L392"
            ]
          },
          {
            "key": "use-paired",
            "severity": "error",
            "doc": "Enable --paired for this Qualimap usage.",
            "assert": {
              "op": "eq",
              "ref": {
                "input": "paired"
              },
              "value": true
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/src/main.taf#L492-L527"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Place the following LF/tab-separated table in fixtures/paired-bams.tsv:\nsample_id\tbam\tbai\tcondition\nPetal2\tbams/petal2.sorted.bam\tbams/petal2.sorted.bam.bai\tshade\nProvide a nonempty coordinate-sorted paired-end garden plant BAM and matching bams/petal2.sorted.bam.bai beside it under fixtures/bams/. Provide fixtures/garden.gtf for the same reference. GffRead will generate the RSeQC BED from this annotation. Start with a fresh output directory.",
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
                  "location": "fixtures/paired-bams.tsv"
                }
              },
              {
                "ref": {
                  "input": "gtf"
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
                "value": "garden-qc-gtf-paired"
              },
              {
                "ref": {
                  "input": "paired"
                },
                "value": true
              }
            ]
          }
        ],
        "results": [
          "tree",
          "summary",
          "qc-html",
          "samtools",
          "rseqc",
          "qualimap",
          "annotations",
          "audit",
          "replace",
          "messages"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/docs/help.md",
          "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/README.md",
          "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/src/main.taf#L365-L396",
          "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/src/main.taf#L492-L529"
        ]
      },
      {
        "key": "bed-single",
        "level": "basic",
        "kind": "analysis",
        "label": "Use a prepared RSeQC BED for single-end BAMs",
        "doc": "Use a prepared RSeQC gene-model BED plus the required GTF. Leave --paired off for this single-end cohort. Use the per-sample QC tables, original RSeQC text and combined MultiQC report.",
        "context": {
          "stdin": "unused",
          "doc": "The native Flow reads the named table and annotation files. No stdin stream is used."
        },
        "inputs": [
          {
            "input": "bams"
          },
          {
            "input": "gtf"
          },
          {
            "input": "annotation_bed"
          },
          {
            "input": "outdir"
          },
          {
            "input": "threads"
          },
          {
            "input": "java_mem_size"
          },
          {
            "input": "mapq"
          },
          {
            "input": "infer_sample_size"
          },
          {
            "input": "sequencing_protocol"
          },
          {
            "input": "paired"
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
            "input": "gtf"
          },
          {
            "input": "outdir"
          },
          {
            "input": "annotation_bed"
          }
        ],
        "rules": [
          {
            "key": "use-bed",
            "severity": "error",
            "doc": "Supply the prepared BED.",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "annotation_bed"
              }
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/src/main.taf#L374-L392"
            ]
          },
          {
            "key": "use-single",
            "severity": "error",
            "doc": "Use Qualimap without paired-end mode.",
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
              "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/src/main.taf#L492-L527"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Place the following LF/tab-separated table in fixtures/single-bams.tsv:\nsample_id\tbam\nLeaf1\tbams/leaf1.sorted.bam\nProvide a nonempty coordinate-sorted single-end garden plant BAM and matching bams/leaf1.sorted.bam.bai beside it under fixtures/bams/. Provide fixtures/garden.gtf for the same reference. Prepare fixtures/garden-transcripts.bed as the matching BED12 gene model. Start with a fresh output directory.",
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
                  "location": "fixtures/single-bams.tsv"
                }
              },
              {
                "ref": {
                  "input": "gtf"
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
                "value": "garden-qc-bed-single"
              },
              {
                "ref": {
                  "input": "annotation_bed"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/garden-transcripts.bed"
                }
              }
            ]
          }
        ],
        "results": [
          "tree",
          "summary",
          "qc-html",
          "samtools",
          "rseqc",
          "qualimap",
          "annotations",
          "audit",
          "replace",
          "messages"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/docs/help.md",
          "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/README.md",
          "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/src/main.taf#L365-L396",
          "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/src/main.taf#L492-L529"
        ]
      },
      {
        "key": "bed-paired",
        "level": "basic",
        "kind": "analysis",
        "label": "Use a prepared RSeQC BED for paired-end BAMs",
        "doc": "Use a prepared RSeQC gene-model BED plus the required GTF. Select --paired for all BAMs. Use the per-sample QC tables, original RSeQC text and combined MultiQC report.",
        "context": {
          "stdin": "unused",
          "doc": "The native Flow reads the named table and annotation files. No stdin stream is used."
        },
        "inputs": [
          {
            "input": "bams"
          },
          {
            "input": "gtf"
          },
          {
            "input": "annotation_bed"
          },
          {
            "input": "outdir"
          },
          {
            "input": "threads"
          },
          {
            "input": "java_mem_size"
          },
          {
            "input": "mapq"
          },
          {
            "input": "infer_sample_size"
          },
          {
            "input": "sequencing_protocol"
          },
          {
            "input": "paired"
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
            "input": "gtf"
          },
          {
            "input": "outdir"
          },
          {
            "input": "annotation_bed"
          },
          {
            "input": "paired"
          }
        ],
        "rules": [
          {
            "key": "use-bed",
            "severity": "error",
            "doc": "Supply the prepared BED.",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "annotation_bed"
              }
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/src/main.taf#L374-L392"
            ]
          },
          {
            "key": "use-paired",
            "severity": "error",
            "doc": "Enable --paired for this Qualimap usage.",
            "assert": {
              "op": "eq",
              "ref": {
                "input": "paired"
              },
              "value": true
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/src/main.taf#L492-L527"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Place the following LF/tab-separated table in fixtures/paired-bams.tsv:\nsample_id\tbam\tbai\tcondition\nPetal2\tbams/petal2.sorted.bam\tbams/petal2.sorted.bam.bai\tshade\nProvide a nonempty coordinate-sorted paired-end garden plant BAM and matching bams/petal2.sorted.bam.bai beside it under fixtures/bams/. Provide fixtures/garden.gtf for the same reference. Prepare fixtures/garden-transcripts.bed as the matching BED12 gene model. Start with a fresh output directory.",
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
                  "location": "fixtures/paired-bams.tsv"
                }
              },
              {
                "ref": {
                  "input": "gtf"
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
                "value": "garden-qc-bed-paired"
              },
              {
                "ref": {
                  "input": "annotation_bed"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/garden-transcripts.bed"
                }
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
            "key": "known-protocol",
            "doc": "Use the same paired-end teaching inputs and prepared BED as minimal. All libraries have the known reverse-stranded protocol. Refresh a dedicated disposable output tree kept separate from the inputs.",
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
                  "location": "fixtures/paired-bams.tsv"
                }
              },
              {
                "ref": {
                  "input": "gtf"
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
                "value": "garden-qc-protocol"
              },
              {
                "ref": {
                  "input": "annotation_bed"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/garden-transcripts.bed"
                }
              },
              {
                "ref": {
                  "input": "paired"
                },
                "value": true
              },
              {
                "ref": {
                  "input": "sequencing_protocol"
                },
                "value": "strand-specific-reverse"
              },
              {
                "ref": {
                  "input": "java_mem_size"
                },
                "value": "2G"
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
          "summary",
          "qc-html",
          "samtools",
          "rseqc",
          "qualimap",
          "annotations",
          "audit",
          "replace",
          "messages"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/docs/help.md",
          "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/README.md",
          "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/src/main.taf#L365-L396",
          "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/src/main.taf#L492-L529"
        ]
      }
    ],
    "results": [
      {
        "key": "tree",
        "label": "Find all managed outputs",
        "doc": "The chosen root contains input records, logs, intermediates, per-sample QC, reports and the run manifest. A failed run can leave a partial tree. Use a relative working-area path for CWL collection.",
        "kind": "directory",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/src/main.taf#L205-L249"
        ],
        "output": "run_directory"
      },
      {
        "key": "summary",
        "label": "Read the per-sample RNA-seq QC summary",
        "doc": "03_results/rnaseq_qc_summary.tsv and its byte-for-byte copy 04_reports/rnaseq_qc_summary.tsv contain sample IDs, RSeQC records, mapping and feature-assignment metrics, Qualimap aligned reads and supplied condition/strandedness. Do not read unique_mapq_ge_cut as a reliable count in this release. For the illustrative source line “mapq >= mapq_cut (unique): 80”, the parser writes the text mapq_cut instead of 80 because it splits at the equals sign in >=. A missing matching label falls back to 0. Under the output root, open <outdir>/03_results/rseqc/<sample_id>.bam_stat.txt, find the original “mapq >= mapq_cut (unique):” label and read the number after the colon. This applies whether the BED was supplied or generated from GTF. Other missing text labels can also fall back to 0 or 0.00; check raw files before interpreting zero as a measurement. These are QC observations; there is no automatic sample-level pass/fail decision.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/src/main.taf#L531-L555",
          "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/src/main.taf#L133-L168"
        ]
      },
      {
        "key": "qc-html",
        "label": "Open the aggregated alignment QC report",
        "doc": "The Flow checks that 04_reports/multiqc_report.html is nonempty. MultiQC scans the run tree with JSON data export. Keep associated assets with the output directory; the tag does not enforce a particular companion JSON filename.",
        "kind": "file",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/src/main.taf#L557-L571"
        ]
      },
      {
        "key": "samtools",
        "label": "Inspect BAM mapping and index statistics",
        "doc": "For each sample, 03_results/samtools/<sample_id>.flagstat.txt and <sample_id>.idxstats.tsv retain the SAMtools outputs. Earlier quickcheck is recorded in the validation log. MAPQ and paired settings do not filter these files.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/src/main.taf#L407-L441"
        ]
      },
      {
        "key": "rseqc",
        "label": "Inspect the original RSeQC text for each sample",
        "doc": "03_results/rseqc/ holds <sample_id>.bam_stat.txt, <sample_id>.infer_experiment.txt and <sample_id>.read_distribution.txt. Use bam_stat.txt for the underlying MAPQ-based count, infer_experiment.txt for protocol inference with diagnostics, and read_distribution.txt for feature-assignment totals.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/src/main.taf#L443-L490"
        ]
      },
      {
        "key": "qualimap",
        "label": "Open individual Qualimap reports",
        "doc": "03_results/qualimap/<sample_id>/ holds the Qualimap HTML report (qualimapReport.html) and rnaseq_qc_results.txt. Each sample uses the same GTF and the batch-wide paired and protocol settings.",
        "kind": "directory",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/src/main.taf#L492-L529",
          "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/README.md"
        ]
      },
      {
        "key": "annotations",
        "label": "Trace the annotation and BAM references",
        "doc": "00_inputs/genes.gtf is a local copy. 00_inputs/genes.bed is either the supplied model or a conversion from GTF. 00_inputs/input_files.tsv and 02_intermediate/annotation/bed_source.tsv record that choice. 00_inputs/bam_files.tsv records five normalized columns and refers to original BAMs/BAIs by path; staging just the TSV does not copy those files. The manifest records null for a derived BED in inputs.annotation_bed and the resulting local BED path in outputs.annotation_bed.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/src/main.taf#L273-L396",
          "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/src/main.taf#L599-L633"
        ]
      },
      {
        "key": "audit",
        "label": "Recover run provenance and step diagnostics",
        "doc": "04_reports/flow_summary.tsv, commands.sh, versions.tsv and methods.txt, plus run.manifest.json, record settings, paths and tools. 01_logs/flow.log and six step logs under 01_logs/steps include separate 04_qualimap and 04_summarize_qc records. commands.sh records supplied arguments alongside the managed step commands for the paths that run. Raw step tokens are not independent fields of the root manifest.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/src/main.taf#L573-L636",
          "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/src/main.taf#L365-L383",
          "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/src/main.taf#L415-L432",
          "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/src/main.taf#L451-L519",
          "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/src/main.taf#L557-L562"
        ]
      },
      {
        "key": "replace",
        "label": "Account for managed output replacement",
        "doc": "When --force reuses an existing dedicated directory the Flow removes all five managed subtrees and the root run.manifest.json before validating individual BAM paths or invoking tools. Other top-level names stay outside that replacement.",
        "kind": "side-effect",
        "quantity": "unknown",
        "evidence": [
          "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/src/main.taf#L205-L221"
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
        "label": "Read run progress and the completion locations",
        "doc": "The two final status messages go to stderr and the initialized flow.log, giving the path of 03_results/rnaseq_qc_summary.tsv and the reports directory. Command diagnostics are routed to step logs. The Flow does not promise a stdout data result.",
        "kind": "stderr",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/src/main.taf#L638-L639"
        ]
      }
    ],
    "coverage": {
      "rules": "partial",
      "scenarios": "complete",
      "results": "partial",
      "bindings": "partial",
      "basis": "Four use cases cover the two annotation sources and two Qualimap library modes. The explicit dedicated destination is a usage-level rule. The native output guard uses string equality and cannot protect all aliases. Java heap syntax, safe sample names, resources and index discovery are additional manual or runtime checks. The unique_mapq_ge_cut summary column is unreliable; review per-sample RSeQC text. Use the native launcher for branch-specific step arguments. The managed outputs described here assume additional arguments preserve the Flow's output contracts."
    }
  }
}
