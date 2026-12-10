{
  "cwlVersion": "v1.2",
  "$namespaces": {
    "taffish": "https://taffish.com/ns/cwl#"
  },
  "taffish:profile": "help-v1-draft5",
  "taffish:app": {
    "name": "rnaseq-denovo-assembly-flow",
    "command": "taf-rnaseq-denovo-assembly-flow",
    "version": "0.2.0-r1",
    "repository": "https://github.com/taffish/rnaseq-denovo-assembly-flow"
  },
  "taffish:revision": 2,
  "taffish:status": "ready",
  "taffish:entryCoverage": "complete",
  "taffish:entryBasis": "One public Flow launcher with one sample-table input. The fixed help, package and source define no subcommands.",
  "taffish:baseLanguage": "en",
  "class": "CommandLineTool",
  "id": "#main",
  "baseCommand": [
    "taf-rnaseq-denovo-assembly-flow"
  ],
  "label": "Assemble eukaryotic RNA-seq libraries from a sample table",
  "doc": "Give a homogeneous single-end or paired-end sample table and a dedicated output directory. Choose the offline completeness use when a matching local BUSCO dataset is available. Take the filtered transcript FASTA downstream. Open the raw per-sample read and transcript-length tables for the meaning of each count. Use the native launcher for help, version or --compile. The ten optional native argument blocks are available on the CLI. Use the exact @step-name: opener, enter native tokens in order and close with @: before the next Flow option. Unknown block names may contribute nothing, and an open block may absorb a later option. Inspect --compile for the selected branch.\n\nTo pass extra arguments on the native Flow command line, add @NAME: followed by the child arguments and close the block with @:. Use the matching package version and command below for option help. The Flow supplies its own inputs, outputs and step settings. These slots are manual and have no typed CWL input. Omitting a block passes no extra arguments for that slot. A block takes effect only when its step runs.\n@fastqc-pe-step: → fastqc 0.12.1-r1 / fastqc\n@fastqc-se-step: → fastqc 0.12.1-r1 / fastqc\n@fastp-pe-step: → fastp 1.3.3-r3 / fastp\n@fastp-se-step: → fastp 1.3.3-r3 / fastp\n@trinity-assembly-step: → trinity 2.15.2-r2 / Trinity\n@rnaspades-assembly-step: → spades 4.2.0-r1 / rnaspades.py\n@seqkit-filter-step: → seqkit 2.13.0-r2 / seqkit seq\n@seqkit-stats-step: → seqkit 2.13.0-r2 / seqkit stats\n@busco-step: → busco 6.0.0-r2 / busco\n@multiqc-step: → multiqc 1.35-r2 / multiqc",
  "inputs": [
    {
      "id": "samples",
      "type": "File",
      "label": "FASTQ sample table",
      "doc": "Purpose: Choose the libraries to assemble together from one tab-separated table.\nValue: Use an LF-terminated header and at least one data row. Required exact columns are sample_id and read1. Optional read2, library_layout and condition describe the mate, layout and provenance. Use all single-end rows or all paired-end rows. Read paths resolve relative to the table directory. Keep the table and its reads visible together when staging a CWL File.\nIf omitted: Required for all three uses. The Flow reads files by name and does not consume stdin.\nConditions: Use nonempty four-line FASTQ records (plain or .gz) and distinct, ordered mate files with equal record counts. Leave read2 empty for single-end rows. An input dot is a literal path. If specified, library_layout must be single-end or paired-end and agree with read2. IDs must be unique and match [A-Za-z0-9_.-]+. Choose ordinary IDs such as Leaf1, avoiding . and .. because they also name directories. Avoid commas in read paths because the assembler receives comma-joined lists. Use distinguishable mate basenames for FastQC in a shared sample directory.\nExample: Use fixtures/single.tsv or fixtures/paired.tsv prepared as in the corresponding complete example.",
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
      "id": "outdir",
      "type": "string",
      "label": "Dedicated output directory",
      "doc": "Purpose: Choose where to write the transcript assemblies, quality summaries and run records.\nValue: Name a new, writable directory, relative to the launch directory or absolute for the native launcher. Use a simple relative child for the CWL output glob.\nIf omitted: Required for every use. There is no default destination.\nConditions: Keep all input reads and reference resources outside the managed output tree. Choose a separate child for each run. The native flow compares path strings for root and the current directory. Existing targets require force, and all files inside its managed subtrees may then be removed before table validation.\nExample: leaf-pe-assembly creates a new directory for a paired-end run.",
      "inputBinding": {
        "position": 2,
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
      "label": "Worker threads",
      "doc": "Purpose: Set the CPU count passed to FastQC, fastp, the selected assembler and enabled BUSCO steps.\nValue: One positive whole number of threads.\nIf omitted: The native parser supplies 2.\nConditions: Allocate the threads available for this run. The MultiQC invocation in this release does not include a thread option.\nExample: 4 requests four threads.",
      "inputBinding": {
        "position": 3,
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
      "id": "assembler",
      "type": [
        "null",
        {
          "type": "enum",
          "symbols": [
            "trinity",
            "rnaspades"
          ]
        }
      ],
      "label": "Assembly program",
      "doc": "Purpose: Select the program that produces the initial transcript FASTA.\nValue: trinity selects the default assembly route. rnaspades invokes rnaspades.py through the packaged SPAdes launcher.\nIf omitted: The native default is trinity.\nConditions: Both accept a homogeneous library layout. The alternative route receives one comma-joined argument per read list. The rnaSPAdes examples here use one sample. Strand orientation and disabling normalization are forwarded only to Trinity.\nExample: Select rnaspades for the one-sample paired example.",
      "inputBinding": {
        "position": 4,
        "prefix": "--assembler"
      },
      "taffish:cli": {
        "long": "--assembler",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "trinity"
      }
    },
    {
      "id": "max_memory",
      "type": "string?",
      "label": "Assembler memory budget",
      "doc": "Purpose: Set the memory argument for the selected assembler.\nValue: Use a positive whole quantity such as 4G. Trinity receives the text verbatim. For rnaSPAdes a trailing G/g is stripped, M/m is converted to rounded-up integer GB (1024 MB units), or a bare positive integer is used as GB.\nIf omitted: The native default is 4G.\nConditions: Use syntax supported by the selected assembler and a budget available locally. The rnaSPAdes branch checks that the converted amount is a positive integer.\nExample: 4G supplies four GB in the one-sample rnaSPAdes example.",
      "inputBinding": {
        "position": 5,
        "prefix": "--max-memory"
      },
      "taffish:cli": {
        "long": "--max-memory",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "4G"
      }
    },
    {
      "id": "min_contig_len",
      "type": "int?",
      "label": "Minimum transcript length",
      "doc": "Purpose: Select the shortest length retained in the filtered transcript FASTA.\nValue: A positive whole number of nucleotides. Trinity also receives the value as its assembly minimum. rnaSPAdes is filtered after assembly.\nIf omitted: The native default is 200 nucleotides.\nConditions: Trinity requires at least 100. The filtered FASTA must still contain output for the run to finish. The raw FASTA can already reflect the Trinity minimum.\nExample: 100 is the lower Trinity bound used by the tagged teaching smoke.",
      "inputBinding": {
        "position": 6,
        "prefix": "--min-contig-len"
      },
      "taffish:cli": {
        "long": "--min-contig-len",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "200"
      }
    },
    {
      "id": "ss_lib_type",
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
      "label": "Library orientation for Trinity",
      "doc": "Purpose: Pass the known strand orientation of the preparation to Trinity.\nValue: none leaves strand orientation unspecified. F or R denotes forward or reverse single-end reads. FR or RF denotes first- and second-mate orientations in that order.\nIf omitted: The native default is none.\nConditions: Choose the value from the actual library record. The Flow validates these five spellings but does not check that the orientation matches the table. The rnaSPAdes branch ignores this value.\nExample: FR describes a known forward/reverse paired library.",
      "inputBinding": {
        "position": 7,
        "prefix": "--ss-lib-type"
      },
      "taffish:cli": {
        "long": "--ss-lib-type",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "none"
      }
    },
    {
      "id": "busco_lineage",
      "type": "Directory?",
      "label": "Local BUSCO lineage directory",
      "doc": "Purpose: Add an offline completeness check of the filtered transcripts.\nValue: Supply a complete local BUSCO lineage dataset, resolved against the launch directory if relative. Keep the dataset and its parent accessible to the dependency.\nIf omitted: The Flow skips BUSCO and writes a skipped row and reason to the BUSCO status table.\nConditions: Choose a lineage applicable to this eukaryotic sample and compatible with the pinned BUSCO. The wrapper tests path existence, runs with --offline and derives its download path from the parent. An empty directory or a dataset name alone does not provide the resource.\nExample: Use fixtures/plant-lineage for an already prepared, compatible plant lineage.",
      "inputBinding": {
        "position": 8,
        "prefix": "--busco-lineage"
      },
      "taffish:cli": {
        "long": "--busco-lineage",
        "origin": "local"
      },
      "taffish:inputRole": "directory-path"
    },
    {
      "id": "trim",
      "type": "boolean?",
      "label": "Clean input reads with fastp",
      "doc": "Purpose: Run per-sample read preprocessing before counts and assembly.\nValue: An enabled switch takes no additional token.\nIf omitted: The Flow passes the original reads to the assembler.\nConditions: When enabled, per-sample reports are written under 03_results/fastp and cleaned FASTQs under 02_intermediate/trimmed. read_support.tsv then describes those cleaned reads.\nExample: Enable --trim in the paired-end preprocessing example.",
      "inputBinding": {
        "position": 9,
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
      "label": "Skip raw-read FastQC",
      "doc": "Purpose: Suppress the per-sample FastQC checks of the original reads.\nValue: An enabled switch takes no additional token.\nIf omitted: The Flow runs raw FastQC before optional trimming.\nConditions: Skipping FastQC leaves a skip message in 01_logs/steps/02_fastqc.log. The later MultiQC step remains on the run path.\nExample: Enable --skip-fastqc when raw-read QC is already available.",
      "inputBinding": {
        "position": 10,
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
      "id": "no_normalize",
      "type": "boolean?",
      "label": "Disable Trinity read normalization",
      "doc": "Purpose: Request --no_normalize_reads when generating the Trinity command.\nValue: An enabled switch takes no additional token.\nIf omitted: The Flow omits the Trinity override.\nConditions: This switch affects only the Trinity command. The rnaSPAdes command has no matching argument.\nExample: Enable --no-normalize for the fixed small teaching fixture.",
      "inputBinding": {
        "position": 11,
        "prefix": "--no-normalize"
      },
      "taffish:cli": {
        "long": "--no-normalize",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "disabled"
      }
    },
    {
      "id": "force",
      "type": "boolean?",
      "label": "Replace a previous run",
      "doc": "Purpose: Allow the Flow to reuse a dedicated, previously created output directory.\nValue: An enabled switch takes no additional token.\nIf omitted: An existing destination is refused.\nConditions: Inside an existing directory the Flow removes 00_inputs, 01_logs, 02_intermediate, 03_results, 04_reports and run.manifest.json, including unrelated files placed in those subdirectories. It performs replacement before reading all table contents. Verify the location and keep original inputs outside it.\nExample: Enable --force only for an intentionally disposable prior leaf-assembly-refresh run.",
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
      "label": "Complete assembly run",
      "doc": "The --outdir directory under the CWL working area.",
      "outputBinding": {
        "glob": "$(inputs.outdir)"
      }
    }
  ],
  "taffish:streams": {
    "stderr": {
      "role": "diagnostic",
      "doc": "Progress, file locations and errors. Step logs and the table reader keep more detailed diagnostics."
    }
  },
  "taffish:coverage": {
    "inputs": "partial",
    "outputs": "partial",
    "missingInputs": [
      "Use native launcher controls -h/--help, -v/--version, --compile and -- manually.",
      "@fastqc-pe-step: ... @: passes native tokens to raw FastQC for paired reads after --quiet and before the two files, when raw QC is enabled.",
      "@fastqc-se-step: ... @: passes native tokens to raw FastQC for single-end reads after --quiet and before the file, when raw QC is enabled.",
      "@fastp-pe-step: ... @: passes native tokens to the paired fastp command after its fixed options when trimming paired reads.",
      "@fastp-se-step: ... @: passes native tokens to the single-end fastp command after its fixed options when trimming single-end reads.",
      "@trinity-assembly-step: ... @: passes native tokens to the chosen Trinity command after --no_version_check and before the layout options, through the generated script.",
      "@rnaspades-assembly-step: ... @: passes native tokens to the chosen rnaSPAdes command immediately following rnaspades.py and before fixed resource options, through the generated script.",
      "@seqkit-filter-step: ... @: passes native tokens to SeqKit seq after the fixed minimum length and before the raw transcript FASTA.",
      "@seqkit-stats-step: ... @: passes native tokens to SeqKit stats after -a -T and before its two FASTAs.",
      "@busco-step: ... @: passes native tokens to the optional offline BUSCO command before its fixed input, only when a lineage is supplied.",
      "@multiqc-step: ... @: passes native tokens to MultiQC after its fixed report and quiet options."
    ],
    "missingOutputs": [
      "Per-sample, optional and summary files remain inside run_directory."
    ],
    "basis": "All twelve ordinary options have bindings. The form does not stage referenced FASTQs from the table or validate their layout. The ten ordered manual blocks and their delimiters are documented as native usage."
  },
  "taffish:verification": [
    {
      "kind": "documentation",
      "result": "pass",
      "scope": [
        "Compared the fixed help and implementation for library layout, relative paths, per-program argument routing, counts and result paths.",
        "Compared all ten declared manual blocks with the named command sites, generated scripts and log construction in this release."
      ],
      "evidence": "https://github.com/taffish/rnaseq-denovo-assembly-flow/blob/ba167e98aeaad5548095bd2214c63224e9d33cbb/src/main.taf",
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
        "doc": "Choose a separate output directory for this use.",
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
          "https://github.com/taffish/rnaseq-denovo-assembly-flow/blob/ba167e98aeaad5548095bd2214c63224e9d33cbb/src/main.taf#L240-L257"
        ]
      },
      {
        "key": "positive-threads",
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
          "https://github.com/taffish/rnaseq-denovo-assembly-flow/blob/ba167e98aeaad5548095bd2214c63224e9d33cbb/src/main.taf#L217"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "threads"
          }
        }
      },
      {
        "key": "positive-length",
        "severity": "error",
        "doc": "Use a positive whole minimum length.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "min_contig_len"
          },
          "value": 1
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-assembly-flow/blob/ba167e98aeaad5548095bd2214c63224e9d33cbb/src/main.taf#L218-L221"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "min_contig_len"
          }
        }
      },
      {
        "key": "trinity-length",
        "severity": "error",
        "doc": "For Trinity select a minimum length of at least 100 nucleotides.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "min_contig_len"
          },
          "value": 100
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-assembly-flow/blob/ba167e98aeaad5548095bd2214c63224e9d33cbb/src/main.taf#L218-L221"
        ],
        "when": {
          "op": "all",
          "args": [
            {
              "op": "defined",
              "ref": {
                "input": "min_contig_len"
              }
            },
            {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "assembler"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "assembler"
                  },
                  "value": "trinity"
                }
              ]
            }
          ]
        }
      }
    ],
    "scenarios": [
      {
        "key": "single-end",
        "label": "Assemble a table of single-end libraries",
        "doc": "Choose this use for single-end libraries without a completeness dataset. Pass the table and a dedicated destination. No genome or annotation is required. A literal dot in read2 is interpreted as a path. Split mixed-layout collections before starting.",
        "level": "basic",
        "kind": "analysis",
        "context": {
          "stdin": "unused",
          "doc": "Supply named files and keep table-relative reads visible."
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
            "input": "assembler"
          },
          {
            "input": "max_memory"
          },
          {
            "input": "min_contig_len"
          },
          {
            "input": "ss_lib_type"
          },
          {
            "input": "busco_lineage"
          },
          {
            "input": "trim"
          },
          {
            "input": "skip_fastqc"
          },
          {
            "input": "no_normalize"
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
            "input": "outdir"
          }
        ],
        "rules": [
          {
            "key": "without-lineage",
            "severity": "error",
            "doc": "Choose the offline completeness use when supplying a local lineage.",
            "assert": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "busco_lineage"
                }
              }
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-denovo-assembly-flow/blob/ba167e98aeaad5548095bd2214c63224e9d33cbb/src/main.taf#L244-L250"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Make fixtures/single.tsv with LF and a tabbed header sample_id, read1, condition. The fixed release testdata/samples.tsv and its testdata/reads directory can be copied side by side as fixtures/single.tsv and fixtures/reads/. Keep both packaged S1.fq and S2.fq. For your own table give a nonempty read1 in every row and leave read2 absent or empty. Use the fixed small single-end input with the explicit 100-nt limit and disabled normalization. The packaged smoke also uses 100 nt and demonstrates a native Trinity argument block.",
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
                  "input": "outdir"
                },
                "value": "leaf-se-assembly"
              },
              {
                "ref": {
                  "input": "threads"
                },
                "value": 1
              },
              {
                "ref": {
                  "input": "max_memory"
                },
                "value": "1G"
              },
              {
                "ref": {
                  "input": "min_contig_len"
                },
                "value": 100
              },
              {
                "ref": {
                  "input": "no_normalize"
                },
                "value": true
              }
            ]
          },
          {
            "key": "refresh",
            "doc": "Use the released table and files from minimal and an intentionally disposable leaf-assembly-refresh directory. Reuse existing raw QC, and replace the managed output files.",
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
                  "input": "outdir"
                },
                "value": "leaf-assembly-refresh"
              },
              {
                "ref": {
                  "input": "assembler"
                },
                "value": "trinity"
              },
              {
                "ref": {
                  "input": "min_contig_len"
                },
                "value": 100
              },
              {
                "ref": {
                  "input": "no_normalize"
                },
                "value": true
              },
              {
                "ref": {
                  "input": "skip_fastqc"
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
          "tree",
          "transcripts",
          "lengths",
          "read-records",
          "raw-qc",
          "clean-qc",
          "busco-status",
          "reports",
          "messages",
          "replacement"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-assembly-flow/blob/ba167e98aeaad5548095bd2214c63224e9d33cbb/docs/help.md",
          "https://github.com/taffish/rnaseq-denovo-assembly-flow/blob/ba167e98aeaad5548095bd2214c63224e9d33cbb/src/main.taf#L328-L417",
          "https://github.com/taffish/rnaseq-denovo-assembly-flow/blob/ba167e98aeaad5548095bd2214c63224e9d33cbb/README.md"
        ]
      },
      {
        "key": "paired-end",
        "label": "Assemble a table of paired-end libraries",
        "doc": "Choose this use when every row supplies both mates and no BUSCO lineage is available. The two FASTQ files in each row must describe the same paired library in matching order. Choose Trinity or the alternative assembler. Inspect the two mate counts and total_read_records in the per-sample table.",
        "level": "basic",
        "kind": "analysis",
        "context": {
          "stdin": "unused",
          "doc": "Supply named files and keep table-relative reads visible."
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
            "input": "assembler"
          },
          {
            "input": "max_memory"
          },
          {
            "input": "min_contig_len"
          },
          {
            "input": "ss_lib_type"
          },
          {
            "input": "busco_lineage"
          },
          {
            "input": "trim"
          },
          {
            "input": "skip_fastqc"
          },
          {
            "input": "no_normalize"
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
            "input": "outdir"
          }
        ],
        "rules": [
          {
            "key": "without-lineage",
            "severity": "error",
            "doc": "Choose the offline completeness use when supplying a local lineage.",
            "assert": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "busco_lineage"
                }
              }
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-denovo-assembly-flow/blob/ba167e98aeaad5548095bd2214c63224e9d33cbb/src/main.taf#L244-L250"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Prepare fixtures/paired.tsv with LF and the following tab-separated lines:\nsample_id\tread1\tread2\tlibrary_layout\nLeafPair\treads/leaf_R1.fq\treads/leaf_R2.fq\tpaired-end\nSupply actual matching four-line FASTQs with equal record counts, distinct basenames and sufficient input for the chosen assembler. These names are relative to fixtures/. Use a fresh destination. The native assembler defaults to Trinity.",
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
                  "input": "outdir"
                },
                "value": "leaf-pe-assembly"
              }
            ]
          },
          {
            "key": "alternative",
            "doc": "Prepare fixtures/paired.tsv with LF and the following tab-separated lines:\nsample_id\tread1\tread2\tlibrary_layout\nLeafPair\treads/leaf_R1.fq\treads/leaf_R2.fq\tpaired-end\nSupply actual matching four-line FASTQs with equal record counts, distinct basenames and sufficient input for the chosen assembler. These names are relative to fixtures/. Use this one sample with the rnaSPAdes route and fastp preprocessing. Inspect the cleaned read paths before interpreting the record counts.",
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
                  "input": "outdir"
                },
                "value": "leaf-pe-alternative"
              },
              {
                "ref": {
                  "input": "assembler"
                },
                "value": "rnaspades"
              },
              {
                "ref": {
                  "input": "threads"
                },
                "value": 4
              },
              {
                "ref": {
                  "input": "max_memory"
                },
                "value": "4G"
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
          "transcripts",
          "lengths",
          "read-records",
          "raw-qc",
          "clean-qc",
          "busco-status",
          "reports",
          "messages",
          "replacement"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-assembly-flow/blob/ba167e98aeaad5548095bd2214c63224e9d33cbb/docs/help.md",
          "https://github.com/taffish/rnaseq-denovo-assembly-flow/blob/ba167e98aeaad5548095bd2214c63224e9d33cbb/src/main.taf#L503-L533",
          "https://github.com/taffish/rnaseq-denovo-assembly-flow/blob/ba167e98aeaad5548095bd2214c63224e9d33cbb/README.md"
        ]
      },
      {
        "key": "offline-completeness",
        "label": "Check an assembly with a local BUSCO lineage",
        "doc": "Choose this use for one homogeneous single- or paired-end table and an already prepared lineage. Supply the same assembly inputs plus the complete, accessible offline lineage directory. Follow the status table to the original short summary to read completeness.",
        "level": "basic",
        "kind": "analysis",
        "context": {
          "stdin": "unused",
          "doc": "Supply named files and keep table-relative reads visible."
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
            "input": "assembler"
          },
          {
            "input": "max_memory"
          },
          {
            "input": "min_contig_len"
          },
          {
            "input": "ss_lib_type"
          },
          {
            "input": "busco_lineage"
          },
          {
            "input": "trim"
          },
          {
            "input": "skip_fastqc"
          },
          {
            "input": "no_normalize"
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
            "input": "outdir"
          },
          {
            "input": "busco_lineage"
          }
        ],
        "rules": [
          {
            "key": "with-lineage",
            "severity": "error",
            "doc": "Supply the local lineage directory for the completeness use.",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "busco_lineage"
              }
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-denovo-assembly-flow/blob/ba167e98aeaad5548095bd2214c63224e9d33cbb/src/main.taf#L244-L250"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Prepare fixtures/paired.tsv with LF and the following tab-separated lines:\nsample_id\tread1\tread2\tlibrary_layout\nLeafPair\treads/leaf_R1.fq\treads/leaf_R2.fq\tpaired-end\nSupply actual matching four-line FASTQs with equal record counts, distinct basenames and sufficient input for the chosen assembler. These names are relative to fixtures/. Place the matching complete plant BUSCO dataset at fixtures/plant-lineage. Use a fresh destination and read busco_summary.tsv for the source report path.",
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
                  "input": "outdir"
                },
                "value": "leaf-busco"
              },
              {
                "ref": {
                  "input": "busco_lineage"
                },
                "value": {
                  "class": "Directory",
                  "location": "fixtures/plant-lineage"
                }
              }
            ]
          },
          {
            "key": "stranded",
            "doc": "Prepare fixtures/paired.tsv with LF and the following tab-separated lines:\nsample_id\tread1\tread2\tlibrary_layout\nLeafPair\treads/leaf_R1.fq\treads/leaf_R2.fq\tpaired-end\nSupply actual matching four-line FASTQs with equal record counts, distinct basenames and sufficient input for the chosen assembler. These names are relative to fixtures/. Use a library known independently to be forward/reverse, select Trinity, and keep the complete plant lineage at fixtures/plant-lineage. Verify the sample preparation before selecting its orientation.",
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
                  "input": "outdir"
                },
                "value": "leaf-busco-stranded"
              },
              {
                "ref": {
                  "input": "busco_lineage"
                },
                "value": {
                  "class": "Directory",
                  "location": "fixtures/plant-lineage"
                }
              },
              {
                "ref": {
                  "input": "assembler"
                },
                "value": "trinity"
              },
              {
                "ref": {
                  "input": "ss_lib_type"
                },
                "value": "FR"
              }
            ]
          }
        ],
        "results": [
          "tree",
          "transcripts",
          "lengths",
          "read-records",
          "raw-qc",
          "clean-qc",
          "busco-status",
          "reports",
          "messages",
          "replacement"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-assembly-flow/blob/ba167e98aeaad5548095bd2214c63224e9d33cbb/docs/help.md",
          "https://github.com/taffish/rnaseq-denovo-assembly-flow/blob/ba167e98aeaad5548095bd2214c63224e9d33cbb/src/main.taf#L670-L704",
          "https://github.com/taffish/rnaseq-denovo-assembly-flow/blob/ba167e98aeaad5548095bd2214c63224e9d33cbb/README.md"
        ]
      }
    ],
    "results": [
      {
        "key": "tree",
        "label": "Collect the run directory",
        "doc": "Collect the directory named by --outdir. It contains 00_inputs, 01_logs, 02_intermediate, 03_results, 04_reports and run.manifest.json. An interrupted run may leave a partial tree.",
        "kind": "directory",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-assembly-flow/blob/ba167e98aeaad5548095bd2214c63224e9d33cbb/src/main.taf#L261-L301"
        ],
        "output": "run_directory"
      },
      {
        "key": "transcripts",
        "label": "Find the two transcript FASTAs",
        "doc": "Open 03_results/transcripts/assembled_transcripts.fa for the selected assembler output and assembled_transcripts.filtered.fa for the final length-filtered FASTA. The latter is the input for downstream de novo expression and annotation. Its records are assembled features, not reference gene assignments.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-assembly-flow/blob/ba167e98aeaad5548095bd2214c63224e9d33cbb/src/main.taf#L640-L653"
        ]
      },
      {
        "key": "lengths",
        "label": "Read transcript counts and lengths",
        "doc": "03_results/assembly_qc/assembly_stats.tsv has columns set, metric and value. Select filtered and transcript_count for the retained count or filtered and n50 for N50 in nucleotides. seqkit_stats.tsv provides a separate raw/filtered table. In 04_reports/assembly_summary.tsv filtered_transcripts is a FASTA path; in 04_reports/flow_summary.tsv it is the count. Neither is a count of annotated genes.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-assembly-flow/blob/ba167e98aeaad5548095bd2214c63224e9d33cbb/src/main.taf#L650-L663",
          "https://github.com/taffish/rnaseq-denovo-assembly-flow/blob/ba167e98aeaad5548095bd2214c63224e9d33cbb/src/main.taf#L724-L755"
        ]
      },
      {
        "key": "read-records",
        "label": "Check what was counted per sample",
        "doc": "03_results/assembly_qc/read_support.tsv lists the read1_reads and read2_reads actually presented for assembly after optional trimming. total_read_records adds both ends. A paired sample with 10 reads on each side contributes 20 records or 10 pairs. These counts measure input records, not alignments or support for an individual transcript. Paths and trim status are in 02_intermediate/assembly_inputs.tsv.",
        "kind": "file",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-assembly-flow/blob/ba167e98aeaad5548095bd2214c63224e9d33cbb/src/main.taf#L503-L533"
        ]
      },
      {
        "key": "raw-qc",
        "label": "Locate raw FastQC reports",
        "doc": "When raw QC is enabled, 03_results/fastqc/<sample_id>/ holds the reports. The paired inputs share the same sample directory. Step messages go to 01_logs/steps/02_fastqc.<sample_id>.log.",
        "kind": "file",
        "quantity": "zero-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-assembly-flow/blob/ba167e98aeaad5548095bd2214c63224e9d33cbb/src/main.taf#L425-L461"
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
        "key": "clean-qc",
        "label": "Inspect cleaned-read reports",
        "doc": "With --trim, open 03_results/fastp/<sample_id>.fastp.html or .fastp.json. The cleaned FASTQs are under 02_intermediate/trimmed and the selected read paths are listed in assembly_inputs.tsv.",
        "kind": "file",
        "quantity": "zero-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-assembly-flow/blob/ba167e98aeaad5548095bd2214c63224e9d33cbb/src/main.taf#L464-L495"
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
        "key": "busco-status",
        "label": "Follow the BUSCO status to the original report",
        "doc": "03_results/assembly_qc/busco_summary.tsv records status and reason when skipped. For a successful BUSCO command it records completed, lineage and summary_file. Follow that path beneath 03_results/assembly_qc/busco/ for the original completeness measurements. The wrapper stores the first sorted short_summary*.txt match; a completed row can have an empty path if none is found.",
        "kind": "file",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-assembly-flow/blob/ba167e98aeaad5548095bd2214c63224e9d33cbb/src/main.taf#L670-L704"
        ]
      },
      {
        "key": "reports",
        "label": "Trace the inputs, commands and run settings",
        "doc": "00_inputs/samples.tsv is the original table copy, samples.normalized.tsv contains resolved paths and input_files.tsv lists original input roles. 04_reports/multiqc_report.html is the combined QC report. commands.sh, versions.tsv, methods.txt, flow_summary.tsv and run.manifest.json carry the selected settings and provenance. 04_reports/assembly_summary.tsv maps names to output paths. Inspect the expanded arguments in 04_reports/commands.sh. The Trinity and rnaSPAdes dependency launchers receive a shell script plus the block arguments. The script expands \"$@\" inside the selected tool command. A block in an inactive branch does not enable that step.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-assembly-flow/blob/ba167e98aeaad5548095bd2214c63224e9d33cbb/src/main.taf#L707-L755",
          "https://github.com/taffish/rnaseq-denovo-assembly-flow/blob/ba167e98aeaad5548095bd2214c63224e9d33cbb/src/main.taf#L285-L326",
          "https://github.com/taffish/rnaseq-denovo-assembly-flow/blob/ba167e98aeaad5548095bd2214c63224e9d33cbb/src/main.taf#L774-L821",
          "https://github.com/taffish/rnaseq-denovo-assembly-flow/blob/ba167e98aeaad5548095bd2214c63224e9d33cbb/docs/help.md#L94-L107",
          "https://github.com/taffish/rnaseq-denovo-assembly-flow/blob/ba167e98aeaad5548095bd2214c63224e9d33cbb/src/main.taf#L431-L449",
          "https://github.com/taffish/rnaseq-denovo-assembly-flow/blob/ba167e98aeaad5548095bd2214c63224e9d33cbb/src/main.taf#L478-L488",
          "https://github.com/taffish/rnaseq-denovo-assembly-flow/blob/ba167e98aeaad5548095bd2214c63224e9d33cbb/src/main.taf#L550-L584",
          "https://github.com/taffish/rnaseq-denovo-assembly-flow/blob/ba167e98aeaad5548095bd2214c63224e9d33cbb/src/main.taf#L598-L622",
          "https://github.com/taffish/rnaseq-denovo-assembly-flow/blob/ba167e98aeaad5548095bd2214c63224e9d33cbb/src/main.taf#L642-L653",
          "https://github.com/taffish/rnaseq-denovo-assembly-flow/blob/ba167e98aeaad5548095bd2214c63224e9d33cbb/src/main.taf#L675-L682",
          "https://github.com/taffish/rnaseq-denovo-assembly-flow/blob/ba167e98aeaad5548095bd2214c63224e9d33cbb/src/main.taf#L707-L714"
        ]
      },
      {
        "key": "messages",
        "label": "Locate diagnostics and validation messages",
        "doc": "Track stderr and 01_logs/flow.log, then 01_logs/steps/. The table reader also redirects diagnostics to 02_intermediate/layout_type.txt. Read that file and compare 00_inputs/samples.normalized.tsv with the submitted table after any table warning: later commands in the same validation group can mask the parser exit.",
        "kind": "stderr",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-assembly-flow/blob/ba167e98aeaad5548095bd2214c63224e9d33cbb/src/main.taf#L328-L421"
        ]
      },
      {
        "key": "replacement",
        "label": "Check which previous files can be removed",
        "doc": "With --force all five managed subtrees and run.manifest.json within the destination may be removed before the sample table is fully validated. Keep original data outside the destination.",
        "kind": "side-effect",
        "quantity": "unknown",
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-assembly-flow/blob/ba167e98aeaad5548095bd2214c63224e9d33cbb/src/main.taf#L252-L259"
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
      "basis": "Three common uses cover homogeneous single-end libraries, paired-end libraries and a local offline completeness check. The table contents, paired read order, assembler outcome and local lineage suitability require user or runtime inspection. Results assume manual options preserve the required output paths and table formats."
    }
  }
}
