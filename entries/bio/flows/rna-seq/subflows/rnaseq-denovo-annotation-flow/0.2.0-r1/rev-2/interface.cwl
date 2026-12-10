{
  "cwlVersion": "v1.2",
  "$namespaces": {
    "taffish": "https://taffish.com/ns/cwl#"
  },
  "taffish:profile": "help-v1-draft5",
  "taffish:app": {
    "name": "rnaseq-denovo-annotation-flow",
    "command": "taf-rnaseq-denovo-annotation-flow",
    "version": "0.2.0-r1",
    "repository": "https://github.com/taffish/rnaseq-denovo-annotation-flow"
  },
  "taffish:revision": 2,
  "taffish:status": "ready",
  "taffish:entryCoverage": "complete",
  "taffish:entryBasis": "The fixed release declares one public Flow command with a single transcript FASTA input.",
  "taffish:baseLanguage": "en",
  "class": "CommandLineTool",
  "id": "#main",
  "baseCommand": [
    "taf-rnaseq-denovo-annotation-flow"
  ],
  "label": "Annotate assembled transcripts and inspect optional homology evidence",
  "doc": "Supply a transcript FASTA and dedicated output directory. With a local protein FASTA the Flow supplies similarity evidence; with a matching GO map it can also emit enrichment inputs in transcript-ID space. Check the input, predicted-protein, rank-1 subject and transferred-term counts separately in 04_reports/annotation_summary.tsv. Use the native launcher for help, version and --compile. The five optional native step blocks default to empty. To enter a manual block use its exact @step-name: spelling, write the native tokens, then close with @: before another Flow option. A misspelled block can leave the generated child calls unchanged. Without the closing delimiter a later --threads value can reach the child while the Flow keeps its default. Inspect the versioned launcher’s --compile output if using a manual block.\n\nTo pass extra arguments on the native Flow command line, add @NAME: followed by the child arguments and close the block with @:. Use the matching package version and command below for option help. The Flow supplies its own inputs, outputs and step settings. These slots are manual and have no typed CWL input. Omitting a block passes no extra arguments for that slot. A block takes effect only when its step runs.\n@seqkit-transcript-stats-step: → seqkit 2.13.0-r2 / seqkit stats\n@transdecoder-longorfs-step: → transdecoder 6.0.0-r1 / TransDecoder.LongOrfs\n@transdecoder-predict-step: → transdecoder 6.0.0-r1 / TransDecoder.Predict\n@diamond-makedb-step: → diamond 2.2.1-r1 / diamond makedb\n@diamond-blastp-step: → diamond 2.2.1-r1 / diamond blastp",
  "inputs": [
    {
      "id": "transcripts",
      "type": "File",
      "label": "Assembled transcript sequences",
      "doc": "Purpose: Select the transcripts whose identifiers will anchor the coding and annotation tables.\nValue: One readable plain-text nucleotide FASTA. Use distinct nonempty first header tokens; a space or tab ends each ID. An upstream assembly can supply 03_results/transcripts/assembled_transcripts.filtered.fa.\nIf omitted: Required for every use.\nConditions: The initial test looks for a line starting with >. A later pass rejects an empty or repeated ID. Supply records with usable sequences. The run needs nonempty coding products from the collection; individual transcripts may have no predicted protein and then have no row in the annotation table.\nExample: Copy this release’s testdata/transcripts.fa into fixtures/transcripts.fa for the teaching example.",
      "inputBinding": {
        "position": 1,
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
      "label": "Dedicated output directory",
      "doc": "Purpose: Collect the run, including the copied inputs, annotation tables, reports and provenance, under one directory.\nValue: A fresh directory name or path, resolved from the launch directory. Use a writable relative path inside the CWL working area for the Directory output.\nIf omitted: Required for every use.\nConditions: The wrapper rejects an empty string, dot, double dot and the filesystem root. An existing path is refused by default. With force the five managed directories and root manifest are removed before later content checks.\nExample: leaf-annotation-go is a separate directory for the teaching GO run.",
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
      "label": "Threads for local database work",
      "doc": "Purpose: Choose the thread count passed to DIAMOND when the protein reference is supplied.\nValue: A positive whole number of threads.\nIf omitted: The native default is 2.\nConditions: The wrapper checks this value in all modes. It passes threads to both database construction and protein search. Its two TransDecoder commands and its SeqKit statistics command have no thread option in this release.\nExample: 1 runs the small reference example with one DIAMOND thread.",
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
      "id": "protein_db",
      "type": "File?",
      "label": "Local reference protein FASTA",
      "doc": "Purpose: Attach protein similarity evidence to the annotation tables.\nValue: One readable, plain-text protein FASTA. Supply the source FASTA itself; the Flow creates its local DIAMOND database under 02_intermediate/similarity. The first token of each reference header supplies its subject ID.\nIf omitted: Coding prediction still runs. The search steps write skip logs, protein_hits.tsv has a header and each mapped predicted protein is reported as no_hit.\nConditions: Required when a GO map is supplied. Use the same subject IDs in both resources; no reference is downloaded. A search with zero hits is also possible. Check the resource provenance before interpreting a match.\nExample: Copy this release’s teaching reference testdata/protein_db.faa to fixtures/protein_db.faa.",
      "inputBinding": {
        "position": 4,
        "prefix": "--protein-db"
      },
      "taffish:cli": {
        "long": "--protein-db",
        "origin": "local"
      },
      "taffish:inputRole": "input-path"
    },
    {
      "id": "db_type",
      "type": "string?",
      "label": "Override for the search engine name",
      "doc": "Purpose: Select the effective search engine ahead of the search-engine option.\nValue: The supported nonempty name is diamond; it is case-sensitive.\nIf omitted: Without a nonempty override the Flow uses --search-engine, whose native default is diamond.\nConditions: A nonempty db-type takes precedence independently of option order. The wrapper checks the effective engine even when protein-db is absent. mmseqs2 and blast are reserved in this release.\nExample: diamond in the homology example chooses the supported engine explicitly.",
      "inputBinding": {
        "position": 5,
        "prefix": "--db-type"
      },
      "taffish:cli": {
        "long": "--db-type",
        "origin": "local"
      }
    },
    {
      "id": "search_engine",
      "type": "string?",
      "label": "Search engine when no db-type override is set",
      "doc": "Purpose: Name the engine for the optional protein comparison.\nValue: Use diamond for this release.\nIf omitted: The native default is diamond.\nConditions: When --db-type is nonempty its value determines the effective engine. Without an override the wrapper rejects blast, mmseqs2, an empty value or another engine name. The search still requires a protein FASTA.\nExample: diamond in the GO transfer example explicitly names the same engine as the default.",
      "inputBinding": {
        "position": 6,
        "prefix": "--search-engine"
      },
      "taffish:cli": {
        "long": "--search-engine",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "diamond"
      }
    },
    {
      "id": "evalue",
      "type": "string?",
      "label": "E-value threshold passed to the search",
      "doc": "Purpose: Pass a significance threshold to DIAMOND when comparing predicted proteins with the reference.\nValue: A numeric E-value token in a spelling understood by DIAMOND. Scientific notation is accepted by the release examples. The form preserves its textual spelling.\nIf omitted: The native default is 1e-5.\nConditions: The Flow supplies this token only when a protein database is given. It records the text in the manifest without validating the numerical range itself. Read the reported evalue in the hits table when interpreting a match.\nExample: 1e-3 is the token used with the packaged teaching inputs in the release smoke test.",
      "inputBinding": {
        "position": 7,
        "prefix": "--evalue"
      },
      "taffish:cli": {
        "long": "--evalue",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "1e-5"
      }
    },
    {
      "id": "max_target_seqs",
      "type": "int?",
      "label": "Maximum reference targets per predicted protein",
      "doc": "Purpose: Limit the number of reference targets reported for each query in the protein comparison.\nValue: A positive whole number of target sequences per predicted protein.\nIf omitted: The native default is 1.\nConditions: The wrapper checks the number in every mode; the search consumes it only with a reference. With multiple hits protein_hits.tsv preserves the reported order and assigns rank within each protein. Only the first-ranked subject is used in the transcript annotation and GO transfer.\nExample: 2 keeps room for a second reported target in the homology example.",
      "inputBinding": {
        "position": 8,
        "prefix": "--max-target-seqs"
      },
      "taffish:cli": {
        "long": "--max-target-seqs",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "1"
      }
    },
    {
      "id": "min_orf_aa",
      "type": "int?",
      "label": "Minimum candidate coding length",
      "doc": "Purpose: Set the minimum length supplied to the coding prediction step.\nValue: A positive whole number of amino acids.\nIf omitted: The native default is 50.\nConditions: Every mode runs coding prediction and requires nonempty predicted products. The released teaching transcripts are only 129 and 144 nucleotides. Their working example in tests/smoke.sh explicitly sets this option.\nExample: 10 is the release fixture setting used by the three teaching examples.",
      "inputBinding": {
        "position": 9,
        "prefix": "--min-orf-aa"
      },
      "taffish:cli": {
        "long": "--min-orf-aa",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "50"
      }
    },
    {
      "id": "go_map",
      "type": "File?",
      "label": "Reference-subject to GO mapping",
      "doc": "Purpose: Associate GO terms from the retained subject with predicted transcript IDs and request enrichment input files.\nValue: A tab-separated file with exact headers subject_id and go_id and at least one nonblank data row. Optional go_name or term_name and namespace or ontology supply display labels. One subject-term pair per row.\nIf omitted: No GO transfer is attempted. The two gene-set files are absent.\nConditions: Requires --protein-db. Supply nonempty IDs matching the first tokens in the reference FASTA. Duplicate subject-term pairs keep their first record. A valid input map alone does not guarantee the release will generate a GMT or background: at least one first-ranked subject must transfer a term.\nExample: Copy this release’s testdata/go_map.tsv to fixtures/go_map.tsv together with its matching teaching reference.",
      "inputBinding": {
        "position": 10,
        "prefix": "--go-map"
      },
      "taffish:cli": {
        "long": "--go-map",
        "origin": "local"
      },
      "taffish:inputRole": "input-path"
    },
    {
      "id": "id_prefix",
      "type": "string?",
      "label": "Recorded label prefix",
      "doc": "Purpose: Record a project label in the input validation log and run manifest.\nValue: A text value.\nIf omitted: The native default is denovo.\nConditions: The ID mapping writes the transcript ID unchanged into denovo_feature_id. This release does not prepend the label. Match downstream tables using the transcript IDs in id_mapping.tsv.\nExample: leaf is a project label; the output feature ID of transcript txA remains txA.",
      "inputBinding": {
        "position": 11,
        "prefix": "--id-prefix"
      },
      "taffish:cli": {
        "long": "--id-prefix",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "denovo"
      }
    },
    {
      "id": "force",
      "type": "boolean?",
      "label": "Replace this directory’s managed outputs",
      "doc": "Purpose: Allow a rerun in an existing, dedicated output directory.\nValue: A presence switch without a value.\nIf omitted: An existing output destination is refused.\nConditions: Force removes 00_inputs, 01_logs, 02_intermediate, 03_results, 04_reports and run.manifest.json inside the chosen directory, including any files under those subtrees. Other top-level files remain. Map and ID validation can still fail after replacement.\nExample: Enable force only when replacing a previous classroom run in leaf-annotation-refresh.",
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
      "label": "Complete annotation run",
      "doc": "The --outdir directory under the CWL working area.",
      "outputBinding": {
        "glob": "$(inputs.outdir)"
      }
    }
  ],
  "taffish:streams": {
    "stderr": {
      "role": "diagnostic",
      "doc": "Progress, skip notices, failure and output-location messages."
    }
  },
  "taffish:coverage": {
    "inputs": "partial",
    "outputs": "partial",
    "missingInputs": [
      "Native launcher controls -h/--help, -v/--version, --compile and -- are used manually.",
      "@seqkit-transcript-stats-step: ... @: passes native arguments to the SeqKit stats call, after its fixed -a -T options and before the copied transcript FASTA.",
      "@transdecoder-longorfs-step: ... @: passes native arguments to the LongOrfs call, before its fixed -t, -m and output arguments.",
      "@transdecoder-predict-step: ... @: passes native arguments to the Predict call, before its fixed -t argument and prediction options.",
      "@diamond-makedb-step: ... @: passes native arguments to DIAMOND makedb, before its fixed --in argument and only when the protein FASTA was supplied.",
      "@diamond-blastp-step: ... @: passes native arguments to DIAMOND blastp, before its fixed --db argument and only when the protein FASTA was supplied."
    ],
    "missingOutputs": [
      "Individual tables and optional outputs are retained within run_directory."
    ],
    "basis": "All twelve ordinary options are bound, including the explicit db-type override and force. Data validity and the actual presence of transferable hits are determined from the files. Manual blocks use ordered argument tokens and explicit delimiters. Each is documented at its actual child invocation."
  },
  "taffish:verification": [
    {
      "kind": "documentation",
      "result": "pass",
      "scope": [
        "Compared the published Flow, help, source and teaching fixture identity for option precedence, input relationships, table rows and conditional output denominators.",
        "Compared the five native manual blocks, their tool-call positions and log statements with the exact release. The reference-free route skips both database calls."
      ],
      "evidence": "https://github.com/taffish/rnaseq-denovo-annotation-flow/blob/b86edc3dff7e51027fb887f1a356b5b9c950b786/src/main.taf",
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
        "doc": "Choose a dedicated output path.",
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
          "https://github.com/taffish/rnaseq-denovo-annotation-flow/blob/b86edc3dff7e51027fb887f1a356b5b9c950b786/src/main.taf#L160-L162"
        ]
      },
      {
        "key": "effective-engine",
        "severity": "error",
        "doc": "Select diamond with the effective engine selector. Nonempty db-type takes precedence.",
        "assert": {
          "op": "any",
          "args": [
            {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "db_type"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "db_type"
                  },
                  "value": "diamond"
                }
              ]
            },
            {
              "op": "all",
              "args": [
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "db_type"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "db_type"
                      },
                      "value": ""
                    }
                  ]
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "search_engine"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "search_engine"
                      },
                      "value": "diamond"
                    }
                  ]
                }
              ]
            }
          ]
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-annotation-flow/blob/b86edc3dff7e51027fb887f1a356b5b9c950b786/src/main.taf#L152-L158",
          "https://github.com/taffish/rnaseq-denovo-annotation-flow/blob/b86edc3dff7e51027fb887f1a356b5b9c950b786/src/main.taf#L34-L47"
        ]
      },
      {
        "key": "go-needs-reference",
        "severity": "error",
        "doc": "A subject-to-GO table requires the matching reference protein FASTA.",
        "assert": {
          "op": "defined",
          "ref": {
            "input": "protein_db"
          }
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-annotation-flow/blob/b86edc3dff7e51027fb887f1a356b5b9c950b786/src/main.taf#L180-L188"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "go_map"
          }
        }
      },
      {
        "key": "positive-threads",
        "severity": "error",
        "doc": "Provide a positive whole number.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "threads"
          },
          "value": 1
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-annotation-flow/blob/b86edc3dff7e51027fb887f1a356b5b9c950b786/src/main.taf#L137-L140"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "threads"
          }
        }
      },
      {
        "key": "positive-min-orf-aa",
        "severity": "error",
        "doc": "Provide a positive whole number.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "min_orf_aa"
          },
          "value": 1
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-annotation-flow/blob/b86edc3dff7e51027fb887f1a356b5b9c950b786/src/main.taf#L142-L145"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "min_orf_aa"
          }
        }
      },
      {
        "key": "positive-max-target-seqs",
        "severity": "error",
        "doc": "Provide a positive whole number.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "max_target_seqs"
          },
          "value": 1
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-annotation-flow/blob/b86edc3dff7e51027fb887f1a356b5b9c950b786/src/main.taf#L147-L150"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "max_target_seqs"
          }
        }
      }
    ],
    "scenarios": [
      {
        "key": "coding-only",
        "label": "Inspect coding predictions without a reference",
        "level": "basic",
        "kind": "analysis",
        "doc": "Choose this mode when only assembled transcript FASTA is available. Supply the file and a dedicated destination. The coding files and mapping table are produced; the similarity table contains its header, prediction rows are marked no_hit and no gene-set files are created.",
        "context": {
          "stdin": "unused",
          "doc": "Use readable named files. The Flow does not consume sequence data or mappings from stdin."
        },
        "inputs": [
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
            "input": "protein_db"
          },
          {
            "input": "db_type"
          },
          {
            "input": "search_engine"
          },
          {
            "input": "evalue"
          },
          {
            "input": "max_target_seqs"
          },
          {
            "input": "min_orf_aa"
          },
          {
            "input": "go_map"
          },
          {
            "input": "id_prefix"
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
            "input": "outdir"
          }
        ],
        "rules": [
          {
            "key": "omit-reference",
            "severity": "error",
            "doc": "Leave the protein FASTA unset for coding prediction only.",
            "assert": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "protein_db"
                }
              }
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-denovo-annotation-flow/blob/b86edc3dff7e51027fb887f1a356b5b9c950b786/src/main.taf#L173-L178"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Copy the released testdata/transcripts.fa into fixtures/. Its two short teaching records use the explicit fixture length setting from tests/smoke.sh. Use a fresh directory and leave the reference inputs unset.",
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
                  "input": "min_orf_aa"
                },
                "value": 10
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "leaf-annotation-coding"
              }
            ]
          },
          {
            "key": "refresh-label",
            "doc": "Reuse the same copied teaching transcripts. Choose an existing disposable run directory, request managed-output replacement and record the label leaf. Check id_mapping.tsv for the original transcript identifiers.",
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
                  "input": "min_orf_aa"
                },
                "value": 10
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "leaf-annotation-refresh"
              },
              {
                "ref": {
                  "input": "id_prefix"
                },
                "value": "leaf"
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
          "coding",
          "hits",
          "id-tables",
          "metrics",
          "provenance",
          "messages",
          "replacement"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-annotation-flow/blob/b86edc3dff7e51027fb887f1a356b5b9c950b786/docs/help.md",
          "https://github.com/taffish/rnaseq-denovo-annotation-flow/blob/b86edc3dff7e51027fb887f1a356b5b9c950b786/tests/smoke.sh",
          "https://github.com/taffish/rnaseq-denovo-annotation-flow/blob/b86edc3dff7e51027fb887f1a356b5b9c950b786/src/main.taf#L522-L545"
        ]
      },
      {
        "key": "homology",
        "label": "Attach similarity evidence from a local protein FASTA",
        "level": "basic",
        "kind": "analysis",
        "doc": "Choose this mode when a compatible protein FASTA is available without a subject-to-GO table. Supply both FASTAs and a dedicated destination. Read the per-protein evidence and transcript annotation; no GO enrichment files are generated.",
        "context": {
          "stdin": "unused",
          "doc": "Use readable named files. The Flow does not consume sequence data or mappings from stdin."
        },
        "inputs": [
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
            "input": "protein_db"
          },
          {
            "input": "db_type"
          },
          {
            "input": "search_engine"
          },
          {
            "input": "evalue"
          },
          {
            "input": "max_target_seqs"
          },
          {
            "input": "min_orf_aa"
          },
          {
            "input": "go_map"
          },
          {
            "input": "id_prefix"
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
            "input": "outdir"
          },
          {
            "input": "protein_db"
          }
        ],
        "rules": [
          {
            "key": "supply-reference",
            "severity": "error",
            "doc": "Supply a local protein reference for this use.",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "protein_db"
              }
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-denovo-annotation-flow/blob/b86edc3dff7e51027fb887f1a356b5b9c950b786/src/main.taf#L173-L178"
            ]
          },
          {
            "key": "omit-go-map",
            "severity": "error",
            "doc": "Leave GO map unset to inspect the homology evidence only.",
            "assert": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "go_map"
                }
              }
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-denovo-annotation-flow/blob/b86edc3dff7e51027fb887f1a356b5b9c950b786/src/main.taf#L180-L188"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Copy the fixed release files testdata/transcripts.fa and testdata/protein_db.faa to fixtures/. Use the fixture length setting shown in the tagged smoke test. Read the reported first subject for each predicted protein.",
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
                  "input": "min_orf_aa"
                },
                "value": 10
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "leaf-annotation-hits"
              },
              {
                "ref": {
                  "input": "protein_db"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/protein_db.faa"
                }
              }
            ]
          },
          {
            "key": "reported-targets",
            "doc": "Use the same two packaged teaching files. Set the supported engine override, one thread and a target cap of two. A second reported hit stays in protein_hits.tsv and is not used by the first-rank annotation join.",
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
                  "input": "min_orf_aa"
                },
                "value": 10
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "leaf-annotation-ranked"
              },
              {
                "ref": {
                  "input": "protein_db"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/protein_db.faa"
                }
              },
              {
                "ref": {
                  "input": "threads"
                },
                "value": 1
              },
              {
                "ref": {
                  "input": "db_type"
                },
                "value": "diamond"
              },
              {
                "ref": {
                  "input": "max_target_seqs"
                },
                "value": 2
              }
            ]
          }
        ],
        "results": [
          "tree",
          "coding",
          "hits",
          "id-tables",
          "metrics",
          "provenance",
          "messages",
          "replacement"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-annotation-flow/blob/b86edc3dff7e51027fb887f1a356b5b9c950b786/docs/help.md",
          "https://github.com/taffish/rnaseq-denovo-annotation-flow/blob/b86edc3dff7e51027fb887f1a356b5b9c950b786/tests/smoke.sh",
          "https://github.com/taffish/rnaseq-denovo-annotation-flow/blob/b86edc3dff7e51027fb887f1a356b5b9c950b786/src/main.taf#L487-L593"
        ]
      },
      {
        "key": "go-transfer",
        "label": "Map matched subjects to transcript-level GO sets",
        "level": "basic",
        "kind": "analysis",
        "doc": "Choose this mode when the local protein reference and an ID-compatible subject-to-GO mapping are both available. Inspect gene_set_status and the two optional result paths after matching. The enrichment files appear only for at least one transferable first-ranked subject.",
        "context": {
          "stdin": "unused",
          "doc": "Use readable named files. The Flow does not consume sequence data or mappings from stdin."
        },
        "inputs": [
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
            "input": "protein_db"
          },
          {
            "input": "db_type"
          },
          {
            "input": "search_engine"
          },
          {
            "input": "evalue"
          },
          {
            "input": "max_target_seqs"
          },
          {
            "input": "min_orf_aa"
          },
          {
            "input": "go_map"
          },
          {
            "input": "id_prefix"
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
            "input": "outdir"
          },
          {
            "input": "protein_db"
          },
          {
            "input": "go_map"
          }
        ],
        "rules": [
          {
            "key": "supply-go-map",
            "severity": "error",
            "doc": "Supply the compatible subject-to-GO map for this use.",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "go_map"
              }
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-denovo-annotation-flow/blob/b86edc3dff7e51027fb887f1a356b5b9c950b786/src/main.taf#L180-L188"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Copy all three release testdata files into fixtures/ unchanged. The packaged go_map.tsv uses subject IDs protA and protB from the matching protein reference. Use the fixture length setting and a fresh destination.",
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
                  "input": "min_orf_aa"
                },
                "value": 10
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "leaf-annotation-go"
              },
              {
                "ref": {
                  "input": "protein_db"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/protein_db.faa"
                }
              },
              {
                "ref": {
                  "input": "go_map"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/go_map.tsv"
                }
              }
            ]
          },
          {
            "key": "release-threshold",
            "doc": "Use the same three files. Request the release smoke threshold as text and explicitly select diamond. Examine annotation_summary.tsv for both the number of terms supplied and the number of sets actually written.",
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
                  "input": "min_orf_aa"
                },
                "value": 10
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "leaf-annotation-receipt"
              },
              {
                "ref": {
                  "input": "protein_db"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/protein_db.faa"
                }
              },
              {
                "ref": {
                  "input": "go_map"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/go_map.tsv"
                }
              },
              {
                "ref": {
                  "input": "search_engine"
                },
                "value": "diamond"
              },
              {
                "ref": {
                  "input": "evalue"
                },
                "value": "1e-3"
              }
            ]
          }
        ],
        "results": [
          "tree",
          "coding",
          "hits",
          "id-tables",
          "sets",
          "metrics",
          "provenance",
          "messages",
          "replacement"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-annotation-flow/blob/b86edc3dff7e51027fb887f1a356b5b9c950b786/docs/help.md",
          "https://github.com/taffish/rnaseq-denovo-annotation-flow/blob/b86edc3dff7e51027fb887f1a356b5b9c950b786/tests/smoke.sh",
          "https://github.com/taffish/rnaseq-denovo-annotation-flow/blob/b86edc3dff7e51027fb887f1a356b5b9c950b786/src/main.taf#L614-L693"
        ]
      }
    ],
    "results": [
      {
        "key": "tree",
        "label": "Collect the run directory",
        "doc": "The explicit --outdir is the Directory output. It contains 00_inputs, 01_logs, 02_intermediate, 03_results, 04_reports and run.manifest.json. A failed run may leave intermediate files.",
        "kind": "directory",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-annotation-flow/blob/b86edc3dff7e51027fb887f1a356b5b9c950b786/src/main.taf#L190-L243"
        ],
        "output": "run_directory"
      },
      {
        "key": "coding",
        "label": "Find the candidate coding products",
        "doc": "03_results/coding/longest_orfs.pep holds the longest-ORF step candidates. cds.fa and proteins.fa contain the predicted coding sequences and peptides. Nonempty outputs and at least one protein-map row are required for a successful run. Individual input transcripts can still lack any predicted product. 04_reports/transcript_stats.tsv summarizes the full input FASTA.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-annotation-flow/blob/b86edc3dff7e51027fb887f1a356b5b9c950b786/src/main.taf#L385-L445",
          "https://github.com/taffish/rnaseq-denovo-annotation-flow/blob/b86edc3dff7e51027fb887f1a356b5b9c950b786/src/main.taf#L447-L485"
        ]
      },
      {
        "key": "hits",
        "label": "Read the complete protein-hit evidence",
        "doc": "03_results/annotation/protein_hits.tsv has fourteen columns. Rank starts at 1 per predicted protein in raw DIAMOND output order. When the search is skipped or produces no hits the header remains. 02_intermediate/similarity/protein_hits.raw.tsv and 01_logs/steps/04_diamond_blastp.log distinguish an empty search from a skipped step.",
        "kind": "file",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-annotation-flow/blob/b86edc3dff7e51027fb887f1a356b5b9c950b786/src/main.taf#L487-L557"
        ]
      },
      {
        "key": "id-tables",
        "label": "Follow transcript IDs and annotation status",
        "doc": "03_results/annotation/transcript_annotation.tsv has a row for each mapped predicted protein. It records its first-ranked subject, alignment statistics, semicolon-separated GO terms when available, and no_hit, homology_hit or homology_hit_with_go. Input transcripts with no predicted protein have no row. id_mapping.tsv carries transcript_id through unchanged as denovo_feature_id, even when id-prefix was set. Compare 02_intermediate/transcript_ids.tsv and protein_map.tsv when checking coverage.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-annotation-flow/blob/b86edc3dff7e51027fb887f1a356b5b9c950b786/src/main.taf#L547-L605",
          "https://github.com/taffish/rnaseq-denovo-annotation-flow/blob/b86edc3dff7e51027fb887f1a356b5b9c950b786/src/main.taf#L279-L303"
        ]
      },
      {
        "key": "sets",
        "label": "Check whether enrichment files were created",
        "doc": "03_results/gene_sets/denovo_go.gmt and denovo_background.tsv are created together only if at least one retained subject transfers a term. GMT members are distinct transcript IDs per term. The background file starts with gene_id and contains distinct transcript IDs from the full protein map, including those without a reference hit or GO term. Look for generated or skipped in 04_reports/annotation_summary.tsv and nullable output paths in run.manifest.json.",
        "kind": "file",
        "quantity": "zero-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-annotation-flow/blob/b86edc3dff7e51027fb887f1a356b5b9c950b786/src/main.taf#L620-L681",
          "https://github.com/taffish/rnaseq-denovo-annotation-flow/blob/b86edc3dff7e51027fb887f1a356b5b9c950b786/src/main.taf#L691-L720",
          "https://github.com/taffish/rnaseq-denovo-annotation-flow/blob/b86edc3dff7e51027fb887f1a356b5b9c950b786/src/main.taf#L781-L790"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "go_map"
          }
        }
      },
      {
        "key": "metrics",
        "label": "Interpret the report denominators",
        "doc": "04_reports/annotation_summary.tsv counts all input transcript headers, predicted protein rows, rank-1 hit rows per protein, distinct transcripts with hits or transferred GO terms, and sets/background produced. go_term_count counts distinct terms in the normalized input map; it can be positive when gene_set_count and background_count are zero. Compare protein_hits.tsv and transcript_annotation.tsv with the normalized map. 04_reports/flow_summary.tsv records selected run metrics and is a different table.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-annotation-flow/blob/b86edc3dff7e51027fb887f1a356b5b9c950b786/src/main.taf#L691-L736"
        ]
      },
      {
        "key": "provenance",
        "label": "Verify resources and run records",
        "doc": "00_inputs/annotation_inputs.tsv records paths and cksum values (CRC and byte length) for the copied inputs, or none for unused optional inputs. Open 02_intermediate/go_map.normalized.tsv, 04_reports/commands.sh, versions.tsv, methods.txt and the root run.manifest.json for the evidence and settings. A similarity match and transferred GO terms require biological interpretation. The manual blocks are inserted into both the planned child calls and the command log. The two DIAMOND calls are skipped without the reference FASTA. Close each block before returning to Flow options.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-annotation-flow/blob/b86edc3dff7e51027fb887f1a356b5b9c950b786/src/main.taf#L245-L277",
          "https://github.com/taffish/rnaseq-denovo-annotation-flow/blob/b86edc3dff7e51027fb887f1a356b5b9c950b786/src/main.taf#L305-L363",
          "https://github.com/taffish/rnaseq-denovo-annotation-flow/blob/b86edc3dff7e51027fb887f1a356b5b9c950b786/src/main.taf#L738-L806",
          "https://github.com/taffish/rnaseq-denovo-annotation-flow/blob/b86edc3dff7e51027fb887f1a356b5b9c950b786/docs/help.md#L93-L101",
          "https://github.com/taffish/rnaseq-denovo-annotation-flow/blob/b86edc3dff7e51027fb887f1a356b5b9c950b786/src/main.taf#L383-L395",
          "https://github.com/taffish/rnaseq-denovo-annotation-flow/blob/b86edc3dff7e51027fb887f1a356b5b9c950b786/src/main.taf#L403-L412",
          "https://github.com/taffish/rnaseq-denovo-annotation-flow/blob/b86edc3dff7e51027fb887f1a356b5b9c950b786/src/main.taf#L420-L429",
          "https://github.com/taffish/rnaseq-denovo-annotation-flow/blob/b86edc3dff7e51027fb887f1a356b5b9c950b786/src/main.taf#L487-L498",
          "https://github.com/taffish/rnaseq-denovo-annotation-flow/blob/b86edc3dff7e51027fb887f1a356b5b9c950b786/src/main.taf#L506-L515"
        ]
      },
      {
        "key": "messages",
        "label": "Find progress and diagnostic output",
        "doc": "The Flow logs progress and errors to stderr and to 01_logs/flow.log after log initialization. 01_logs/steps/ contains per-step details. Completion points to the annotation table and report directory.",
        "kind": "stderr",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-annotation-flow/blob/b86edc3dff7e51027fb887f1a356b5b9c950b786/src/main.taf#L56-L65",
          "https://github.com/taffish/rnaseq-denovo-annotation-flow/blob/b86edc3dff7e51027fb887f1a356b5b9c950b786/src/main.taf#L808-L809"
        ]
      },
      {
        "key": "replacement",
        "label": "Understand replacement of managed files",
        "doc": "With force, content inside all five managed subdirectories and the old run.manifest.json is removed before all input-content checks finish. Select a dedicated output area.",
        "kind": "side-effect",
        "quantity": "unknown",
        "evidence": [
          "https://github.com/taffish/rnaseq-denovo-annotation-flow/blob/b86edc3dff7e51027fb887f1a356b5b9c950b786/src/main.taf#L190-L197"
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
      "basis": "Three basic uses cover transcript-only input, local protein evidence and optional GO transfer. The form can check resource relationships, the effective engine and integer bounds. File contents, meaningful IDs and biological relevance require separate inspection. Result tables assume the extra options preserve the required file paths and tabular columns."
    }
  }
}
