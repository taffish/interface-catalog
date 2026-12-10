{
  "cwlVersion": "v1.2",
  "$namespaces": {
    "taffish": "https://taffish.com/ns/cwl#"
  },
  "taffish:profile": "help-v1-draft5",
  "taffish:app": {
    "name": "rnaseq-index-flow",
    "command": "taf-rnaseq-index-flow",
    "version": "0.2.0-r1",
    "repository": "https://github.com/taffish/rnaseq-index-flow"
  },
  "taffish:revision": 2,
  "taffish:status": "ready",
  "taffish:entryCoverage": "complete",
  "taffish:entryBasis": "One native callable wrapper, without a subcommand.",
  "taffish:baseLanguage": "en",
  "class": "CommandLineTool",
  "id": "#main",
  "baseCommand": [
    "taf-rnaseq-index-flow"
  ],
  "label": "Prepare a reusable RNA-seq reference bundle",
  "doc": "Start with an annotated genome or a transcript FASTA paired with its transcript-to-gene map. Choose Salmon, Kallisto or both; genome input can also produce a HISAT2 prefix. Read the reference summary and retain each complete requested index. Use a dedicated working directory for the genome route because the wrapper clears a local AGAT log pathname. Six optional native step argument blocks are available at the command line. Each begins with an exact @step-name: and ends with @:. Close the block before another Flow option. An unknown name may be ignored and an unclosed block can consume the next option. Inspect the native --compile plan before using a block.\n\nTo pass extra arguments on the native Flow command line, add @NAME: followed by the child arguments and close the block with @:. Use the matching package version and command below for option help. The Flow supplies its own inputs, outputs and step settings. These slots are manual and have no typed CWL input. Omitting a block passes no extra arguments for that slot. A block takes effect only when its step runs.\n@agat-convert-step: → agat 1.7.0-r1 / agat_convert_sp_gxf2gxf.pl\n@gffread-gtf-step: → gffread 0.12.9-r1 / gffread\n@gffread-transcripts-step: → gffread 0.12.9-r1 / gffread\n@salmon-index-step: → salmon 1.11.4-r1 / salmon index\n@kallisto-index-step: → kallisto 0.52.0-r1 / kallisto index\n@hisat2-build-step: → hisat2 2.2.2-r2 / hisat2-build",
  "inputs": [
    {
      "id": "genome",
      "type": "File?",
      "label": "Genome assembly FASTA",
      "doc": "Purpose: Supply the assembly used to derive transcripts from the annotation and optionally build the HISAT2 genome index.\nValue: One readable, uncompressed FASTA. Use stable first-token sequence IDs after > and put any description after whitespace.\nIf omitted: Required for either annotated-genome use. Leave it absent when supplying transcript FASTA and its gene mapping.\nConditions: Use the matching GTF or GFF3 from the same assembly. All annotation reference names must occur in the FASTA. The release copies the genome into 00_inputs/genome.fa; no prebuilt index is required.\nExample: Use fixtures/genome.fa with fixtures/annotation.gff3 from this release.",
      "inputBinding": {
        "position": 1,
        "prefix": "--genome"
      },
      "taffish:cli": {
        "long": "--genome",
        "origin": "local"
      },
      "taffish:inputRole": "input-path"
    },
    {
      "id": "annotation",
      "type": "File?",
      "label": "Gene annotation on the genome",
      "doc": "Purpose: Define the transcript models used to extract the transcript sequences and their gene associations.\nValue: One readable, uncompressed GTF or GFF3. Use at least one tab-delimited nine-column feature row, matching sequence coordinates and attributable transcript and gene identifiers.\nIf omitted: Required with genome. A transcript-only run takes its gene associations from tx2gene instead.\nConditions: The reference-name check reads the first column of feature rows up to ##FASTA. After AGAT normalization the extractor reads mRNA or transcript features and their ID/Parent or transcript_id/gene_id attributes. Keep gene relationships unambiguous.\nExample: Use fixtures/annotation.gff3 from the teaching genome bundle.",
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
      "id": "transcripts",
      "type": "File?",
      "label": "Existing transcript sequences",
      "doc": "Purpose: Build the requested transcriptome index directly from an existing transcript FASTA.\nValue: One readable, uncompressed FASTA containing transcript records. Use transcript identifiers that match the first column of the gene map.\nIf omitted: Leave absent with genome plus annotation. Required together with tx2gene in transcript-reference mode.\nConditions: The Flow checks for a nonempty file and at least one > header, then uses the copied sequences for index construction. Check unique identifiers, nonempty valid sequences and adequate lengths for the selected builder yourself. HISAT2 requires a genome.\nExample: Use fixtures/transcripts.fa with fixtures/tx2gene.tsv from the paired teaching reference.",
      "inputBinding": {
        "position": 3,
        "prefix": "--transcripts"
      },
      "taffish:cli": {
        "long": "--transcripts",
        "origin": "local"
      },
      "taffish:inputRole": "input-path"
    },
    {
      "id": "tx2gene",
      "type": "File?",
      "label": "Transcript-to-gene relationships",
      "doc": "Purpose: Supply the gene lookup that will travel with your pre-existing transcript set.\nValue: In transcript-reference mode provide a nonempty tab-delimited text file headed tx_id and gene_id. Use one unambiguous transcript and its gene per data row. Several transcripts may share a gene.\nIf omitted: Required with transcripts. Omit with genome plus annotation: that mode generates the map from standardized annotation even when an extra map path is present.\nConditions: In transcript-reference mode this release copies the map byte for byte and only counts lines after the first. Check column names, nonblank IDs, duplicate/conflicting pairs and correspondence with the FASTA yourself. In genome mode an extra --tx2gene path can appear in provenance without being read or used.\nExample: Use fixtures/tx2gene.tsv from the same transcript release as fixtures/transcripts.fa.",
      "inputBinding": {
        "position": 4,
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
      "label": "Reference bundle destination",
      "doc": "Purpose: Choose where to write the prepared references, optional indexes and reports.\nValue: A dedicated directory path. For the CWL output binding use a new, named relative directory in the job working area.\nIf omitted: Always required. A fresh directory is created. An existing path is refused unless force is enabled.\nConditions: Avoid empty text, dot, dot-dot and the filesystem root. Keep inputs and unrelated files outside the managed output tree. For the genome route use a separate working directory with no existing agat_log_annotation.\nExample: Set genome-reference to collect the example bundle.",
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
      "label": "Worker threads for supported builders",
      "doc": "Purpose: Set the parallelism forwarded to Salmon index and HISAT2 build.\nValue: A positive integer number of threads.\nIf omitted: The native wrapper uses 1.\nConditions: The Flow checks positivity in every mode. Its Kallisto invocation, annotation normalization and gffread calls receive no threads argument from this option.\nExample: Set 2 when preparing indexes with HISAT2.",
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
        "doc": "1 thread"
      }
    },
    {
      "id": "indexer",
      "type": [
        "null",
        {
          "type": "enum",
          "symbols": [
            "salmon",
            "kallisto",
            "both"
          ]
        }
      ],
      "label": "Transcriptome indexes to produce",
      "doc": "Purpose: Choose the transcriptome index that downstream quantification will open.\nValue: salmon builds a Salmon index directory, kallisto builds transcripts.idx, and both requests the two products.\nIf omitted: The native wrapper chooses salmon.\nConditions: Available with either reference source. The optional genome indexer is selected separately. The expression Flow that expects a Salmon index needs salmon or both.\nExample: Set both to retain a Salmon index and a Kallisto index.",
      "inputBinding": {
        "position": 7,
        "prefix": "--indexer"
      },
      "taffish:cli": {
        "long": "--indexer",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "salmon"
      }
    },
    {
      "id": "genome_indexer",
      "type": [
        "null",
        {
          "type": "enum",
          "symbols": [
            "none",
            "hisat2"
          ]
        }
      ],
      "label": "Optional genome alignment index",
      "doc": "Purpose: Add a HISAT2 index of the copied genome for splice-aware alignment.\nValue: none skips genome indexing; hisat2 builds an index with the filename prefix 03_results/hisat2_index/genome.\nIf omitted: The native wrapper uses none; transcriptome indexing still runs.\nConditions: hisat2 requires genome and annotation. Its argument is a choice of builder. Downstream aligners use the resulting prefix rather than one shard or the Salmon index directory.\nExample: Select hisat2 in the genome alignment bundle example.",
      "inputBinding": {
        "position": 8,
        "prefix": "--genome-indexer"
      },
      "taffish:cli": {
        "long": "--genome-indexer",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "none"
      }
    },
    {
      "id": "kmer",
      "type": "int?",
      "label": "Salmon index k-mer length",
      "doc": "Purpose: Set the word length in bases passed to Salmon during transcript index construction.\nValue: A positive integer. Use a supported Salmon k-mer for the length of the supplied transcripts. The fixed release smoke example uses 15.\nIf omitted: The native wrapper uses 31.\nConditions: The Flow checks that the number is positive even for a Kallisto-only build. Only Salmon receives -k. Kallisto and HISAT2 use their own settings. A valid integer alone cannot verify suitability for a reference.\nExample: Set 15 for the short sequences in the teaching genome bundle.",
      "inputBinding": {
        "position": 9,
        "prefix": "--kmer"
      },
      "taffish:cli": {
        "long": "--kmer",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "31 bases"
      }
    },
    {
      "id": "force",
      "type": "boolean?",
      "label": "Replace managed outputs",
      "doc": "Purpose: Allow regeneration of a reference bundle in an existing output directory.\nValue: A switch supplied without a value.\nIf omitted: An existing output directory or other existing path is refused.\nConditions: The wrapper removes 00_inputs, 01_logs, 02_intermediate, 03_results, 04_reports and run.manifest.json before detailed sequence or mapping checks. Use a dedicated directory whose managed contents you intend to replace.\nExample: Enable force when rerunning the teaching transcript bundle in its existing destination.",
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
      "label": "Reference bundle",
      "doc": "The named --outdir child of the CWL working area.",
      "outputBinding": {
        "glob": "$(inputs.outdir)"
      }
    }
  ],
  "taffish:streams": {
    "stderr": {
      "role": "diagnostic",
      "doc": "Status and failure messages. After initialization consult 01_logs and the appropriate step logs."
    }
  },
  "taffish:coverage": {
    "inputs": "partial",
    "outputs": "partial",
    "missingInputs": [
      "Use native launcher controls -h/--help, -v/--version, --compile and -- manually.",
      "@agat-convert-step: ... @: forwards native arguments to AGAT normalization after its --output filename, when using a genome with annotation.",
      "@gffread-gtf-step: ... @: forwards native arguments to the GTF conversion after its -o filename, when using a genome with annotation.",
      "@gffread-transcripts-step: ... @: forwards native arguments to transcript extraction after its -w filename, when using a genome with annotation.",
      "@salmon-index-step: ... @: forwards native arguments to salmon index immediately before the managed -t transcript argument when Salmon is selected.",
      "@kallisto-index-step: ... @: forwards native arguments to kallisto index between the managed -i output filename and the positional transcript FASTA.",
      "@hisat2-build-step: ... @: forwards native arguments to hisat2-build between the managed -p thread count and the genome and index prefix, when HISAT2 is selected."
    ],
    "missingOutputs": [
      "Individual references, index products, and provenance files are collected within run_directory."
    ],
    "basis": "All ten ordinary options are bound. Matching reference coordinates, identifier coverage and index usability depend on the supplied data. The six expert blocks have native delimiters and separate placements in their child commands. Keep reference inputs, index choices, output paths, threads and Salmon k-mer under the top-level options."
  },
  "taffish:verification": [
    {
      "kind": "documentation",
      "result": "pass",
      "scope": [
        "Compared fixed release source, native help, fixtures, documented smoke and formal cases for the two reference sources, optional indices, modes and paths.",
        "Checked all six optional block names and their placement in the recorded and dispatched commands. The user-facing examples keep the default empty blocks."
      ],
      "evidence": "https://github.com/taffish/rnaseq-index-flow/blob/fdaa4a55f7827a531a7539c48171f69e970efbbc/src/main.taf",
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
        "key": "reference-pair",
        "severity": "error",
        "doc": "Supply genome and annotation together, or transcripts and tx2gene together. Leave transcripts absent with an annotated genome.",
        "assert": {
          "op": "any",
          "args": [
            {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "genome"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "annotation"
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "transcripts"
                    }
                  }
                }
              ]
            },
            {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "transcripts"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "tx2gene"
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "genome"
                    }
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "annotation"
                    }
                  }
                }
              ]
            }
          ]
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-index-flow/blob/fdaa4a55f7827a531a7539c48171f69e970efbbc/src/main.taf#L290-L305"
        ]
      },
      {
        "key": "hisat2-needs-genome",
        "severity": "error",
        "doc": "HISAT2 requires the genome and its annotation.",
        "assert": {
          "op": "all",
          "args": [
            {
              "op": "defined",
              "ref": {
                "input": "genome"
              }
            },
            {
              "op": "defined",
              "ref": {
                "input": "annotation"
              }
            }
          ]
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-index-flow/blob/fdaa4a55f7827a531a7539c48171f69e970efbbc/src/main.taf#L297-L302"
        ],
        "when": {
          "op": "eq",
          "ref": {
            "input": "genome_indexer"
          },
          "value": "hisat2"
        }
      },
      {
        "key": "dedicated-output",
        "severity": "error",
        "doc": "Choose a dedicated output directory.",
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
          "https://github.com/taffish/rnaseq-index-flow/blob/fdaa4a55f7827a531a7539c48171f69e970efbbc/src/main.taf#L265-L270"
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
          "https://github.com/taffish/rnaseq-index-flow/blob/fdaa4a55f7827a531a7539c48171f69e970efbbc/src/main.taf#L255-L258"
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
        "doc": "Supply a positive k-mer length supported by the selected builder.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "kmer"
          },
          "value": 1
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-index-flow/blob/fdaa4a55f7827a531a7539c48171f69e970efbbc/src/main.taf#L260-L263"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "kmer"
          }
        }
      }
    ],
    "scenarios": [
      {
        "key": "genome-transcript-index",
        "label": "Build transcriptome indexes from an annotated genome",
        "doc": "Choose this when you have the genome and a matching GTF/GFF3, and want transcripts, a derived gene map and transcriptome indexes. The default produces Salmon. Select kallisto or both to change the requested transcriptome files. Keep genome indexing at none.",
        "level": "basic",
        "kind": "analysis",
        "context": {
          "stdin": "unused",
          "doc": "Use the named local reference files. Choose a dedicated destination; launch genome preprocessing from an otherwise unused working directory."
        },
        "inputs": [
          {
            "input": "genome"
          },
          {
            "input": "annotation"
          },
          {
            "input": "transcripts"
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
            "input": "indexer"
          },
          {
            "input": "genome_indexer"
          },
          {
            "input": "kmer"
          },
          {
            "input": "force"
          }
        ],
        "common": [
          {
            "input": "genome"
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
            "key": "use-annotated-genome",
            "severity": "error",
            "doc": "Use the genome assembly and its matching annotation for this use.",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "genome"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "annotation"
                  }
                }
              ]
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-index-flow/blob/fdaa4a55f7827a531a7539c48171f69e970efbbc/src/main.taf#L290-L297"
            ]
          },
          {
            "key": "skip-genome-index",
            "severity": "error",
            "doc": "Leave genome indexing at none for this transcriptome-only result.",
            "assert": {
              "op": "not",
              "arg": {
                "op": "eq",
                "ref": {
                  "input": "genome_indexer"
                },
                "value": "hisat2"
              }
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-index-flow/blob/fdaa4a55f7827a531a7539c48171f69e970efbbc/src/main.taf#L570-L596"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Copy testdata/genome.fa and testdata/annotation.gff3 from this release to fixtures/ with their original names. Both use chr1 and the annotation defines tx1 and tx2. Launch in a fresh working directory. Use a new output directory unless deliberately refreshing it. Build the Salmon teaching index with k-mer 15.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "genome"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/genome.fa"
                }
              },
              {
                "ref": {
                  "input": "annotation"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/annotation.gff3"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "genome-reference"
              },
              {
                "ref": {
                  "input": "kmer"
                },
                "value": 15
              }
            ]
          },
          {
            "key": "kallisto",
            "doc": "Copy testdata/genome.fa and testdata/annotation.gff3 from this release to fixtures/ with their original names. Both use chr1 and the annotation defines tx1 and tx2. Launch in a fresh working directory. Use a new output directory unless deliberately refreshing it. Select Kallisto and check transcripts.idx beside the derived reference.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "genome"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/genome.fa"
                }
              },
              {
                "ref": {
                  "input": "annotation"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/annotation.gff3"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "genome-kallisto"
              },
              {
                "ref": {
                  "input": "indexer"
                },
                "value": "kallisto"
              },
              {
                "ref": {
                  "input": "genome_indexer"
                },
                "value": "none"
              }
            ]
          }
        ],
        "results": [
          "run-tree",
          "derived-reference",
          "salmon-index",
          "kallisto-index",
          "counts",
          "summary",
          "copies",
          "messages",
          "agat-location",
          "replacement"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-index-flow/blob/fdaa4a55f7827a531a7539c48171f69e970efbbc/docs/help.md#L14-L41",
          "https://github.com/taffish/rnaseq-index-flow/blob/fdaa4a55f7827a531a7539c48171f69e970efbbc/tests/smoke.sh",
          "https://github.com/taffish/rnaseq-index-flow/blob/fdaa4a55f7827a531a7539c48171f69e970efbbc/src/main.taf#L388-L471"
        ]
      },
      {
        "key": "genome-with-hisat2",
        "label": "Prepare transcriptome indexes and a HISAT2 genome prefix",
        "doc": "Choose this when both transcript quantification and genome alignment need references from the same assembly. Supply its genome and annotation, explicitly select hisat2, and choose the desired transcriptome index. Read the genome prefix from genome_index.tsv.",
        "level": "basic",
        "kind": "analysis",
        "context": {
          "stdin": "unused",
          "doc": "Use the named local reference files. Choose a dedicated destination; launch genome preprocessing from an otherwise unused working directory."
        },
        "inputs": [
          {
            "input": "genome"
          },
          {
            "input": "annotation"
          },
          {
            "input": "transcripts"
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
            "input": "indexer"
          },
          {
            "input": "genome_indexer"
          },
          {
            "input": "kmer"
          },
          {
            "input": "force"
          }
        ],
        "common": [
          {
            "input": "genome"
          },
          {
            "input": "annotation"
          },
          {
            "input": "outdir"
          },
          {
            "input": "genome_indexer"
          }
        ],
        "rules": [
          {
            "key": "use-annotated-genome",
            "severity": "error",
            "doc": "Use the genome assembly and its matching annotation for this use.",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "genome"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "annotation"
                  }
                }
              ]
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-index-flow/blob/fdaa4a55f7827a531a7539c48171f69e970efbbc/src/main.taf#L290-L297"
            ]
          },
          {
            "key": "request-hisat2",
            "severity": "error",
            "doc": "Select hisat2 for this combined transcriptome and genome reference.",
            "assert": {
              "op": "eq",
              "ref": {
                "input": "genome_indexer"
              },
              "value": "hisat2"
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-index-flow/blob/fdaa4a55f7827a531a7539c48171f69e970efbbc/src/main.taf#L570-L592"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Copy testdata/genome.fa and testdata/annotation.gff3 from this release to fixtures/ with their original names. Both use chr1 and the annotation defines tx1 and tx2. Launch in a fresh working directory. Use a new output directory unless deliberately refreshing it. Request HISAT2 and the default Salmon transcript reference.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "genome"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/genome.fa"
                }
              },
              {
                "ref": {
                  "input": "annotation"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/annotation.gff3"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "genome-alignment-reference"
              },
              {
                "ref": {
                  "input": "genome_indexer"
                },
                "value": "hisat2"
              },
              {
                "ref": {
                  "input": "kmer"
                },
                "value": 15
              }
            ]
          },
          {
            "key": "all-indexes",
            "doc": "Copy testdata/genome.fa and testdata/annotation.gff3 from this release to fixtures/ with their original names. Both use chr1 and the annotation defines tx1 and tx2. Launch in a fresh working directory. Use a new output directory unless deliberately refreshing it. This matches the release smoke combination. Inspect the Salmon directory, Kallisto file and HISAT2 prefix separately.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "genome"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/genome.fa"
                }
              },
              {
                "ref": {
                  "input": "annotation"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/annotation.gff3"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "three-reference-indexes"
              },
              {
                "ref": {
                  "input": "indexer"
                },
                "value": "both"
              },
              {
                "ref": {
                  "input": "genome_indexer"
                },
                "value": "hisat2"
              },
              {
                "ref": {
                  "input": "threads"
                },
                "value": 2
              },
              {
                "ref": {
                  "input": "kmer"
                },
                "value": 15
              }
            ]
          }
        ],
        "results": [
          "run-tree",
          "derived-reference",
          "salmon-index",
          "kallisto-index",
          "hisat2-index",
          "counts",
          "summary",
          "copies",
          "messages",
          "agat-location",
          "replacement"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-index-flow/blob/fdaa4a55f7827a531a7539c48171f69e970efbbc/docs/help.md#L45-L61",
          "https://github.com/taffish/rnaseq-index-flow/blob/fdaa4a55f7827a531a7539c48171f69e970efbbc/tests/smoke.sh",
          "https://github.com/taffish/rnaseq-index-flow/blob/fdaa4a55f7827a531a7539c48171f69e970efbbc/src/main.taf#L523-L607"
        ]
      },
      {
        "key": "transcript-reference",
        "label": "Index a transcript FASTA with its existing gene map",
        "doc": "Choose this when you already have the transcript sequences and their gene assignments. No genome or annotation is needed. The supplied map is copied, so verify its identifiers first. Choose Salmon, Kallisto or both. Genome indexing stays at none.",
        "level": "basic",
        "kind": "analysis",
        "context": {
          "stdin": "unused",
          "doc": "Use the named local reference files. Choose a dedicated destination; launch genome preprocessing from an otherwise unused working directory."
        },
        "inputs": [
          {
            "input": "genome"
          },
          {
            "input": "annotation"
          },
          {
            "input": "transcripts"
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
            "input": "indexer"
          },
          {
            "input": "genome_indexer"
          },
          {
            "input": "kmer"
          },
          {
            "input": "force"
          }
        ],
        "common": [
          {
            "input": "transcripts"
          },
          {
            "input": "tx2gene"
          },
          {
            "input": "outdir"
          }
        ],
        "rules": [
          {
            "key": "use-existing-transcripts",
            "severity": "error",
            "doc": "Use the transcript FASTA and the matching gene map for this use.",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "transcripts"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "tx2gene"
                  }
                }
              ]
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-index-flow/blob/fdaa4a55f7827a531a7539c48171f69e970efbbc/src/main.taf#L297-L305"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Place the two matching teaching files from rnaseq-expression-flow 0.1.0-r1 testdata at fixtures/transcripts.fa and fixtures/tx2gene.tsv. The two FASTA identifiers are tx1 and tx2; the map pairs them with geneA and geneB. Choose the output child relative to the run directory. Build the default Salmon index and open the copied map alongside it.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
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
                  "input": "tx2gene"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/tx2gene.tsv"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "transcript-reference"
              },
              {
                "ref": {
                  "input": "kmer"
                },
                "value": 15
              }
            ]
          },
          {
            "key": "refresh-kallisto",
            "doc": "Place the two matching teaching files from rnaseq-expression-flow 0.1.0-r1 testdata at fixtures/transcripts.fa and fixtures/tx2gene.tsv. The two FASTA identifiers are tx1 and tx2; the map pairs them with geneA and geneB. Choose the output child relative to the run directory. Rerun only in an existing teaching destination whose managed results may be replaced. Select Kallisto and inspect its transcripts.idx.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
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
                  "input": "tx2gene"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/tx2gene.tsv"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "transcript-kallisto-teaching"
              },
              {
                "ref": {
                  "input": "indexer"
                },
                "value": "kallisto"
              },
              {
                "ref": {
                  "input": "force"
                },
                "value": true
              }
            ]
          },
          {
            "key": "both",
            "doc": "Place the two matching teaching files from rnaseq-expression-flow 0.1.0-r1 testdata at fixtures/transcripts.fa and fixtures/tx2gene.tsv. The two FASTA identifiers are tx1 and tx2; the map pairs them with geneA and geneB. Choose the output child relative to the run directory. Build both transcriptome indexes and leave the genome index off.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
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
                  "input": "tx2gene"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/tx2gene.tsv"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "both-transcript-indexes"
              },
              {
                "ref": {
                  "input": "indexer"
                },
                "value": "both"
              },
              {
                "ref": {
                  "input": "genome_indexer"
                },
                "value": "none"
              },
              {
                "ref": {
                  "input": "threads"
                },
                "value": 1
              },
              {
                "ref": {
                  "input": "kmer"
                },
                "value": 15
              }
            ]
          }
        ],
        "results": [
          "run-tree",
          "copied-reference",
          "salmon-index",
          "kallisto-index",
          "counts",
          "summary",
          "copies",
          "messages",
          "replacement"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-index-flow/blob/fdaa4a55f7827a531a7539c48171f69e970efbbc/docs/help.md#L17-L38",
          "https://github.com/taffish/rnaseq-index-flow/blob/fdaa4a55f7827a531a7539c48171f69e970efbbc/README.md#L124-L133",
          "https://github.com/taffish/rnaseq-index-flow/blob/fdaa4a55f7827a531a7539c48171f69e970efbbc/src/main.taf#L471-L516",
          "https://github.com/taffish/rnaseq-expression-flow/blob/5692ecab17b6a558b4875ad9c534ffc98f8e7115/testdata/transcripts.fa",
          "https://github.com/taffish/rnaseq-expression-flow/blob/5692ecab17b6a558b4875ad9c534ffc98f8e7115/testdata/tx2gene.tsv"
        ]
      }
    ],
    "results": [
      {
        "key": "run-tree",
        "label": "Collect the reference bundle",
        "doc": "Find the five numbered directories 00_inputs, 01_logs, 02_intermediate, 03_results and 04_reports, plus run.manifest.json, in the named output directory. A failed run can leave partial files.",
        "kind": "directory",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-index-flow/blob/fdaa4a55f7827a531a7539c48171f69e970efbbc/src/main.taf#L307-L327"
        ],
        "output": "run_directory"
      },
      {
        "key": "derived-reference",
        "label": "Use the annotation-derived transcript reference",
        "doc": "03_results/annotation/genes.gff3 is copied from the standardized GFF3 and genes.gtf is its gffread conversion. The extracted FASTA is 03_results/transcripts/transcripts.fa. In 03_results/tx2gene.tsv the extractor writes distinct transcript/gene pairs on mRNA or transcript rows. A comma-separated Parent contributes only its first item. Distinct parents on separate rows can yield multiple rows for one transcript. Check the resulting associations before downstream use.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-index-flow/blob/fdaa4a55f7827a531a7539c48171f69e970efbbc/src/main.taf#L397-L471",
          "https://github.com/taffish/rnaseq-index-flow/blob/fdaa4a55f7827a531a7539c48171f69e970efbbc/src/main.taf#L165-L239"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "genome"
          }
        }
      },
      {
        "key": "copied-reference",
        "label": "Use the supplied transcript reference",
        "doc": "03_results/transcripts/transcripts.fa and 03_results/tx2gene.tsv copy the supplied files. The annotation subdirectory has README.txt recording their source paths. Transcript-only mode skips annotation normalization and GTF generation. Check the original FASTA headers and mapping rows together.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-index-flow/blob/fdaa4a55f7827a531a7539c48171f69e970efbbc/src/main.taf#L471-L516"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "transcripts"
          }
        }
      },
      {
        "key": "salmon-index",
        "label": "Open the Salmon index",
        "doc": "Pass 03_results/salmon_index/ as the downstream Salmon index directory. The Flow checks for nonempty info.json after the builder exits. Retain the complete directory together with 03_results/tx2gene.tsv for expression analysis. This marker alone does not test loading the full index.",
        "kind": "directory",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-index-flow/blob/fdaa4a55f7827a531a7539c48171f69e970efbbc/src/main.taf#L523-L544"
        ],
        "when": {
          "op": "any",
          "args": [
            {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "indexer"
                }
              }
            },
            {
              "op": "eq",
              "ref": {
                "input": "indexer"
              },
              "value": "salmon"
            },
            {
              "op": "eq",
              "ref": {
                "input": "indexer"
              },
              "value": "both"
            }
          ]
        }
      },
      {
        "key": "kallisto-index",
        "label": "Locate the Kallisto index file",
        "doc": "The Kallisto index is 03_results/kallisto_index/transcripts.idx. The Flow checks that the file is nonempty after running kallisto index. Its call receives the copied/prepared transcript FASTA and its output filename.",
        "kind": "file",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-index-flow/blob/fdaa4a55f7827a531a7539c48171f69e970efbbc/src/main.taf#L546-L568"
        ],
        "when": {
          "op": "any",
          "args": [
            {
              "op": "eq",
              "ref": {
                "input": "indexer"
              },
              "value": "kallisto"
            },
            {
              "op": "eq",
              "ref": {
                "input": "indexer"
              },
              "value": "both"
            }
          ]
        }
      },
      {
        "key": "hisat2-index",
        "label": "Locate the HISAT2 alignment prefix",
        "doc": "Use 03_results/hisat2_index/genome as the prefix, retaining all shards. The builder may emit .ht2 or .ht2l files. The Flow checks whether the first shard has nonzero size; it does not open or check the entire shard set. 04_reports/genome_index.tsv records built and the prefix.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-index-flow/blob/fdaa4a55f7827a531a7539c48171f69e970efbbc/src/main.taf#L570-L607"
        ],
        "when": {
          "op": "eq",
          "ref": {
            "input": "genome_indexer"
          },
          "value": "hisat2"
        }
      },
      {
        "key": "counts",
        "label": "Interpret reference counts",
        "doc": "04_reports/reference_summary.tsv reports transcript_count as the number of > header lines in 03_results/transcripts/transcripts.fa. tx2gene_rows counts every line after the first in 03_results/tx2gene.tsv, including blank, duplicate or conflicting lines in a supplied map. The two counts do not establish identifier agreement or the number of distinct genes. Compare the actual transcript IDs and the tx_id and gene_id columns.",
        "kind": "file",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-index-flow/blob/fdaa4a55f7827a531a7539c48171f69e970efbbc/src/main.taf#L598-L633",
          "https://github.com/taffish/rnaseq-index-flow/blob/fdaa4a55f7827a531a7539c48171f69e970efbbc/src/main.taf#L512-L516"
        ]
      },
      {
        "key": "summary",
        "label": "Find build status and provenance",
        "doc": "04_reports/genome_index.tsv always has a HISAT2 row. When skipped its status is skipped and prefix is a dot. 04_reports/flow_summary.tsv lists paths and includes hisat2_index_prefix only when built. See 04_reports/reference_summary.tsv for transcriptome and genome builder flags. versions.tsv lists pinned dependencies even when a step was skipped. commands.sh, methods.txt and run.manifest.json record the run. For a manual block check 04_reports/commands.sh and the matching step log. For example, @hisat2-build-step: --quiet @: appends the native quiet flag after the thread count and before the genome and prefix in the selected HISAT2 call.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-index-flow/blob/fdaa4a55f7827a531a7539c48171f69e970efbbc/src/main.taf#L600-L657",
          "https://github.com/taffish/rnaseq-index-flow/blob/fdaa4a55f7827a531a7539c48171f69e970efbbc/src/main.taf#L659-L705",
          "https://github.com/taffish/rnaseq-index-flow/blob/fdaa4a55f7827a531a7539c48171f69e970efbbc/docs/help.md#L90-L116",
          "https://github.com/taffish/rnaseq-index-flow/blob/fdaa4a55f7827a531a7539c48171f69e970efbbc/src/main.taf#L405-L412",
          "https://github.com/taffish/rnaseq-index-flow/blob/fdaa4a55f7827a531a7539c48171f69e970efbbc/src/main.taf#L442-L463",
          "https://github.com/taffish/rnaseq-index-flow/blob/fdaa4a55f7827a531a7539c48171f69e970efbbc/src/main.taf#L526-L532",
          "https://github.com/taffish/rnaseq-index-flow/blob/fdaa4a55f7827a531a7539c48171f69e970efbbc/src/main.taf#L550-L556",
          "https://github.com/taffish/rnaseq-index-flow/blob/fdaa4a55f7827a531a7539c48171f69e970efbbc/src/main.taf#L575-L581"
        ]
      },
      {
        "key": "copies",
        "label": "Trace the actual input copies",
        "doc": "00_inputs/reference_inputs.tsv records roles, original paths and local paths. In genome mode the inputs copied for use are genome.fa and annotation.gxf. In transcript-only mode they are transcripts.fa and tx2gene.tsv. An extra tx2gene recorded in a genome run can point back to an external path without being copied; the result map is derived from annotation. Inspect 01_logs/steps/01_copy_inputs.log to see the actual copies.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-index-flow/blob/fdaa4a55f7827a531a7539c48171f69e970efbbc/src/main.taf#L339-L386",
          "https://github.com/taffish/rnaseq-index-flow/blob/fdaa4a55f7827a531a7539c48171f69e970efbbc/src/main.taf#L675-L686"
        ]
      },
      {
        "key": "messages",
        "label": "Read validation and build diagnostics",
        "doc": "Progress and errors go to stderr and, after initialization, to 01_logs/flow.log. For mismatched reference IDs open 01_logs/steps/01_validate_inputs.log and the two seqid lists in 02_intermediate/annotation/. Each selected builder records its own numbered step log in 01_logs/steps/.",
        "kind": "stderr",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-index-flow/blob/fdaa4a55f7827a531a7539c48171f69e970efbbc/src/main.taf#L388-L395",
          "https://github.com/taffish/rnaseq-index-flow/blob/fdaa4a55f7827a531a7539c48171f69e970efbbc/src/main.taf#L46-L56",
          "https://github.com/taffish/rnaseq-index-flow/blob/fdaa4a55f7827a531a7539c48171f69e970efbbc/src/main.taf#L546-L596"
        ]
      },
      {
        "key": "agat-location",
        "label": "Choose a working directory for genome preprocessing",
        "doc": "In genome mode the wrapper removes agat_log_annotation in its launch working directory just before calling AGAT, even with a fresh output directory and without --force. If that pathname reappears, the wrapper moves it under 01_logs/steps/ on success or failure. Run from a dedicated working directory that has no data at that pathname.",
        "kind": "side-effect",
        "quantity": "unknown",
        "evidence": [
          "https://github.com/taffish/rnaseq-index-flow/blob/fdaa4a55f7827a531a7539c48171f69e970efbbc/src/main.taf#L402-L425"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "genome"
          }
        }
      },
      {
        "key": "replacement",
        "label": "Identify what a forced rerun replaces",
        "doc": "With --force the five numbered output subtrees and run.manifest.json can be removed before detailed validation. A later failure can leave the previous bundle only partly regenerated. Keep source references outside the output tree.",
        "kind": "side-effect",
        "quantity": "unknown",
        "evidence": [
          "https://github.com/taffish/rnaseq-index-flow/blob/fdaa4a55f7827a531a7539c48171f69e970efbbc/src/main.taf#L307-L316"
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
      "basis": "Three uses cover the two input sources and the additional genome alignment output. Default and explicit builder choices have distinct result cards. Reference-name matching, annotation attributes, contents of a supplied map and index binaries require data checks. The typed examples use default empty step blocks. A block does not select its builder or change the reference source; a skipped step has no runtime call."
    }
  }
}
