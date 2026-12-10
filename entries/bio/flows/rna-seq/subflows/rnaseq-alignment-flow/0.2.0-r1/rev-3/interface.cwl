{
  "cwlVersion": "v1.2",
  "$namespaces": {
    "taffish": "https://taffish.com/ns/cwl#"
  },
  "taffish:profile": "help-v1-draft5",
  "taffish:app": {
    "name": "rnaseq-alignment-flow",
    "command": "taf-rnaseq-alignment-flow",
    "version": "0.2.0-r1",
    "repository": "https://github.com/taffish/rnaseq-alignment-flow"
  },
  "taffish:revision": 3,
  "taffish:status": "ready",
  "taffish:entryCoverage": "complete",
  "taffish:entryBasis": "The fixed release provides one callable RNA-seq alignment wrapper and no analysis subcommands.",
  "taffish:baseLanguage": "en",
  "class": "CommandLineTool",
  "id": "#main",
  "baseCommand": [
    "taf-rnaseq-alignment-flow"
  ],
  "label": "Align single-end and paired-end RNA libraries to a prebuilt genome index",
  "doc": "Choose a single-end, paired-end or mixed-layout FASTQ sample table. Each requires --samples, --index and --outdir. Native paths given on the command line are relative to the launch directory; read paths inside TSV are relative to the table. Staging just the table does not stage reads, and the string-valued prefix does not stage index shards. Make both available deliberately. Results are coordinate-sorted BAM/BAI and MultiQC. This release does not create the reference index. Leading -h/--help, -v/--version, --compile and -- are launcher controls. For advanced parameters, use the native launcher and enclose separate argument tokens between @step-name: and @:. Blocks start empty and apply only when their named command runs. Spell the declared name exactly: an unknown block can compile without forwarding its contents. Close each block with @: before the next top-level option; without the terminator a later --threads 4 was consumed as a MultiQC argument while the outer thread value stayed at 2. For example, append @multiqc-step: --quiet @: to the mixed-layout/minimal job. The release smoke uses this harmless repeated flag to check forwarding after the fixed --quiet. Keep coordinate sorting, the expected BAM/BAI and report paths, and the plain flagstat format when adding native options. Changing these can invalidate the summary or prevent output collection.\n\nTo pass extra arguments on the native Flow command line, add @NAME: followed by the child arguments and close the block with @:. Use the matching package version and command below for option help. The Flow supplies its own inputs, outputs and step settings. These slots are manual and have no typed CWL input. Omitting a block passes no extra arguments for that slot. A block takes effect only when its step runs.\n@fastp-pe-step: → fastp 1.3.3-r3 / fastp\n@fastp-se-step: → fastp 1.3.3-r3 / fastp\n@hisat2-align-pe-step: → hisat2 2.2.2-r2 / hisat2\n@hisat2-align-se-step: → hisat2 2.2.2-r2 / hisat2\n@samtools-sort-step: → samtools 1.23.1-r1 / samtools sort\n@samtools-index-step: → samtools 1.23.1-r1 / samtools index\n@samtools-quickcheck-step: → samtools 1.23.1-r1 / samtools quickcheck\n@samtools-flagstat-step: → samtools 1.23.1-r1 / samtools flagstat\n@samtools-idxstats-step: → samtools 1.23.1-r1 / samtools idxstats\n@samtools-mapq-filter-step: → samtools 1.23.1-r1 / samtools view\n@samtools-mapq-index-step: → samtools 1.23.1-r1 / samtools index\n@multiqc-step: → multiqc 1.35-r2 / multiqc",
  "inputs": [
    {
      "id": "samples",
      "type": "File",
      "label": "FASTQ sample table",
      "doc": "Purpose: Choose the RNA libraries to align to the same prebuilt reference.\nValue: One nonempty tab-separated table using LF line endings with exact column names and at least one sample row. A terminal carriage return in a CRLF header becomes part of the last column name: a trailing read2 can go unrecognized and paired rows can be taken as single-end; a trailing read1 can be reported missing. Required columns: sample_id and read1. Add read2 for paired rows. Optional library_layout is single-end or paired-end; condition is copied as metadata. Extra columns are discarded from the normalized copy.\nIf omitted: The launcher requires a sample table in every usage.\nConditions: Use unique IDs containing letters, digits, dots, underscores or hyphens. Choose ordinary IDs such as Leaf1. Each ID is used in filenames: keep derived trimmed FASTQ names distinct between single and paired samples, and keep temporary MAPQ-filtered BAM names distinct from every final BAM. For example, paired Leaf and single Leaf.R1 would both write Leaf.R1.fastq.gz when trimming. At MAPQ 10, Leaf uses the temporary Leaf.mapq10.sorted.bam and cleanup may remove its .bai, overlapping the final paths of a sample called Leaf.mapq10. Earlier outputs can be lost depending on processing order. The Flow checks duplicate IDs but does not check these derived collisions. Paths to nonempty FASTQ files in the table are relative to its own directory unless absolute. Leave read2 empty or omit its column for single-end input; a literal dot is only an internal placeholder.\nExample: See the single-end/minimal, paired-end/minimal and mixed-layout/minimal examples for complete teaching tables.",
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
      "type": "string",
      "label": "Prebuilt HISAT2 index prefix or directory",
      "doc": "Purpose: Choose the existing genome index against which the libraries will be aligned.\nValue: Give the common index filename prefix without a numbered suffix, or a directory with precisely one top-level *.1.ht2 or *.1.ht2l match. Both extensions for the same basename count as two matches and the directory is rejected. The prefix itself need not be a file.\nIf omitted: The launcher requires an index argument.\nConditions: Supply all matching shards from a complete HISAT2 index. The Flow checks only that the first standard or large-index shard is nonempty. It does not build an index or accept a genome FASTA as a substitute. Relative native prefixes and directories resolve from the launch directory. Runners must make all shards accessible separately: this string does not stage the directory.\nExample: fixtures/garden-ref/genome is the prefix for fixtures/garden-ref/genome.1.ht2 and its companion shards. fixtures/garden-ref can also be used when it contains exactly one such prefix.",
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
      "id": "aligner",
      "type": [
        "null",
        {
          "type": "enum",
          "symbols": [
            "hisat2"
          ]
        }
      ],
      "label": "Alignment program",
      "doc": "Purpose: Select the supported spliced RNA aligner.\nValue: hisat2 is the only supported selector in this release.\nIf omitted: The native default is hisat2.\nConditions: The package explicitly rejects star and other names. Provide a prebuilt HISAT2 index.\nExample: hisat2 uses the matching garden reference index.",
      "inputBinding": {
        "position": 3,
        "prefix": "--aligner"
      },
      "taffish:cli": {
        "long": "--aligner",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "hisat2"
      }
    },
    {
      "id": "outdir",
      "type": "string",
      "label": "Dedicated alignment run directory",
      "doc": "Purpose: Collect the BAMs, report, alignment logs and run record together.\nValue: Supply one fresh dedicated path. Prefer a relative output name inside the runner work area for CWL Directory collection.\nIf omitted: The launcher requires one output directory.\nConditions: Native CLI also accepts absolute paths. Avoid the working directory, its aliases, the filesystem root and paths containing inputs. Existing output is refused unless --force is given. Guards compare path spellings; they do not canonicalize every alias. Failure can leave partial outputs.\nExample: garden-alignment is a new teaching run directory.",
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
      "label": "Threads per eligible command",
      "doc": "Purpose: Set the thread count supplied to HISAT2, SAMtools where supported and fastp when trimming.\nValue: A positive whole number of threads.\nIf omitted: The native default is 2.\nConditions: The launcher passes one value throughout this run; allocate it within the available CPU budget.\nExample: 4 requests four threads.",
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
        "doc": "2"
      }
    },
    {
      "id": "rna_strandness",
      "type": [
        "null",
        {
          "type": "enum",
          "symbols": [
            "none",
            "F",
            "R",
            "FR",
            "RF"
          ]
        }
      ],
      "label": "Library strand convention",
      "doc": "Purpose: Tell HISAT2 how a read or pair relates to transcript orientation.\nValue: none omits the HISAT2 strand flag; F/R designate forward/reverse for single-end libraries; FR/RF designate the first/second mate orientations for paired libraries.\nIf omitted: The native default is none.\nConditions: Choose the actual library protocol. A single setting applies to every row. The wrapper checks this enum without testing per-row compatibility. A mixed teaching table with unstranded libraries uses none.\nExample: RF describes a known reverse/forward paired-end preparation.",
      "inputBinding": {
        "position": 6,
        "prefix": "--rna-strandness"
      },
      "taffish:cli": {
        "long": "--rna-strandness",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "none"
      }
    },
    {
      "id": "min_mapq",
      "type": "int?",
      "label": "Minimum final BAM mapping quality",
      "doc": "Purpose: Limit final BAM records to those meeting a minimum MAPQ after creating the initial alignment statistics.\nValue: A nonnegative whole-number SAM mapping quality threshold. Zero leaves the sorted BAM unfiltered.\nIf omitted: The native default is 0.\nConditions: For a positive threshold the filtered BAM replaces the original under the same name and its index is rebuilt. Flagstat, idxstats and summaries remain based on the unfiltered BAM. Keep derived temporary and final BAM paths distinct across IDs.\nExample: 20 keeps records with MAPQ at least 20 in the delivered BAM.",
      "inputBinding": {
        "position": 7,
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
      "id": "trim",
      "type": "boolean?",
      "label": "Preprocess reads with fastp",
      "doc": "Purpose: Trim the chosen reads before alignment and retain fastp QC and trimmed FASTQ files.\nValue: Presence switch without a value.\nIf omitted: The original FASTQs are aligned directly.\nConditions: Same selection for all samples; the one- or two-mate branch follows each row. Choose IDs whose derived .fastq.gz, .R1.fastq.gz and .R2.fastq.gz names remain unique.\nExample: Enable --trim for the paired-end/trim-and-retain example.",
      "inputBinding": {
        "position": 8,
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
      "id": "keep_sam",
      "type": "boolean?",
      "label": "Retain intermediate alignment SAM",
      "doc": "Purpose: Preserve a SAM for each sample after sorting and optional filtering.\nValue: Presence switch without a value.\nIf omitted: The Flow removes the per-sample SAM after the BAM steps.\nConditions: A retained SAM reflects the initial HISAT2 alignment before MAPQ filtering; allow disk space.\nExample: Enable --keep-sam to retain the SAM alongside the final BAM in the run tree.",
      "inputBinding": {
        "position": 9,
        "prefix": "--keep-sam"
      },
      "taffish:cli": {
        "long": "--keep-sam",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "disabled"
      }
    },
    {
      "id": "force",
      "type": "boolean?",
      "label": "Replace the managed output subtrees",
      "doc": "Purpose: Reuse a dedicated output location by removing this Flow’s managed items before processing.\nValue: Presence switch without a value.\nIf omitted: An existing output path is refused.\nConditions: For an existing directory, all contents of the five named subtrees 00_inputs through 04_reports and the root run.manifest.json are removed. Other top-level names remain. Sample table and index discovery occur first; later table/FASTQ or tool failures can still leave partial replacements. Keep all inputs outside those trees.\nExample: Enable --force only to reuse a dedicated disposable teaching run.",
      "inputBinding": {
        "position": 10,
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
      "label": "Alignment run directory",
      "doc": "Read BAMs, mapping summaries and MultiQC within the dedicated working-area directory.",
      "outputBinding": {
        "glob": "$(inputs.outdir)"
      }
    }
  ],
  "taffish:streams": {
    "stderr": {
      "role": "diagnostic",
      "doc": "The native wrapper reports progress, failures and the final BAM/report directories."
    }
  },
  "taffish:coverage": {
    "inputs": "partial",
    "outputs": "partial",
    "missingInputs": [
      "Native launcher --help (-h), --version (-v), --compile and -- are manual controls.",
      "@fastp-pe-step: ... @: — fastp when --trim is enabled for paired reads, after the fixed threads argument.",
      "@fastp-se-step: ... @: — fastp when --trim is enabled for single reads, after the fixed threads argument.",
      "@hisat2-align-pe-step: ... @: — HISAT2 paired reads, after its SAM output on either the stranded or default branch.",
      "@hisat2-align-se-step: ... @: — HISAT2 single reads, after its SAM output on either the stranded or default branch.",
      "@samtools-sort-step: ... @: — SAMtools sort, before the input SAM.",
      "@samtools-index-step: ... @: — initial SAMtools index, before the unfiltered BAM.",
      "@samtools-quickcheck-step: ... @: — SAMtools quickcheck, before the unfiltered BAM.",
      "@samtools-flagstat-step: ... @: — SAMtools flagstat, before the unfiltered BAM.",
      "@samtools-idxstats-step: ... @: — SAMtools idxstats, before the unfiltered BAM.",
      "@samtools-mapq-filter-step: ... @: — SAMtools view when --min-mapq is positive, before the input BAM.",
      "@samtools-mapq-index-step: ... @: — replacement SAMtools index when --min-mapq is positive, before the final BAM.",
      "@multiqc-step: ... @: — MultiQC, after its fixed --force and --quiet arguments."
    ],
    "missingOutputs": [
      "Per-sample BAM, BAI, QC and optional files are described inside the run directory; they do not have individual CWL output ports."
    ],
    "basis": "All ten native analysis parameters are bound; twelve additional per-step native argv blocks are listed as manual inputs. A string represents both a prefix and a one-prefix directory. Tissue-library layout, FASTQ side files and index completeness require the actual resources. help-v1-draft5 cannot bind arbitrary native step tokens with their original order and delimiters. Use the native launcher for the twelve blocks."
  },
  "taffish:verification": [
    {
      "kind": "documentation",
      "result": "pass",
      "scope": [
        "Compared ten analysis options, sample normalization, reference detection, sorted and filtered output identity, optional preprocessing and reports with the fixed source and help.",
        "Compared all twelve native step blocks with the help, ordinary command log templates and actual branch-specific tool argument positions in release source."
      ],
      "evidence": "https://github.com/taffish/rnaseq-alignment-flow/blob/62ae82977e8c5c35cc288adfdce9de64db419ca8/src/main.taf",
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
        "key": "named-index",
        "severity": "error",
        "doc": "For these usages, name the existing index prefix or its single-prefix directory explicitly.",
        "assert": {
          "op": "ne",
          "ref": {
            "input": "index"
          },
          "value": ""
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-alignment-flow/blob/62ae82977e8c5c35cc288adfdce9de64db419ca8/src/main.taf#L127-L145"
        ]
      },
      {
        "key": "named-output",
        "severity": "error",
        "doc": "For these usages, name the dedicated output location explicitly. An empty string does not identify an intended run directory.",
        "assert": {
          "op": "ne",
          "ref": {
            "input": "outdir"
          },
          "value": ""
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-alignment-flow/blob/62ae82977e8c5c35cc288adfdce9de64db419ca8/src/main.taf#L187-L201"
        ]
      },
      {
        "key": "output-not-root",
        "severity": "error",
        "doc": "Choose a dedicated output directory below the filesystem root.",
        "assert": {
          "op": "ne",
          "ref": {
            "input": "outdir"
          },
          "value": "/"
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-alignment-flow/blob/62ae82977e8c5c35cc288adfdce9de64db419ca8/src/main.taf#L192-L217"
        ]
      },
      {
        "key": "threads-positive",
        "severity": "error",
        "doc": "Use at least one thread.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "threads"
          },
          "value": 1
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-alignment-flow/blob/62ae82977e8c5c35cc288adfdce9de64db419ca8/src/main.taf#L174-L185"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "threads"
          }
        }
      },
      {
        "key": "mapq-nonnegative",
        "severity": "error",
        "doc": "Use a nonnegative MAPQ threshold.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "min_mapq"
          },
          "value": 0
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-alignment-flow/blob/62ae82977e8c5c35cc288adfdce9de64db419ca8/src/main.taf#L174-L185"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "min_mapq"
          }
        }
      }
    ],
    "scenarios": [
      {
        "key": "single-end",
        "level": "basic",
        "kind": "analysis",
        "label": "Align single-end RNA libraries",
        "doc": "Each sample has one read file. Use one nonempty read1 per row. Leave read2 empty or omit that column; optional library_layout is single-end. The Flow uses HISAT2 -U. Supply one prebuilt HISAT2 index and a dedicated output path. Open 04_reports/bam_files.tsv for BAM/BAI paths and 04_reports/multiqc_report.html for combined QC.",
        "context": {
          "stdin": "unused",
          "doc": "Pass the TSV and index as arguments. The native command takes no reads on stdin."
        },
        "inputs": [
          {
            "input": "samples"
          },
          {
            "input": "index"
          },
          {
            "input": "aligner"
          },
          {
            "input": "outdir"
          },
          {
            "input": "threads"
          },
          {
            "input": "rna_strandness"
          },
          {
            "input": "min_mapq"
          },
          {
            "input": "trim"
          },
          {
            "input": "keep_sam"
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
            "input": "outdir"
          }
        ],
        "rules": [],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Prepare fixtures/single-end.tsv with these tab-separated lines:\nsample_id\tread1\tlibrary_layout\nLeaf1\treads/leaf.fq.gz\tsingle-end\nPlace the named nonempty teaching FASTQ files in fixtures/reads/ and all shards of the prebuilt garden plant HISAT2 index in fixtures/garden-ref/. This directory contains exactly one matching prefix, genome. Choose a new output location.",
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
                  "location": "fixtures/single-end.tsv"
                }
              },
              {
                "ref": {
                  "input": "index"
                },
                "value": "fixtures/garden-ref/genome"
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "garden-single-end"
              }
            ]
          },
          {
            "key": "library-orientation",
            "doc": "Use the single-end teaching table from minimal, with a known forward-stranded preparation. Set a dedicated fresh output directory.",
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
                  "location": "fixtures/single-end.tsv"
                }
              },
              {
                "ref": {
                  "input": "index"
                },
                "value": "fixtures/garden-ref/genome"
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "garden-single-forward"
              },
              {
                "ref": {
                  "input": "rna_strandness"
                },
                "value": "F"
              },
              {
                "ref": {
                  "input": "threads"
                },
                "value": 4
              },
              {
                "ref": {
                  "input": "aligner"
                },
                "value": "hisat2"
              }
            ]
          }
        ],
        "results": [
          "directory",
          "bams",
          "mapping",
          "filtered",
          "multiqc",
          "trimmed",
          "sam",
          "input-record",
          "audit",
          "replacements",
          "diagnostics"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-alignment-flow/blob/62ae82977e8c5c35cc288adfdce9de64db419ca8/docs/help.md",
          "https://github.com/taffish/rnaseq-alignment-flow/blob/62ae82977e8c5c35cc288adfdce9de64db419ca8/README.md",
          "https://github.com/taffish/rnaseq-alignment-flow/blob/62ae82977e8c5c35cc288adfdce9de64db419ca8/src/main.taf#L253-L329",
          "https://github.com/taffish/rnaseq-alignment-flow/blob/62ae82977e8c5c35cc288adfdce9de64db419ca8/src/main.taf#L376-L408",
          "https://github.com/taffish/rnaseq-alignment-flow/blob/62ae82977e8c5c35cc288adfdce9de64db419ca8/testdata/samples.tsv"
        ]
      },
      {
        "key": "paired-end",
        "level": "basic",
        "kind": "analysis",
        "label": "Align paired-end RNA libraries",
        "doc": "Supply matched R1 and R2 per sample in mate order. Optional library_layout is paired-end. The Flow uses HISAT2 -1 and -2. Supply one prebuilt HISAT2 index and a dedicated output path. Open 04_reports/bam_files.tsv for BAM/BAI paths and 04_reports/multiqc_report.html for combined QC.",
        "context": {
          "stdin": "unused",
          "doc": "Pass the TSV and index as arguments. The native command takes no reads on stdin."
        },
        "inputs": [
          {
            "input": "samples"
          },
          {
            "input": "index"
          },
          {
            "input": "aligner"
          },
          {
            "input": "outdir"
          },
          {
            "input": "threads"
          },
          {
            "input": "rna_strandness"
          },
          {
            "input": "min_mapq"
          },
          {
            "input": "trim"
          },
          {
            "input": "keep_sam"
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
            "input": "outdir"
          }
        ],
        "rules": [],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Prepare fixtures/paired-end.tsv with these tab-separated lines:\nsample_id\tread1\tread2\tlibrary_layout\nPetal2\treads/petal_R1.fq.gz\treads/petal_R2.fq.gz\tpaired-end\nPlace the named nonempty teaching FASTQ files in fixtures/reads/ and all shards of the prebuilt garden plant HISAT2 index in fixtures/garden-ref/. This directory contains exactly one matching prefix, genome. Choose a new output location.",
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
                  "location": "fixtures/paired-end.tsv"
                }
              },
              {
                "ref": {
                  "input": "index"
                },
                "value": "fixtures/garden-ref"
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "garden-paired-end"
              }
            ]
          },
          {
            "key": "trim-and-retain",
            "doc": "Use the paired table and complete index from minimal for a library known to have reverse/forward mate orientation. Preprocess each pair, retain the prefilter SAM and keep final BAM records at MAPQ 20 or higher. Use a fresh output location.",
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
                  "location": "fixtures/paired-end.tsv"
                }
              },
              {
                "ref": {
                  "input": "index"
                },
                "value": "fixtures/garden-ref"
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "garden-petal-trim"
              },
              {
                "ref": {
                  "input": "rna_strandness"
                },
                "value": "RF"
              },
              {
                "ref": {
                  "input": "trim"
                },
                "value": true
              },
              {
                "ref": {
                  "input": "min_mapq"
                },
                "value": 20
              },
              {
                "ref": {
                  "input": "keep_sam"
                },
                "value": true
              }
            ]
          }
        ],
        "results": [
          "directory",
          "bams",
          "mapping",
          "filtered",
          "multiqc",
          "trimmed",
          "sam",
          "input-record",
          "audit",
          "replacements",
          "diagnostics"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-alignment-flow/blob/62ae82977e8c5c35cc288adfdce9de64db419ca8/docs/help.md",
          "https://github.com/taffish/rnaseq-alignment-flow/blob/62ae82977e8c5c35cc288adfdce9de64db419ca8/README.md",
          "https://github.com/taffish/rnaseq-alignment-flow/blob/62ae82977e8c5c35cc288adfdce9de64db419ca8/src/main.taf#L253-L329",
          "https://github.com/taffish/rnaseq-alignment-flow/blob/62ae82977e8c5c35cc288adfdce9de64db419ca8/src/main.taf#L376-L408",
          "https://github.com/taffish/rnaseq-alignment-flow/blob/62ae82977e8c5c35cc288adfdce9de64db419ca8/testdata/samples.tsv"
        ]
      },
      {
        "key": "mixed-layout",
        "level": "basic",
        "kind": "analysis",
        "label": "Align single-end and paired-end samples together",
        "doc": "Use one table when libraries of both layouts share an index and applicable options. Each row selects its own layout from read2 or a matching library_layout; a single strand convention applies to the entire command. Use none for this unstranded teaching cohort. Supply one prebuilt HISAT2 index and a dedicated output path. Open 04_reports/bam_files.tsv for BAM/BAI paths and 04_reports/multiqc_report.html for combined QC.",
        "context": {
          "stdin": "unused",
          "doc": "Pass the TSV and index as arguments. The native command takes no reads on stdin."
        },
        "inputs": [
          {
            "input": "samples"
          },
          {
            "input": "index"
          },
          {
            "input": "aligner"
          },
          {
            "input": "outdir"
          },
          {
            "input": "threads"
          },
          {
            "input": "rna_strandness"
          },
          {
            "input": "min_mapq"
          },
          {
            "input": "trim"
          },
          {
            "input": "keep_sam"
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
            "input": "outdir"
          }
        ],
        "rules": [],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Prepare fixtures/mixed-layout.tsv with these tab-separated lines:\nsample_id\tread1\tread2\tcondition\nLeaf1\treads/leaf.fq.gz\t\tlight\nPetal2\treads/petal_R1.fq.gz\treads/petal_R2.fq.gz\tshade\nPlace the named nonempty teaching FASTQ files in fixtures/reads/ and all shards of the prebuilt garden plant HISAT2 index in fixtures/garden-ref/. This directory contains exactly one matching prefix, genome. Choose a new output location.",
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
                  "location": "fixtures/mixed-layout.tsv"
                }
              },
              {
                "ref": {
                  "input": "index"
                },
                "value": "fixtures/garden-ref/genome"
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "garden-mixed-layout"
              }
            ]
          },
          {
            "key": "refresh-teaching-run",
            "doc": "Use the mixed unstranded table and index from minimal, kept outside the dedicated garden-repeat output. Rebuild its prior managed outputs. The two ordinary IDs give distinct trimmed file paths.",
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
                  "location": "fixtures/mixed-layout.tsv"
                }
              },
              {
                "ref": {
                  "input": "index"
                },
                "value": "fixtures/garden-ref/genome"
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "garden-repeat"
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
              },
              {
                "ref": {
                  "input": "rna_strandness"
                },
                "value": "none"
              }
            ]
          }
        ],
        "results": [
          "directory",
          "bams",
          "mapping",
          "filtered",
          "multiqc",
          "trimmed",
          "sam",
          "input-record",
          "audit",
          "replacements",
          "diagnostics"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-alignment-flow/blob/62ae82977e8c5c35cc288adfdce9de64db419ca8/docs/help.md",
          "https://github.com/taffish/rnaseq-alignment-flow/blob/62ae82977e8c5c35cc288adfdce9de64db419ca8/README.md",
          "https://github.com/taffish/rnaseq-alignment-flow/blob/62ae82977e8c5c35cc288adfdce9de64db419ca8/src/main.taf#L253-L329",
          "https://github.com/taffish/rnaseq-alignment-flow/blob/62ae82977e8c5c35cc288adfdce9de64db419ca8/src/main.taf#L376-L408",
          "https://github.com/taffish/rnaseq-alignment-flow/blob/62ae82977e8c5c35cc288adfdce9de64db419ca8/testdata/samples.tsv"
        ]
      }
    ],
    "results": [
      {
        "key": "directory",
        "label": "Open the alignment run directory",
        "doc": "All managed results are rooted under --outdir. An interrupted or failed run can leave partial files. Use a relative working-area output for the declared CWL directory port.",
        "kind": "directory",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-alignment-flow/blob/62ae82977e8c5c35cc288adfdce9de64db419ca8/src/main.taf#L192-L227"
        ],
        "output": "run_directory"
      },
      {
        "key": "bams",
        "label": "Use the coordinate-sorted BAM and index",
        "doc": "Each sample has 03_results/bam/<sample_id>.sorted.bam and its .sorted.bam.bai. 04_reports/bam_files.tsv lists sample_id, bam and bai for downstream tools. Native table entries point to the run paths; moving the tree does not rewrite them.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-alignment-flow/blob/62ae82977e8c5c35cc288adfdce9de64db419ca8/src/main.taf#L417-L478"
        ]
      },
      {
        "key": "mapping",
        "label": "Read alignment statistics",
        "doc": "03_results/alignment_summary.tsv links each sample’s BAM, BAI, HISAT2 summary and flagstat and records layout, trim status and total/mapped read-record statistics. 03_results/aligner_logs/ contains <id>.hisat2.summary.txt, <id>.flagstat.txt and <id>.idxstats.tsv. The stats describe the unfiltered alignment, including when the listed BAM has since been filtered.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-alignment-flow/blob/62ae82977e8c5c35cc288adfdce9de64db419ca8/src/main.taf#L409-L481"
        ]
      },
      {
        "key": "filtered",
        "label": "Find MAPQ-filtered alignments at the canonical paths",
        "doc": "With a positive --min-mapq, SAMtools writes a temporary <id>.mapq<N>.sorted.bam, moves it onto <id>.sorted.bam and rebuilds <id>.sorted.bam.bai. There is no permanent second MAPQ-named BAM. Cross-check totals in the unfiltered statistics accordingly.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-alignment-flow/blob/62ae82977e8c5c35cc288adfdce9de64db419ca8/src/main.taf#L453-L478"
        ],
        "when": {
          "op": "all",
          "args": [
            {
              "op": "defined",
              "ref": {
                "input": "min_mapq"
              }
            },
            {
              "op": "gt",
              "ref": {
                "input": "min_mapq"
              },
              "value": 0
            }
          ]
        }
      },
      {
        "key": "multiqc",
        "label": "Open the combined alignment QC report",
        "doc": "After alignment the Flow runs MultiQC and checks that 04_reports/multiqc_report.html is nonempty. This report is produced with or without fastp. The exact companion data files depend on MultiQC; preserve the run tree.",
        "kind": "file",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-alignment-flow/blob/62ae82977e8c5c35cc288adfdce9de64db419ca8/src/main.taf#L490-L502"
        ]
      },
      {
        "key": "trimmed",
        "label": "Locate trimmed FASTQ and fastp QC",
        "doc": "With --trim, 02_intermediate/trimmed/ retains <id>.fastq.gz for a single-end sample or <id>.R1.fastq.gz and <id>.R2.fastq.gz for a paired sample. 03_results/fastp/ contains <id>.fastp.html and <id>.fastp.json for each sample. Without trimming the Flow creates the directories but writes no fastp or trimmed FASTQ outputs.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-alignment-flow/blob/62ae82977e8c5c35cc288adfdce9de64db419ca8/src/main.taf#L338-L369"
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
        "key": "sam",
        "label": "Inspect retained intermediate SAMs",
        "doc": "02_intermediate/sam/<id>.sam contains the alignment sent to SAMtools sort. It precedes any positive --min-mapq filtering and is removed by default.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-alignment-flow/blob/62ae82977e8c5c35cc288adfdce9de64db419ca8/src/main.taf#L453-L469"
        ],
        "when": {
          "op": "eq",
          "ref": {
            "input": "keep_sam"
          },
          "value": true
        }
      },
      {
        "key": "input-record",
        "label": "Trace the working input files",
        "doc": "00_inputs/samples.tsv records the five normalized columns sample_id, read1, read2, layout, condition. Absent read2 or condition uses a dot. 02_intermediate/alignment_inputs.tsv identifies the reads used after the optional fastp step. These tables contain path references; they do not copy the input FASTQ files or HISAT2 shards.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-alignment-flow/blob/62ae82977e8c5c35cc288adfdce9de64db419ca8/src/main.taf#L253-L369"
        ]
      },
      {
        "key": "audit",
        "label": "Review summary, commands and provenance",
        "doc": "04_reports/flow_summary.tsv and run.manifest.json record counts computed from unfiltered flagstat and the selected threshold. 04_reports/commands.sh, versions.tsv and methods.txt document the dependency calls. 01_logs/flow.log and 01_logs/steps/ contain timestamped progress and the five step logs. Read invoked paths in their original run context. Stage commands include the native block arguments for the branches that run. The manifest lists ordinary parameters without a separate set of raw block values.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-alignment-flow/blob/62ae82977e8c5c35cc288adfdce9de64db419ca8/src/main.taf#L504-L572"
        ]
      },
      {
        "key": "replacements",
        "label": "Account for files replaced in a reused directory",
        "doc": "When reusing an existing outdir with --force, the Flow removes 00_inputs/, 01_logs/, 02_intermediate/, 03_results/, 04_reports/ and run.manifest.json before rebuilding. This includes unrelated files inside those named subtrees.",
        "kind": "side-effect",
        "quantity": "unknown",
        "evidence": [
          "https://github.com/taffish/rnaseq-alignment-flow/blob/62ae82977e8c5c35cc288adfdce9de64db419ca8/src/main.taf#L192-L217"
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
        "key": "diagnostics",
        "label": "Read progress and completion messages",
        "doc": "The Flow writes progress and failures to stderr, and records messages in flow.log once initialized. On success the final two stderr messages point to the BAM directory and reports directory. Step command output goes into logs; no analysis data stream is promised on stdout.",
        "kind": "stderr",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-alignment-flow/blob/62ae82977e8c5c35cc288adfdce9de64db419ca8/src/main.taf#L45-L60",
          "https://github.com/taffish/rnaseq-alignment-flow/blob/62ae82977e8c5c35cc288adfdce9de64db419ca8/src/main.taf#L574-L575"
        ]
      }
    ],
    "coverage": {
      "rules": "partial",
      "scenarios": "complete",
      "results": "partial",
      "bindings": "partial",
      "basis": "The three usages describe the actual layout choices within a table. The outer CLI has no separate switch selecting layout. The example usages require explicit nonempty index and destination strings; the shell can resolve an empty path relative to its current directory. Type/enum, numeric limits and literal root output are checked statically; file contents, layout compatibility, derived-name conflicts, existing outputs, launch paths and index shards require the actual environment. The ten ordinary arguments are structured. Native passthrough is documented for manual use; enabling a block does not select the corresponding branch."
    }
  }
}
