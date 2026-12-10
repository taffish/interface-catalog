{
  "cwlVersion": "v1.2",
  "$namespaces": {
    "taffish": "https://taffish.com/ns/cwl#"
  },
  "taffish:profile": "help-v1-draft5",
  "taffish:app": {
    "name": "phylogeny-flow",
    "command": "taf-phylogeny-flow",
    "version": "0.2.0-r1",
    "repository": "https://github.com/taffish/phylogeny-flow"
  },
  "taffish:revision": 2,
  "taffish:status": "ready",
  "taffish:entryCoverage": "complete",
  "taffish:entryBasis": "The frozen package, help and TAF source define one analysis entry with two alternative FASTA sources and two tree engines.",
  "taffish:baseLanguage": "en",
  "class": "CommandLineTool",
  "id": "#main",
  "baseCommand": [
    "taf-phylogeny-flow"
  ],
  "label": "Infer a gene tree from homologous sequences or an alignment",
  "doc": "Start from an unaligned FASTA or a prepared alignment of at least four homologous records. Choose a dedicated output directory. Read the canonical Newick at 03_results/tree/tree.nwk and the bilingual report at 04_reports/phylogeny_report.html. Ten optional named blocks send native arguments to selected stages. The native Flow checks all nine pinned dependency commands on PATH even when a selected route skips a particular tool. Leading -h/--help, -v/--version, --compile and -- are launcher controls. The parser reserves --outgroup for a later release and rejects nonempty values at runtime.\n\nTo pass extra arguments on the native Flow command line, add @NAME: followed by the child arguments and close the block with @:. Use the matching package version and command below for option help. The Flow supplies its own inputs, outputs and step settings. These slots are manual and have no typed CWL input. Omitting a block passes no extra arguments for that slot. A block takes effect only when its step runs.\n@seqkit-stats-step: → seqkit 2.13.0-r2 / seqkit stats\n@mafft-align-step: → mafft 7.525-r3 / mafft\n@muscle-align-step: → muscle 5.3-r4 / muscle\n@clustalo-align-step: → clustal-omega 1.2.4-r1 / clustalo\n@trimal-trim-step: → trimal 1.5.1-r1 / trimal\n@clipkit-trim-step: → clipkit 2.12.0-r1 / clipkit\n@iqtree-step: → iqtree 3.1.2-r1 / iqtree3\n@fasttree-dna-step: → fasttree 2.2.0-r1 / FastTree\n@fasttree-protein-step: → fasttree 2.2.0-r1 / FastTree\n@bioviz-tree-step: → bioconductor-bioviz 3.23-r2 / bioviz-tree",
  "inputs": [
    {
      "id": "input",
      "type": "File?",
      "label": "Unaligned homologous FASTA",
      "doc": "Purpose: Align the homologous sequences before inferring a gene or protein tree.\nValue: Supply one readable plain-text DNA or protein FASTA with at least four records. Relative native paths start in the working directory.\nIf omitted: Supply an existing alignment instead.\nConditions: Choose just one source. Establish homology before using this Flow. Select mafft, muscle or clustalo for unaligned input.\nExample: fixtures/classroom-leaf-proteins.fa represents unaligned homologous plant proteins.",
      "inputBinding": {
        "position": 1,
        "prefix": "--input"
      },
      "taffish:cli": {
        "long": "--input",
        "origin": "local",
        "short": "-i"
      },
      "taffish:inputRole": "input-path"
    },
    {
      "id": "alignment",
      "type": "File?",
      "label": "Existing aligned FASTA",
      "doc": "Purpose: Infer a tree from an alignment you already have.\nValue: Supply one readable plain-text aligned FASTA with at least four homologous records. All rows must have the same positive aligned length.\nIf omitted: Supply unaligned homologous sequences instead.\nConditions: Choose this source alone. The Flow copies the normalized alignment and skips the aligner. Optional trimming still applies.\nExample: fixtures/classroom-plant-aligned.fa represents a prepared plant gene alignment.",
      "inputBinding": {
        "position": 2,
        "prefix": "--alignment"
      },
      "taffish:cli": {
        "long": "--alignment",
        "origin": "local",
        "short": "-a"
      },
      "taffish:inputRole": "input-path"
    },
    {
      "id": "outdir",
      "type": "string",
      "label": "Dedicated run directory",
      "doc": "Purpose: Collect the original input, alignments, tree, plots, report and provenance.\nValue: Give a nonempty path to a dedicated directory. Use a new relative directory within the CWL working area for portable collection.\nIf omitted: The launcher requires an output path.\nConditions: Native CLI accepts an absolute path. Select a new directory unless deliberately replacing this Flow’s own outputs with --force. Current directory, parent directory and filesystem root are refused as literal path values. Keep the input FASTA outside the subdirectories that the Flow can replace.\nExample: classroom-tree contains the final Newick at classroom-tree/03_results/tree/tree.nwk.",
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
      "id": "seq_type",
      "type": [
        "null",
        {
          "type": "enum",
          "symbols": [
            "auto",
            "dna",
            "protein"
          ]
        }
      ],
      "label": "Sequence type",
      "doc": "Purpose: Select the sequence type recorded by the Flow and used by FastTree.\nValue: Choose auto, dna or protein.\nIf omitted: The Flow uses auto.\nConditions: The detector examines letters in the normalized sequences. It calls DNA when all letters belong to ACGTUN and protein if another letter occurs. For DNA with other ambiguity letters, set dna explicitly.\nExample: dna selects nucleotide mode for the aligned teaching gene.",
      "inputBinding": {
        "position": 4,
        "prefix": "--seq-type"
      },
      "taffish:cli": {
        "long": "--seq-type",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "auto"
      }
    },
    {
      "id": "aligner",
      "type": [
        "null",
        {
          "type": "enum",
          "symbols": [
            "mafft",
            "muscle",
            "clustalo",
            "none"
          ]
        }
      ],
      "label": "Multiple-sequence aligner",
      "doc": "Purpose: Choose how to align unaligned input.\nValue: Select mafft, muscle or clustalo for unaligned sequences. none denotes a prealigned source.\nIf omitted: The requested default is mafft. With an existing alignment the effective aligner is none.\nConditions: Unaligned input with none is rejected. For an existing alignment any supported aligner value is accepted, then recorded as none.\nExample: muscle uses the MUSCLE aligner for the unaligned example.",
      "inputBinding": {
        "position": 5,
        "prefix": "--aligner"
      },
      "taffish:cli": {
        "long": "--aligner",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "mafft for raw FASTA; none is effective with existing aligned input."
      }
    },
    {
      "id": "trimmer",
      "type": [
        "null",
        {
          "type": "enum",
          "symbols": [
            "trimal",
            "clipkit",
            "none"
          ]
        }
      ],
      "label": "Alignment trimming",
      "doc": "Purpose: Choose the alignment that enters tree inference.\nValue: trimal runs automated1, clipkit uses its default trimming, and none copies the untrimmed alignment.\nIf omitted: The Flow uses trimal.\nConditions: Both source modes still produce aligned.fa and trimmed.fa, including when trimming is disabled. The resulting alignment must have positive length and equal row lengths.\nExample: none retains the columns of a prepared classroom alignment.",
      "inputBinding": {
        "position": 6,
        "prefix": "--trimmer"
      },
      "taffish:cli": {
        "long": "--trimmer",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "trimal"
      }
    },
    {
      "id": "tree_engine",
      "type": [
        "null",
        {
          "type": "enum",
          "symbols": [
            "iqtree",
            "fasttree"
          ]
        }
      ],
      "label": "Tree inference engine",
      "doc": "Purpose: Choose model-based IQ-TREE inference or the approximate FastTree route.\nValue: Select iqtree or fasttree.\nIf omitted: The Flow uses iqtree.\nConditions: The engines differ in model and support handling. Both write the canonical tree to 03_results/tree/tree.nwk.\nExample: fasttree selects the approximate existing-alignment example.",
      "inputBinding": {
        "position": 7,
        "prefix": "--tree-engine"
      },
      "taffish:cli": {
        "long": "--tree-engine",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "iqtree"
      }
    },
    {
      "id": "model",
      "type": "string?",
      "label": "IQ-TREE substitution model",
      "doc": "Purpose: Choose the IQ-TREE substitution model or model selection.\nValue: Supply auto or a model name recognized by the pinned IQ-TREE for the input molecules.\nIf omitted: The Flow supplies auto, which becomes MFP for IQ-TREE.\nConditions: FastTree does not consume this setting. Its DNA route uses -nt -gtr and its protein route uses the FastTree default.\nExample: LG names a protein substitution model in the unaligned IQ-TREE example.",
      "inputBinding": {
        "position": 8,
        "prefix": "--model"
      },
      "taffish:cli": {
        "long": "--model",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "auto; passed as MFP on the IQ-TREE route."
      }
    },
    {
      "id": "bootstrap",
      "type": "int?",
      "label": "IQ-TREE UFBoot replicates",
      "doc": "Purpose: Request ultrafast bootstrap support from IQ-TREE.\nValue: Give a nonnegative integer number of replicates. A zero value omits -B.\nIf omitted: The Flow requests 1000.\nConditions: The native Flow checks the count for both engines. IQ-TREE applies its own supported settings. FastTree does not receive the count and reports zero bootstrap replicates.\nExample: 0 disables UFBoot for the teaching run.",
      "inputBinding": {
        "position": 9,
        "prefix": "--bootstrap"
      },
      "taffish:cli": {
        "long": "--bootstrap",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "1000"
      }
    },
    {
      "id": "alrt",
      "type": "int?",
      "label": "IQ-TREE SH-aLRT replicates",
      "doc": "Purpose: Request approximate likelihood ratio support from IQ-TREE.\nValue: Give a nonnegative integer number of replicates. A zero value omits --alrt.\nIf omitted: The Flow requests 1000.\nConditions: Checked for both engines, forwarded only to IQ-TREE when positive. FastTree provides local support and reports zero SH-aLRT replicates.\nExample: 0 disables SH-aLRT in the example.",
      "inputBinding": {
        "position": 10,
        "prefix": "--alrt"
      },
      "taffish:cli": {
        "long": "--alrt",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "1000"
      }
    },
    {
      "id": "threads",
      "type": "int?",
      "label": "Threads for supported tools",
      "doc": "Purpose: Set the thread count for MAFFT, Clustal Omega and IQ-TREE calls.\nValue: Give a positive integer number of threads.\nIf omitted: The Flow uses 4.\nConditions: The Flow checks this value on both routes. MUSCLE and FastTree receive no explicit thread argument from this wrapper.\nExample: 2 requests two threads for supported steps.",
      "inputBinding": {
        "position": 11,
        "prefix": "--threads"
      },
      "taffish:cli": {
        "long": "--threads",
        "origin": "local",
        "short": "-t"
      },
      "taffish:nativeDefault": {
        "doc": "4"
      }
    },
    {
      "id": "seed",
      "type": "int?",
      "label": "IQ-TREE random seed",
      "doc": "Purpose: Set the seed for IQ-TREE inference.\nValue: Give a nonnegative integer.\nIf omitted: The Flow uses 20260528.\nConditions: Checked for both engines. IQ-TREE receives --seed, while the FastTree call receives no seed option.\nExample: 41 selects the teaching IQ-TREE seed.",
      "inputBinding": {
        "position": 12,
        "prefix": "--seed"
      },
      "taffish:cli": {
        "long": "--seed",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "20260528"
      }
    },
    {
      "id": "sanitize_ids",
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
      "label": "Normalize FASTA identifiers",
      "doc": "Purpose: Control replacement of punctuation in the FASTA ID token before alignment and tree inference.\nValue: Pass the literal word true or false as a value.\nIf omitted: The Flow uses true.\nConditions: In both modes the Flow takes the first whitespace-delimited token, supplies a generated ID for an empty token and makes duplicates unique. true also replaces characters outside ASCII letters, digits, dot, underscore and hyphen with underscores. With false choose IDs that are already suitable for downstream tools and Newick. See 00_inputs/sequence_id_map.tsv.\nExample: false retains characters in the already simple labels of a prepared teaching alignment.",
      "inputBinding": {
        "position": 13,
        "prefix": "--sanitize-ids"
      },
      "taffish:cli": {
        "long": "--sanitize-ids",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "true"
      }
    },
    {
      "id": "plot_tree",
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
      "label": "Generate static plots",
      "doc": "Purpose: Request static pictures of the inferred Newick tree.\nValue: Pass the literal word true or false as a value.\nIf omitted: The Flow uses true.\nConditions: With false the primary Newick, report and inference evidence are still written. Plot settings are checked even if plotting is disabled.\nExample: false skips plots for the alignment-only teaching run.",
      "inputBinding": {
        "position": 14,
        "prefix": "--plot-tree"
      },
      "taffish:cli": {
        "long": "--plot-tree",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "true"
      }
    },
    {
      "id": "plot_layout",
      "type": [
        "null",
        {
          "type": "enum",
          "symbols": [
            "rectangular",
            "circular",
            "fan"
          ]
        }
      ],
      "label": "Primary tree layout",
      "doc": "Purpose: Choose which rendered layout supplies the primary tree.* files.\nValue: Use rectangular, circular or fan.\nIf omitted: The primary layout is rectangular.\nConditions: When plots are enabled, rectangular and circular layouts are generated. Selecting fan adds the fan layout. The chosen layout is copied to the plot directory root.\nExample: fan produces the additional fan layout and selects it as primary.",
      "inputBinding": {
        "position": 15,
        "prefix": "--plot-layout"
      },
      "taffish:cli": {
        "long": "--plot-layout",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "rectangular"
      }
    },
    {
      "id": "plot_formats",
      "type": "string?",
      "label": "Static plot formats",
      "doc": "Purpose: Choose the file formats rendered for each enabled layout.\nValue: Give one nonempty comma-separated list of pdf, png and/or svg with no spaces.\nIf omitted: The native list is pdf,png,svg.\nConditions: Validated even when --plot-tree false. The HTML embeds one preview per rendered layout, preferring SVG then PNG. PDF-only produces files without an embedded plot preview. Keep the run directory to follow the original file links.\nExample: png,svg requests two renderings for every selected layout.",
      "inputBinding": {
        "position": 16,
        "prefix": "--plot-formats"
      },
      "taffish:cli": {
        "long": "--plot-formats",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "pdf,png,svg"
      }
    },
    {
      "id": "force",
      "type": "boolean?",
      "label": "Replace managed run outputs",
      "doc": "Purpose: Allow another run in an existing dedicated directory.\nValue: Set this presence-only switch without a following value.\nIf omitted: An existing output path is refused.\nConditions: The target must be a directory. The Flow removes all contents of 00_inputs, 01_logs, 02_intermediate, 03_results and 04_reports plus run.manifest.json before checking dependencies. Other top-level items are outside that replacement list. Use a path dedicated to this Flow.\nExample: Set --force for a new disposable teaching directory to demonstrate the flag without replacing any existing data.",
      "inputBinding": {
        "position": 17,
        "prefix": "--force"
      },
      "taffish:cli": {
        "long": "--force",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "off"
      }
    }
  ],
  "outputs": [
    {
      "id": "run_directory",
      "type": "Directory",
      "label": "Phylogeny output directory",
      "doc": "The directory created or reused for this run.",
      "outputBinding": {
        "glob": "$(inputs.outdir)"
      }
    }
  ],
  "taffish:streams": {
    "stderr": {
      "role": "diagnostic",
      "doc": "Progress, completion and failures identify the run or step."
    }
  },
  "taffish:coverage": {
    "inputs": "partial",
    "outputs": "partial",
    "missingInputs": [
      "Reserved --outgroup accepts no nonempty value in this release.",
      "Native launcher --help (-h), --version (-v), --compile and -- are manual controls.",
      "Native @seqkit-stats-step: ... @: block for SeqKit input statistics (manual).",
      "Native @mafft-align-step: ... @: block for raw-input MAFFT (manual).",
      "Native @muscle-align-step: ... @: block for raw-input MUSCLE (manual).",
      "Native @clustalo-align-step: ... @: block for raw-input Clustal Omega (manual).",
      "Native @trimal-trim-step: ... @: block for trimAl trimming (manual).",
      "Native @clipkit-trim-step: ... @: block for ClipKIT trimming (manual).",
      "Native @iqtree-step: ... @: block for IQ-TREE for every support combination (manual).",
      "Native @fasttree-dna-step: ... @: block for FastTree for DNA (manual).",
      "Native @fasttree-protein-step: ... @: block for FastTree for proteins (manual).",
      "Native @bioviz-tree-step: ... @: block for the renderer for every enabled plot layout (manual)."
    ],
    "missingOutputs": [
      "Individual files and engine- or plot-specific artifacts are described within one run Directory port."
    ],
    "basis": "All seventeen usable named analysis options are bound. The reserved option and launcher controls are described separately. The standard CWL Directory port works with an output path inside the working area. Each stage block defaults to empty. Only a selected stage consumes it. For example, @iqtree-step: --quiet @: supplies a native IQ-TREE option. SeqKit and MAFFT insert extras before their input, and FastTree inserts them before -out and the alignment. The other blocks follow the managed arguments. Preserve the output paths and formats the Flow expects."
  },
  "taffish:verification": [
    {
      "kind": "documentation",
      "result": "pass",
      "scope": [
        "Compared the fixed package, two input sources, engines, defaults, per-stage arguments, managed replacement paths, plotting and output contracts with the pinned release."
      ],
      "evidence": "https://github.com/taffish/phylogeny-flow/blob/26c89aa7c51e24cf39d728179d6805b45c6d8507/src/main.taf",
      "date": "2026-11-17"
    },
    {
      "kind": "documentation",
      "result": "pass",
      "scope": [
        "Checked ten optional native argument block call sites, the standalone report template, embedded plot MIME choice and relative paths for downloadable files."
      ],
      "evidence": "https://github.com/taffish/phylogeny-flow/blob/26c89aa7c51e24cf39d728179d6805b45c6d8507/README.md#L109-L143",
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
        "key": "source-present",
        "severity": "error",
        "doc": "Supply one source FASTA.",
        "assert": {
          "op": "any",
          "args": [
            {
              "op": "defined",
              "ref": {
                "input": "input"
              }
            },
            {
              "op": "defined",
              "ref": {
                "input": "alignment"
              }
            }
          ]
        },
        "evidence": [
          "https://github.com/taffish/phylogeny-flow/blob/26c89aa7c51e24cf39d728179d6805b45c6d8507/src/main.taf#L280-L295"
        ]
      },
      {
        "key": "one-source",
        "severity": "error",
        "doc": "Choose one input source.",
        "assert": {
          "op": "not",
          "arg": {
            "op": "all",
            "args": [
              {
                "op": "defined",
                "ref": {
                  "input": "input"
                }
              },
              {
                "op": "defined",
                "ref": {
                  "input": "alignment"
                }
              }
            ]
          }
        },
        "evidence": [
          "https://github.com/taffish/phylogeny-flow/blob/26c89aa7c51e24cf39d728179d6805b45c6d8507/src/main.taf#L280-L295"
        ]
      },
      {
        "key": "raw-needs-aligner",
        "severity": "error",
        "doc": "Choose an aligner for unaligned sequences.",
        "assert": {
          "op": "any",
          "args": [
            {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "aligner"
                }
              }
            },
            {
              "op": "ne",
              "ref": {
                "input": "aligner"
              },
              "value": "none"
            }
          ]
        },
        "evidence": [
          "https://github.com/taffish/phylogeny-flow/blob/26c89aa7c51e24cf39d728179d6805b45c6d8507/src/main.taf#L351-L357"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "input"
          }
        }
      },
      {
        "key": "dedicated-output",
        "severity": "error",
        "doc": "Choose a dedicated path for this run.",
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
          "https://github.com/taffish/phylogeny-flow/blob/26c89aa7c51e24cf39d728179d6805b45c6d8507/src/main.taf#L273-L278"
        ]
      },
      {
        "key": "nonempty-formats",
        "severity": "error",
        "doc": "Give a nonempty comma-separated list of plot formats.",
        "assert": {
          "op": "ne",
          "ref": {
            "input": "plot_formats"
          },
          "value": ""
        },
        "evidence": [
          "https://github.com/taffish/phylogeny-flow/blob/26c89aa7c51e24cf39d728179d6805b45c6d8507/src/main.taf#L342-L352"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "plot_formats"
          }
        }
      },
      {
        "key": "minimum-threads",
        "severity": "error",
        "doc": "Provide an integer of at least 1 for --threads.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "threads"
          },
          "value": 1
        },
        "evidence": [
          "https://github.com/taffish/phylogeny-flow/blob/26c89aa7c51e24cf39d728179d6805b45c6d8507/src/main.taf#L361-L368"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "threads"
          }
        }
      },
      {
        "key": "minimum-seed",
        "severity": "error",
        "doc": "Provide an integer of at least 0 for --seed.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "seed"
          },
          "value": 0
        },
        "evidence": [
          "https://github.com/taffish/phylogeny-flow/blob/26c89aa7c51e24cf39d728179d6805b45c6d8507/src/main.taf#L361-L368"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "seed"
          }
        }
      },
      {
        "key": "minimum-bootstrap",
        "severity": "error",
        "doc": "Provide an integer of at least 0 for --bootstrap.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "bootstrap"
          },
          "value": 0
        },
        "evidence": [
          "https://github.com/taffish/phylogeny-flow/blob/26c89aa7c51e24cf39d728179d6805b45c6d8507/src/main.taf#L361-L368"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "bootstrap"
          }
        }
      },
      {
        "key": "minimum-alrt",
        "severity": "error",
        "doc": "Provide an integer of at least 0 for --alrt.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "alrt"
          },
          "value": 0
        },
        "evidence": [
          "https://github.com/taffish/phylogeny-flow/blob/26c89aa7c51e24cf39d728179d6805b45c6d8507/src/main.taf#L361-L368"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "alrt"
          }
        }
      }
    ],
    "scenarios": [
      {
        "key": "raw-iqtree",
        "level": "basic",
        "kind": "analysis",
        "label": "Align homologous FASTA and infer a model-based tree with IQ-TREE",
        "doc": "Select an unaligned teaching FASTA and let the chosen aligner produce the starting alignment. IQ-TREE supports explicit model and support settings. The canonical result is 03_results/tree/tree.nwk.",
        "context": {
          "stdin": "unused",
          "doc": "Choose a FASTA file. The Flow reads its input from that file."
        },
        "inputs": [
          {
            "input": "input"
          },
          {
            "input": "outdir"
          },
          {
            "input": "seq_type"
          },
          {
            "input": "aligner"
          },
          {
            "input": "trimmer"
          },
          {
            "input": "tree_engine"
          },
          {
            "input": "model"
          },
          {
            "input": "bootstrap"
          },
          {
            "input": "alrt"
          },
          {
            "input": "threads"
          },
          {
            "input": "seed"
          },
          {
            "input": "sanitize_ids"
          },
          {
            "input": "plot_tree"
          },
          {
            "input": "plot_layout"
          },
          {
            "input": "plot_formats"
          },
          {
            "input": "force"
          }
        ],
        "common": [
          {
            "input": "input"
          },
          {
            "input": "outdir"
          },
          {
            "input": "tree_engine"
          }
        ],
        "rules": [
          {
            "key": "select-raw",
            "severity": "error",
            "doc": "Select the input source for this usage.",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "input"
              }
            },
            "evidence": [
              "https://github.com/taffish/phylogeny-flow/blob/26c89aa7c51e24cf39d728179d6805b45c6d8507/src/main.taf#L280-L295"
            ]
          },
          {
            "key": "select-iqtree",
            "severity": "error",
            "doc": "Select the tree engine for this usage.",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "tree_engine"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "tree_engine"
                  },
                  "value": "iqtree"
                }
              ]
            },
            "evidence": [
              "https://github.com/taffish/phylogeny-flow/blob/26c89aa7c51e24cf39d728179d6805b45c6d8507/src/main.taf#L826-L917"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Use a plain-text FASTA of at least four unaligned homologous plant protein records. Choose a fresh relative directory.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "input"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/classroom-leaf-proteins.fa"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "teaching-raw-iqtree"
              }
            ]
          },
          {
            "key": "protein-model",
            "doc": "Use the same teaching proteins, explicit model and seed, and skip both support tests.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "input"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/classroom-leaf-proteins.fa"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "leaf-iq-model"
              },
              {
                "ref": {
                  "input": "seq_type"
                },
                "value": "protein"
              },
              {
                "ref": {
                  "input": "aligner"
                },
                "value": "muscle"
              },
              {
                "ref": {
                  "input": "trimmer"
                },
                "value": "clipkit"
              },
              {
                "ref": {
                  "input": "model"
                },
                "value": "LG"
              },
              {
                "ref": {
                  "input": "bootstrap"
                },
                "value": 0
              },
              {
                "ref": {
                  "input": "alrt"
                },
                "value": 0
              },
              {
                "ref": {
                  "input": "threads"
                },
                "value": 2
              },
              {
                "ref": {
                  "input": "seed"
                },
                "value": 41
              }
            ]
          }
        ],
        "results": [
          "run-tree",
          "newick",
          "prepared-input",
          "alignment-products",
          "model-support",
          "iq-files",
          "plot-files",
          "html-report",
          "provenance",
          "replace-managed",
          "diagnostics"
        ],
        "evidence": [
          "https://github.com/taffish/phylogeny-flow/blob/26c89aa7c51e24cf39d728179d6805b45c6d8507/docs/help.md#L17-L38",
          "https://github.com/taffish/phylogeny-flow/blob/26c89aa7c51e24cf39d728179d6805b45c6d8507/src/main.taf#L743-L789",
          "https://github.com/taffish/phylogeny-flow/blob/26c89aa7c51e24cf39d728179d6805b45c6d8507/src/main.taf#L826-L917"
        ]
      },
      {
        "key": "raw-fasttree",
        "level": "basic",
        "kind": "analysis",
        "label": "Align homologous FASTA and infer an approximate tree with FastTree",
        "doc": "Select an unaligned teaching FASTA and let the chosen aligner produce the starting alignment. FastTree writes an approximate tree with local support. The canonical result is 03_results/tree/tree.nwk.",
        "context": {
          "stdin": "unused",
          "doc": "Choose a FASTA file. The Flow reads its input from that file."
        },
        "inputs": [
          {
            "input": "input"
          },
          {
            "input": "outdir"
          },
          {
            "input": "seq_type"
          },
          {
            "input": "aligner"
          },
          {
            "input": "trimmer"
          },
          {
            "input": "tree_engine"
          },
          {
            "input": "model"
          },
          {
            "input": "bootstrap"
          },
          {
            "input": "alrt"
          },
          {
            "input": "threads"
          },
          {
            "input": "seed"
          },
          {
            "input": "sanitize_ids"
          },
          {
            "input": "plot_tree"
          },
          {
            "input": "plot_layout"
          },
          {
            "input": "plot_formats"
          },
          {
            "input": "force"
          }
        ],
        "common": [
          {
            "input": "input"
          },
          {
            "input": "outdir"
          },
          {
            "input": "tree_engine"
          }
        ],
        "rules": [
          {
            "key": "select-raw",
            "severity": "error",
            "doc": "Select the input source for this usage.",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "input"
              }
            },
            "evidence": [
              "https://github.com/taffish/phylogeny-flow/blob/26c89aa7c51e24cf39d728179d6805b45c6d8507/src/main.taf#L280-L295"
            ]
          },
          {
            "key": "select-fasttree",
            "severity": "error",
            "doc": "Select the tree engine for this usage.",
            "assert": {
              "op": "eq",
              "ref": {
                "input": "tree_engine"
              },
              "value": "fasttree"
            },
            "evidence": [
              "https://github.com/taffish/phylogeny-flow/blob/26c89aa7c51e24cf39d728179d6805b45c6d8507/src/main.taf#L826-L917"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Use a plain-text FASTA of at least four unaligned homologous plant protein records. Choose a fresh relative directory.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "input"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/classroom-leaf-proteins.fa"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "teaching-raw-fasttree"
              },
              {
                "ref": {
                  "input": "tree_engine"
                },
                "value": "fasttree"
              }
            ]
          },
          {
            "key": "format-gallery",
            "doc": "Render the primary fan layout for a plant protein tree. The disposable teaching directory named here should be new and empty of prior work.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "input"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/classroom-leaf-proteins.fa"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "leaf-fast-gallery"
              },
              {
                "ref": {
                  "input": "tree_engine"
                },
                "value": "fasttree"
              },
              {
                "ref": {
                  "input": "aligner"
                },
                "value": "clustalo"
              },
              {
                "ref": {
                  "input": "plot_tree"
                },
                "value": "true"
              },
              {
                "ref": {
                  "input": "plot_layout"
                },
                "value": "fan"
              },
              {
                "ref": {
                  "input": "plot_formats"
                },
                "value": "png,svg"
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
          "newick",
          "prepared-input",
          "alignment-products",
          "model-support",
          "fasttree-files",
          "plot-files",
          "html-report",
          "provenance",
          "replace-managed",
          "diagnostics"
        ],
        "evidence": [
          "https://github.com/taffish/phylogeny-flow/blob/26c89aa7c51e24cf39d728179d6805b45c6d8507/docs/help.md#L17-L38",
          "https://github.com/taffish/phylogeny-flow/blob/26c89aa7c51e24cf39d728179d6805b45c6d8507/src/main.taf#L743-L789",
          "https://github.com/taffish/phylogeny-flow/blob/26c89aa7c51e24cf39d728179d6805b45c6d8507/src/main.taf#L826-L917"
        ]
      },
      {
        "key": "aligned-iqtree",
        "level": "basic",
        "kind": "analysis",
        "label": "Infer a model-based tree from an alignment",
        "doc": "Select a ready-made aligned teaching FASTA to skip the alignment step. IQ-TREE supports explicit model and support settings. The canonical result is 03_results/tree/tree.nwk.",
        "context": {
          "stdin": "unused",
          "doc": "Choose a FASTA file. The Flow reads its input from that file."
        },
        "inputs": [
          {
            "input": "alignment"
          },
          {
            "input": "outdir"
          },
          {
            "input": "seq_type"
          },
          {
            "input": "aligner"
          },
          {
            "input": "trimmer"
          },
          {
            "input": "tree_engine"
          },
          {
            "input": "model"
          },
          {
            "input": "bootstrap"
          },
          {
            "input": "alrt"
          },
          {
            "input": "threads"
          },
          {
            "input": "seed"
          },
          {
            "input": "sanitize_ids"
          },
          {
            "input": "plot_tree"
          },
          {
            "input": "plot_layout"
          },
          {
            "input": "plot_formats"
          },
          {
            "input": "force"
          }
        ],
        "common": [
          {
            "input": "alignment"
          },
          {
            "input": "outdir"
          },
          {
            "input": "tree_engine"
          }
        ],
        "rules": [
          {
            "key": "select-aligned",
            "severity": "error",
            "doc": "Select the input source for this usage.",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "alignment"
              }
            },
            "evidence": [
              "https://github.com/taffish/phylogeny-flow/blob/26c89aa7c51e24cf39d728179d6805b45c6d8507/src/main.taf#L280-L295"
            ]
          },
          {
            "key": "select-iqtree",
            "severity": "error",
            "doc": "Select the tree engine for this usage.",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "tree_engine"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "tree_engine"
                  },
                  "value": "iqtree"
                }
              ]
            },
            "evidence": [
              "https://github.com/taffish/phylogeny-flow/blob/26c89aa7c51e24cf39d728179d6805b45c6d8507/src/main.taf#L826-L917"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Use an existing equal-length alignment of at least four homologous plant records. Choose a fresh relative directory.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "alignment"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/classroom-plant-aligned.fa"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "teaching-aligned-iqtree"
              }
            ]
          },
          {
            "key": "no-plots",
            "doc": "Use a prepared plant DNA alignment with simple unique labels, keep its columns and skip plotting. The report and Newick tree will still be written.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "alignment"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/classroom-plant-aligned.fa"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "plant-aligned-no-plots"
              },
              {
                "ref": {
                  "input": "seq_type"
                },
                "value": "dna"
              },
              {
                "ref": {
                  "input": "aligner"
                },
                "value": "none"
              },
              {
                "ref": {
                  "input": "trimmer"
                },
                "value": "none"
              },
              {
                "ref": {
                  "input": "sanitize_ids"
                },
                "value": "false"
              },
              {
                "ref": {
                  "input": "plot_tree"
                },
                "value": "false"
              }
            ]
          }
        ],
        "results": [
          "run-tree",
          "newick",
          "prepared-input",
          "alignment-products",
          "model-support",
          "iq-files",
          "plot-files",
          "html-report",
          "provenance",
          "replace-managed",
          "diagnostics"
        ],
        "evidence": [
          "https://github.com/taffish/phylogeny-flow/blob/26c89aa7c51e24cf39d728179d6805b45c6d8507/docs/help.md#L17-L38",
          "https://github.com/taffish/phylogeny-flow/blob/26c89aa7c51e24cf39d728179d6805b45c6d8507/src/main.taf#L743-L789",
          "https://github.com/taffish/phylogeny-flow/blob/26c89aa7c51e24cf39d728179d6805b45c6d8507/src/main.taf#L826-L917"
        ]
      },
      {
        "key": "aligned-fasttree",
        "level": "basic",
        "kind": "analysis",
        "label": "Infer an approximate tree from an alignment",
        "doc": "Select a ready-made aligned teaching FASTA to skip the alignment step. FastTree writes an approximate tree with local support. The canonical result is 03_results/tree/tree.nwk.",
        "context": {
          "stdin": "unused",
          "doc": "Choose a FASTA file. The Flow reads its input from that file."
        },
        "inputs": [
          {
            "input": "alignment"
          },
          {
            "input": "outdir"
          },
          {
            "input": "seq_type"
          },
          {
            "input": "aligner"
          },
          {
            "input": "trimmer"
          },
          {
            "input": "tree_engine"
          },
          {
            "input": "model"
          },
          {
            "input": "bootstrap"
          },
          {
            "input": "alrt"
          },
          {
            "input": "threads"
          },
          {
            "input": "seed"
          },
          {
            "input": "sanitize_ids"
          },
          {
            "input": "plot_tree"
          },
          {
            "input": "plot_layout"
          },
          {
            "input": "plot_formats"
          },
          {
            "input": "force"
          }
        ],
        "common": [
          {
            "input": "alignment"
          },
          {
            "input": "outdir"
          },
          {
            "input": "tree_engine"
          }
        ],
        "rules": [
          {
            "key": "select-aligned",
            "severity": "error",
            "doc": "Select the input source for this usage.",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "alignment"
              }
            },
            "evidence": [
              "https://github.com/taffish/phylogeny-flow/blob/26c89aa7c51e24cf39d728179d6805b45c6d8507/src/main.taf#L280-L295"
            ]
          },
          {
            "key": "select-fasttree",
            "severity": "error",
            "doc": "Select the tree engine for this usage.",
            "assert": {
              "op": "eq",
              "ref": {
                "input": "tree_engine"
              },
              "value": "fasttree"
            },
            "evidence": [
              "https://github.com/taffish/phylogeny-flow/blob/26c89aa7c51e24cf39d728179d6805b45c6d8507/src/main.taf#L826-L917"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Use an existing equal-length alignment of at least four homologous plant records. Choose a fresh relative directory.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "alignment"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/classroom-plant-aligned.fa"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "teaching-aligned-fasttree"
              },
              {
                "ref": {
                  "input": "tree_engine"
                },
                "value": "fasttree"
              }
            ]
          }
        ],
        "results": [
          "run-tree",
          "newick",
          "prepared-input",
          "alignment-products",
          "model-support",
          "fasttree-files",
          "plot-files",
          "html-report",
          "provenance",
          "replace-managed",
          "diagnostics"
        ],
        "evidence": [
          "https://github.com/taffish/phylogeny-flow/blob/26c89aa7c51e24cf39d728179d6805b45c6d8507/docs/help.md#L17-L38",
          "https://github.com/taffish/phylogeny-flow/blob/26c89aa7c51e24cf39d728179d6805b45c6d8507/src/main.taf#L743-L789",
          "https://github.com/taffish/phylogeny-flow/blob/26c89aa7c51e24cf39d728179d6805b45c6d8507/src/main.taf#L826-L917"
        ]
      }
    ],
    "results": [
      {
        "key": "run-tree",
        "label": "Find the run outputs",
        "doc": "The new or reused --outdir contains 00_inputs/, 01_logs/, 02_intermediate/, 03_results/, 04_reports/ and run.manifest.json. Failed runs may leave partial output.",
        "kind": "directory",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/phylogeny-flow/blob/26c89aa7c51e24cf39d728179d6805b45c6d8507/src/main.taf#L393-L443"
        ],
        "output": "run_directory"
      },
      {
        "key": "newick",
        "label": "Use the canonical Newick tree",
        "doc": "Use 03_results/tree/tree.nwk as the final gene or protein tree for these records. tree.unrooted.nwk is a second copy of the same inferred tree. This release performs no outgroup rooting. Use the ID map to relate working labels to input records.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/phylogeny-flow/blob/26c89aa7c51e24cf39d728179d6805b45c6d8507/src/main.taf#L853-L905",
          "https://github.com/taffish/phylogeny-flow/blob/26c89aa7c51e24cf39d728179d6805b45c6d8507/src/main.taf#L888-L902"
        ]
      },
      {
        "key": "prepared-input",
        "label": "Recover input snapshots and labels",
        "doc": "00_inputs/ contains the original FASTA (original_sequences.fa or original_alignment.fa), normalized input.fa, sequence_id_map.tsv, parameters.tsv and input summaries. The ID map relates working labels to the first input token, full header and record order. Working FASTA and alignments remain under 02_intermediate/.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/phylogeny-flow/blob/26c89aa7c51e24cf39d728179d6805b45c6d8507/src/main.taf#L700-L733"
        ]
      },
      {
        "key": "alignment-products",
        "label": "Inspect aligned and trimmed sequences",
        "doc": "Open 03_results/alignment/aligned.fa and trimmed.fa. alignment_stats.tsv describes the initial alignment; trimming_summary.tsv records the change in column count. With trimmer none both FASTAs still exist.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/phylogeny-flow/blob/26c89aa7c51e24cf39d728179d6805b45c6d8507/src/main.taf#L791-L825"
        ]
      },
      {
        "key": "model-support",
        "label": "Read inference summaries",
        "doc": "03_results/tree/model_summary.tsv and support_summary.tsv identify the engine, model information and support settings. On the FastTree route support_summary.tsv describes local support and reports zero UFBoot and SH-aLRT replicates.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/phylogeny-flow/blob/26c89aa7c51e24cf39d728179d6805b45c6d8507/src/main.taf#L858-L917"
        ]
      },
      {
        "key": "iq-files",
        "label": "Inspect IQ-TREE outputs",
        "doc": "The Flow copies available files matching its IQ-TREE prefix into 03_results/tree/iqtree/. The exact set depends on IQ-TREE and support settings.",
        "kind": "file",
        "quantity": "unknown",
        "evidence": [
          "https://github.com/taffish/phylogeny-flow/blob/26c89aa7c51e24cf39d728179d6805b45c6d8507/src/main.taf#L850-L868"
        ],
        "when": {
          "op": "any",
          "args": [
            {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "tree_engine"
                }
              }
            },
            {
              "op": "eq",
              "ref": {
                "input": "tree_engine"
              },
              "value": "iqtree"
            }
          ]
        }
      },
      {
        "key": "fasttree-files",
        "label": "Inspect FastTree outputs",
        "doc": "03_results/tree/fasttree/fasttree.nwk and fasttree.log retain the engine result and log.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/phylogeny-flow/blob/26c89aa7c51e24cf39d728179d6805b45c6d8507/src/main.taf#L888-L919"
        ],
        "when": {
          "op": "eq",
          "ref": {
            "input": "tree_engine"
          },
          "value": "fasttree"
        }
      },
      {
        "key": "plot-files",
        "label": "Open static tree figures",
        "doc": "With plots enabled, 03_results/tree/plots/ contains the selected primary tree.* formats, tree_plot_summary.tsv, tree_tip_annotations.tsv and tree_plot_gallery.tsv. rectangular/ and circular/ hold layout-specific files. Selecting fan adds fan/. The renderer maps working IDs to original first-token labels.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/phylogeny-flow/blob/26c89aa7c51e24cf39d728179d6805b45c6d8507/src/main.taf#L923-L963",
          "https://github.com/taffish/phylogeny-flow/blob/26c89aa7c51e24cf39d728179d6805b45c6d8507/src/main.taf#L201-L236"
        ],
        "when": {
          "op": "any",
          "args": [
            {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "plot_tree"
                }
              }
            },
            {
              "op": "eq",
              "ref": {
                "input": "plot_tree"
              },
              "value": "true"
            }
          ]
        }
      },
      {
        "key": "html-report",
        "label": "Read the bilingual run report",
        "doc": "Open 04_reports/phylogeny_report.html. The standalone page includes its navigation and evidence tables. Its logo and available plot previews use data URIs for offline reading. Each plot card embeds SVG in preference to PNG. Original figure downloads and links to result files require their relative layout. PDF-only supplies files without an embedded preview. The report is also generated with plots disabled.",
        "kind": "file",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/phylogeny-flow/blob/26c89aa7c51e24cf39d728179d6805b45c6d8507/src/main.taf#L1160-L1181",
          "https://github.com/taffish/phylogeny-flow/blob/26c89aa7c51e24cf39d728179d6805b45c6d8507/src/main.taf#L201-L235",
          "https://github.com/taffish/phylogeny-flow/blob/26c89aa7c51e24cf39d728179d6805b45c6d8507/src/main.taf#L1038-L1054",
          "https://github.com/taffish/phylogeny-flow/blob/26c89aa7c51e24cf39d728179d6805b45c6d8507/src/main.taf#L1112-L1122"
        ]
      },
      {
        "key": "provenance",
        "label": "Review methods, parameters and logs",
        "doc": "04_reports/flow_summary.tsv, commands.sh, versions.tsv, methods.txt and run.manifest.json preserve the run record. 01_logs/flow.log and 01_logs/steps/ hold progress and tool diagnostics.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/phylogeny-flow/blob/26c89aa7c51e24cf39d728179d6805b45c6d8507/src/main.taf#L968-L1009"
        ]
      },
      {
        "key": "replace-managed",
        "label": "Account for replacement of prior outputs",
        "doc": "Within an existing dedicated directory --force replaces the five managed subtrees and run.manifest.json, including user files inside those subtrees. This precedes dependency availability checks.",
        "kind": "side-effect",
        "quantity": "unknown",
        "evidence": [
          "https://github.com/taffish/phylogeny-flow/blob/26c89aa7c51e24cf39d728179d6805b45c6d8507/src/main.taf#L369-L397"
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
        "label": "Read progress and completion",
        "doc": "The Flow prints progress, failures and its final completion message with the output directory to stderr. It also writes initialized run messages to 01_logs/flow.log.",
        "kind": "stderr",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/phylogeny-flow/blob/26c89aa7c51e24cf39d728179d6805b45c6d8507/src/main.taf#L72-L88",
          "https://github.com/taffish/phylogeny-flow/blob/26c89aa7c51e24cf39d728179d6805b45c6d8507/src/main.taf#L1221-L1224"
        ]
      }
    ],
    "coverage": {
      "rules": "partial",
      "scenarios": "partial",
      "results": "partial",
      "bindings": "partial",
      "basis": "Four usages cover the two input sources and the two inference engines. Structured rules cover source selection, permissible explicit aligner skipping, numeric bounds and dedicated output names. File existence, homologous input, content count and equal alignment row lengths are runtime or scientific conditions. The format list grammar and downstream model support are documented; no generic runner portability or scientific validation is claimed. The ten default-empty stage blocks are manual native syntax. Executed stage commands are recorded in 04_reports/commands.sh; the run manifest summarizes named parameters and outputs."
    }
  }
}
