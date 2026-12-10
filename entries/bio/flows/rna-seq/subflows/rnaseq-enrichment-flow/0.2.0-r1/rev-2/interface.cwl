{
  "cwlVersion": "v1.2",
  "$namespaces": {
    "taffish": "https://taffish.com/ns/cwl#"
  },
  "taffish:profile": "help-v1-draft5",
  "taffish:app": {
    "name": "rnaseq-enrichment-flow",
    "command": "taf-rnaseq-enrichment-flow",
    "version": "0.2.0-r1",
    "repository": "https://github.com/taffish/rnaseq-enrichment-flow"
  },
  "taffish:revision": 2,
  "taffish:status": "ready",
  "taffish:entryCoverage": "complete",
  "taffish:entryBasis": "The fixed release declares one Flow command without subcommands.",
  "taffish:baseLanguage": "en",
  "class": "CommandLineTool",
  "id": "#main",
  "baseCommand": [
    "taf-rnaseq-enrichment-flow"
  ],
  "label": "Interpret gene lists or ranked scores against local gene sets",
  "doc": "Supply a local GMT and a selected list, a ranked table, or both. Choose the tested universe for ORA or explicitly use the GMT union. The reported count is the number of retained terms, which can be zero. Before interpreting output check the input-validation log and normalized row counts; malformed rows can leave a partial list. Native help, version and --compile are available through the launcher. For advanced use, wrap native options in @name: ... @:. Study the relevant row in 04_reports/commands.sh and its step log.\n\nTo pass extra arguments on the native Flow command line, add @NAME: followed by the child arguments and close the block with @:. Use the matching package version and command below for option help. The Flow supplies its own inputs, outputs and step settings. These slots are manual and have no typed CWL input. Omitting a block passes no extra arguments for that slot. A block takes effect only when its step runs.\n@enrichment-both-background-step: → enrichment-r 0.1.0-r1 / taf-enrichment-r (default analysis entry)\n@enrichment-both-step: → enrichment-r 0.1.0-r1 / taf-enrichment-r (default analysis entry)\n@enrichment-ora-background-step: → enrichment-r 0.1.0-r1 / taf-enrichment-r (default analysis entry)\n@enrichment-ora-step: → enrichment-r 0.1.0-r1 / taf-enrichment-r (default analysis entry)\n@enrichment-gsea-step: → enrichment-r 0.1.0-r1 / taf-enrichment-r (default analysis entry)\n@render-dotplot-step: → enrichment-r 0.1.0-r1 / Rscript (interpreter options before the Flow script)\n@render-extra-plots-step: → enrichment-r 0.1.0-r1 / Rscript (interpreter options before the Flow script)",
  "inputs": [
    {
      "id": "gene_list",
      "type": "File?",
      "label": "Selected IDs for over-representation analysis",
      "doc": "Purpose: Choose the selected genes whose overlap with each set will be tested by ORA.\nValue: A tab-delimited table with the ID header named by id-column, or a one-column file of IDs without a header. A single first field different from id-column is treated as data. Blank IDs are skipped and surrounding whitespace is trimmed. Provide unique IDs in the same namespace as the GMT.\nIf omitted: ORA is skipped. Supply a usable ranked-genes table for preranked GSEA.\nConditions: At least one list or ranking must be usable. A list with just its header can accompany a usable ranking. Some duplicate or malformed inputs can leave a normalized prefix even when the wrapper logs DONE. Check 01_logs/steps/01_validate_inputs.log and 02_intermediate/gene_list.normalized.tsv. A nonempty query must overlap the original GMT and, with background, be entirely contained in it.\nExample: Copy the tagged testdata/gene_list.tsv to fixtures/gene_list.tsv for the classroom ORA example.",
      "inputBinding": {
        "position": 1,
        "prefix": "--gene-list"
      },
      "taffish:cli": {
        "long": "--gene-list",
        "origin": "local"
      },
      "taffish:inputRole": "input-path"
    },
    {
      "id": "ranked_genes",
      "type": "File?",
      "label": "Ranked IDs and signed scores",
      "doc": "Purpose: Choose the scored gene table for preranked GSEA.\nValue: A headered TSV with the fields named by id-column and score-column. Supply distinct IDs and finite numeric scores. The validator accepts signed numbers with leading digits, optionally a fraction or scientific exponent; for example -1.5 and 2e-3. Rows with an empty ID or score are skipped. The pinned helper sorts by descending score.\nIf omitted: GSEA is skipped. Supply a usable gene-list for ORA.\nConditions: At least one ranked ID must overlap an unpadded GMT member. A bad score or duplicate ID can leave an incomplete normalized prefix. Check the validation log and 02_intermediate/ranked_genes.normalized.tsv before interpreting any term. Use compatible gene IDs for all supplied resources.\nExample: Use fixtures/ranked_genes.tsv copied from this release’s testdata directory.",
      "inputBinding": {
        "position": 2,
        "prefix": "--ranked-genes"
      },
      "taffish:cli": {
        "long": "--ranked-genes",
        "origin": "local"
      },
      "taffish:inputRole": "input-path"
    },
    {
      "id": "gene_sets",
      "type": "File",
      "label": "Gene-set membership in GMT format",
      "doc": "Purpose: Define which sets will be tested against the query or ranking.\nValue: One local tab-separated GMT file without a header. Each nonblank row starts with a unique set ID, a description, then one or more member IDs. Repeat membership within one set is counted once. Membership in more than one set is allowed.\nIf omitted: Required for every use. The Flow reads the supplied file offline.\nConditions: Use exact matching IDs and plain fields without padding. The initial set statistics trim member text, but the Flow overlap check subsequently compares against the original raw GMT fields. At least one usable set and overlap with each nonempty query or ranking are needed.\nExample: Copy testdata/gene_sets.gmt to fixtures/gene_sets.gmt. It contains three teaching sets and ten distinct member IDs.",
      "inputBinding": {
        "position": 3,
        "prefix": "--gene-sets"
      },
      "taffish:cli": {
        "long": "--gene-sets",
        "origin": "local"
      },
      "taffish:inputRole": "input-path"
    },
    {
      "id": "background",
      "type": "File?",
      "label": "Explicit ORA universe",
      "doc": "Purpose: Choose the universe used for the ORA denominator and set membership intersection.\nValue: A TSV using id-column, or a one-column file of distinct background IDs without a header. For expression studies use a compatible list of tested or detectable IDs.\nIf omitted: When ORA runs the helper uses the union of GMT genes. GSEA determines its universe from the ranking.\nConditions: With a nonempty query, every query ID must occur in the explicit background. When only ranked data remain, the Flow can copy and count a supplied background but does not forward it to the helper. Read background_source in 03_results/enrichment/enrichment_summary.tsv to verify what the helper actually received.\nExample: Use fixtures/background.tsv together with the matching release teaching query and GMT.",
      "inputBinding": {
        "position": 4,
        "prefix": "--background"
      },
      "taffish:cli": {
        "long": "--background",
        "origin": "local"
      },
      "taffish:inputRole": "input-path"
    },
    {
      "id": "outdir",
      "type": "string",
      "label": "Dedicated output directory",
      "doc": "Purpose: Select where the input snapshots, normalized tables, results, plots and reports are written.\nValue: A new writable directory. Relative paths are resolved from the launch directory. A relative child is suitable for collecting the CWL directory output.\nIf omitted: Required for each use.\nConditions: The Flow rejects an empty path, dot, dot-dot and root. An existing path requires force. Keep the original tables, GMT and other work outside managed subdirectories because replacement occurs before all data checks.\nExample: leaf-enrichment-both names a new destination for the combined classroom example.",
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
      "id": "id_column",
      "type": "string?",
      "label": "ID header in the tabular inputs",
      "doc": "Purpose: Tell the Flow which column supplies IDs when normalizing selected, ranked and background files.\nValue: Use the same exact header spelling in applicable TSVs. A ranked table must have that header. Single-column list/background files can also be headerless.\nIf omitted: The native default is gene_id.\nConditions: Choose input headers deliberately. A one-column header with a different spelling becomes its first data ID. The Flow passes normalized gene_id and score names to the helper. GMT uses fixed column positions.\nExample: feature selects a feature column in the custom-header ranking example.",
      "inputBinding": {
        "position": 6,
        "prefix": "--id-column"
      },
      "taffish:cli": {
        "long": "--id-column",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "gene_id"
      }
    },
    {
      "id": "score_column",
      "type": "string?",
      "label": "Ranked score header",
      "doc": "Purpose: Select the numeric score column of the preranked input.\nValue: Give the exact header of the score field, such as score or statistic.\nIf omitted: The native default is score.\nConditions: Used when ranked-genes is supplied. Use a numeric column paired with a unique ID in each retained row. The helper receives score after normalization.\nExample: statistic selects the score field in fixtures/custom-ranked.tsv.",
      "inputBinding": {
        "position": 7,
        "prefix": "--score-column"
      },
      "taffish:cli": {
        "long": "--score-column",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "score"
      }
    },
    {
      "id": "min_size",
      "type": "int?",
      "label": "Smallest tested set",
      "doc": "Purpose: Exclude sets with fewer members than this inclusive lower size.\nValue: A positive whole number of genes. For ORA the size is measured after intersection with the effective universe. For GSEA it is measured after intersection with ranked IDs.\nIf omitted: The native Flow default is 2.\nConditions: Keep min-size at or below max-size. If only min-size is supplied, the upper bound stays 500. Two user-supplied bounds are compared by the wrapper.\nExample: 2 retains sets of at least two matched members.",
      "inputBinding": {
        "position": 8,
        "prefix": "--min-size"
      },
      "taffish:cli": {
        "long": "--min-size",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "2"
      }
    },
    {
      "id": "max_size",
      "type": "int?",
      "label": "Largest tested set",
      "doc": "Purpose: Exclude sets whose eligible membership exceeds this upper bound.\nValue: A positive whole number of genes after the applicable ORA or GSEA intersection.\nIf omitted: The native default is 500.\nConditions: Must be at least the effective min-size. If specifying max-size alone, use at least 2. Equal limits retain only sets of that size.\nExample: 20 caps eligible gene sets at twenty members.",
      "inputBinding": {
        "position": 9,
        "prefix": "--max-size"
      },
      "taffish:cli": {
        "long": "--max-size",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "500"
      }
    },
    {
      "id": "pvalue_cutoff",
      "type": "double?",
      "label": "Raw p-value reporting cutoff",
      "doc": "Purpose: Limit retained ORA and GSEA rows by their raw p-value, inclusively.\nValue: A number from 0 through 1. The native Flow checks the written token against unsigned decimal notation with leading digits. For very small cutoffs use a plain fixed-point token in the native launcher.\nIf omitted: The native default is 1, retaining all calculated rows that pass the size and overlap criteria.\nConditions: The cutoff acts after ORA adjustment and GSEA estimation. It does not filter on p.adjust or qvalue. Scientific notation accepted in a ranked score is rejected by the Flow cutoff parser. A numeric form alone cannot guarantee the lexical spelling of a tiny value when emitted.\nExample: 0.5 retains result rows with raw pvalue at most one half.",
      "inputBinding": {
        "position": 10,
        "prefix": "--pvalue-cutoff"
      },
      "taffish:cli": {
        "long": "--pvalue-cutoff",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "1"
      }
    },
    {
      "id": "padj_method",
      "type": [
        "null",
        {
          "type": "enum",
          "symbols": [
            "holm",
            "hochberg",
            "hommel",
            "bonferroni",
            "BH",
            "BY",
            "fdr",
            "none"
          ]
        }
      ],
      "label": "ORA p-value adjustment",
      "doc": "Purpose: Choose how the helper adjusts raw p-values across ORA terms with eligible size and nonzero overlap.\nValue: holm, hochberg, hommel and bonferroni select family-wise adjustments. BH and fdr select Benjamini-Hochberg; BY selects Benjamini-Yekutieli. none leaves p-values unadjusted.\nIf omitted: The native default is BH.\nConditions: The method affects ORA. In this pinned helper the ORA qvalue column is a copy of p.adjust. GSEA reports the adjustment returned by fgsea.\nExample: BH selects the released default for the explicit-background ORA example.",
      "inputBinding": {
        "position": 11,
        "prefix": "--padj-method"
      },
      "taffish:cli": {
        "long": "--padj-method",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "BH"
      }
    },
    {
      "id": "top_n",
      "type": "int?",
      "label": "Terms shown on the dotplot",
      "doc": "Purpose: Set the maximum terms for the main and classic dotplots, ORA bars and GSEA NES bars. Running-score curves use a separate fixed limit of six. The renderer records actual counts in dotplot_source.tsv.\nValue: A positive whole number of terms.\nIf omitted: The native default is 20.\nConditions: The limit applies to those four plots. Curves can show more terms than this value. All retained rows remain in the result tables. If both tables have rows, ORA supplies the plot; if both are empty the plot indicates no results.\nExample: 3 shows at most three terms on the classroom plot.",
      "inputBinding": {
        "position": 12,
        "prefix": "--top-n"
      },
      "taffish:cli": {
        "long": "--top-n",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "20"
      }
    },
    {
      "id": "seed",
      "type": "int?",
      "label": "Seed for preranked GSEA",
      "doc": "Purpose: Set the random seed for the pinned fgsea calculation.\nValue: A non-negative integer; zero is accepted by the wrapper.\nIf omitted: The native default is 1.\nConditions: Used when a ranking enters GSEA. A seed alone does not establish equivalence between software versions or validate the score definition.\nExample: 7 selects a reproducible seed for the teaching ranking.",
      "inputBinding": {
        "position": 13,
        "prefix": "--seed"
      },
      "taffish:cli": {
        "long": "--seed",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "1"
      }
    },
    {
      "id": "force",
      "type": "boolean?",
      "label": "Replace managed files from a prior run",
      "doc": "Purpose: Permit reuse of an existing dedicated output directory.\nValue: An enabled switch takes no additional token.\nIf omitted: An existing output directory is refused.\nConditions: Deletes the five managed trees 00_inputs, 01_logs, 02_intermediate, 03_results and 04_reports and run.manifest.json inside the destination. Files previously placed inside those trees can be lost before content validation.\nExample: Enable --force only to replace the disposable leaf-enrichment-refresh classroom output.",
      "inputBinding": {
        "position": 14,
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
      "label": "Complete enrichment run",
      "doc": "The --outdir child within the CWL working area.",
      "outputBinding": {
        "glob": "$(inputs.outdir)"
      }
    }
  ],
  "taffish:streams": {
    "stderr": {
      "role": "diagnostic",
      "doc": "Flow progress, failures and result locations. Four step logs cover input validation, enrichment, the main dotplot and the four additional views."
    }
  },
  "taffish:coverage": {
    "inputs": "partial",
    "outputs": "partial",
    "missingInputs": [
      "Native -h/--help, -v/--version, --compile and -- are manual launcher controls.",
      "@enrichment-both-background-step: ... @: Appended after the ordinary enrichment arguments and normalized background when both normalized analysis inputs have rows and a background was supplied.",
      "@enrichment-both-step: ... @: Appended to the combined ORA and GSEA helper call when both normalized inputs have rows and background is absent.",
      "@enrichment-ora-background-step: ... @: Appended after the normalized background for a nonempty selected list and no usable ranked input.",
      "@enrichment-ora-step: ... @: Appended after --overwrite for a nonempty selected list, no usable ranked input and no background.",
      "@enrichment-gsea-step: ... @: Appended after --overwrite on the ranked-only branch, including a header-only selected list with a usable ranking. The Flow omits background from this child call.",
      "@render-dotplot-step: ... @: Inserted between Rscript and the primary rendering script. Use Rscript options here, for example --vanilla.",
      "@render-extra-plots-step: ... @: Inserted between Rscript and the script producing the classic dotplot, bars, curves and plot index."
    ],
    "missingOutputs": [
      "Individual tables and plots remain inside the standard run_directory output."
    ],
    "basis": "Fourteen ordinary parameters are bound. Comparing two user-provided size bounds, formatted numeric argv, file contents and actual ID overlap requires the wrapper or reader. Seven optional native step blocks are documented for manual command-line use. Each defaults to empty. Finish every block with @: before supplying more Flow options."
  },
  "taffish:verification": [
    {
      "kind": "documentation",
      "result": "pass",
      "scope": [
        "Compared release help, exact Flow source, teaching data and the pinned enrichment-r helper for validation, alternative inputs, result filtering and output interpretation.",
        "Compared the two fixed Flow rendering scripts, raw helper image location, plot families and placeholder row counts, curve selection, metadata and the two separate Rscript calls.",
        "Traced seven optional native argument blocks in the fixed declarations, logged commands and actual child calls."
      ],
      "evidence": "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf",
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
        "key": "some-input",
        "severity": "error",
        "doc": "Supply a selected gene list, a ranked table, or both.",
        "assert": {
          "op": "any",
          "args": [
            {
              "op": "defined",
              "ref": {
                "input": "gene_list"
              }
            },
            {
              "op": "defined",
              "ref": {
                "input": "ranked_genes"
              }
            }
          ]
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L320"
        ]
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
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L322-L329"
        ]
      },
      {
        "key": "min-size-positive",
        "severity": "error",
        "doc": "Supply a positive minimum set size.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "min_size"
          },
          "value": 1
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L305-L308"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "min_size"
          }
        }
      },
      {
        "key": "max-size-positive",
        "severity": "error",
        "doc": "Supply a positive maximum set size.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "max_size"
          },
          "value": 1
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L305-L308"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "max_size"
          }
        }
      },
      {
        "key": "native-max",
        "severity": "error",
        "doc": "With no explicit maximum, keep the minimum at or below 500.",
        "assert": {
          "op": "le",
          "ref": {
            "input": "min_size"
          },
          "value": 500
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L305-L308"
        ],
        "when": {
          "op": "all",
          "args": [
            {
              "op": "defined",
              "ref": {
                "input": "min_size"
              }
            },
            {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "max_size"
                }
              }
            }
          ]
        }
      },
      {
        "key": "native-min",
        "severity": "error",
        "doc": "With no explicit minimum, use a maximum of at least 2.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "max_size"
          },
          "value": 2
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L305-L308"
        ],
        "when": {
          "op": "all",
          "args": [
            {
              "op": "defined",
              "ref": {
                "input": "max_size"
              }
            },
            {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "min_size"
                }
              }
            }
          ]
        }
      },
      {
        "key": "p-range",
        "severity": "error",
        "doc": "Use a raw p-value cutoff in the inclusive interval 0 to 1.",
        "assert": {
          "op": "all",
          "args": [
            {
              "op": "ge",
              "ref": {
                "input": "pvalue_cutoff"
              },
              "value": 0
            },
            {
              "op": "le",
              "ref": {
                "input": "pvalue_cutoff"
              },
              "value": 1
            }
          ]
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L312-L313"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "pvalue_cutoff"
          }
        }
      },
      {
        "key": "top-positive",
        "severity": "error",
        "doc": "Display at least one term when available.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "top_n"
          },
          "value": 1
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L309-L310"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "top_n"
          }
        }
      },
      {
        "key": "seed-nonnegative",
        "severity": "error",
        "doc": "Use a non-negative integer seed.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "seed"
          },
          "value": 0
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L311"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "seed"
          }
        }
      }
    ],
    "scenarios": [
      {
        "key": "ora-gmt",
        "label": "Test a selected list against the GMT universe",
        "doc": "Choose this use with a selected list and GMT when no explicit background will be used. Give a fresh output directory. The effective universe is the union of member IDs; a selected gene outside this union is excluded from the GeneRatio denominator.",
        "level": "basic",
        "kind": "analysis",
        "context": {
          "stdin": "unused",
          "doc": "Provide named local files for the chosen input roles."
        },
        "inputs": [
          {
            "input": "gene_list"
          },
          {
            "input": "ranked_genes"
          },
          {
            "input": "gene_sets"
          },
          {
            "input": "background"
          },
          {
            "input": "outdir"
          },
          {
            "input": "id_column"
          },
          {
            "input": "score_column"
          },
          {
            "input": "min_size"
          },
          {
            "input": "max_size"
          },
          {
            "input": "pvalue_cutoff"
          },
          {
            "input": "padj_method"
          },
          {
            "input": "top_n"
          },
          {
            "input": "seed"
          },
          {
            "input": "force"
          }
        ],
        "common": [
          {
            "input": "gene_sets"
          },
          {
            "input": "outdir"
          },
          {
            "input": "gene_list"
          }
        ],
        "rules": [
          {
            "key": "list-only",
            "severity": "error",
            "doc": "Use a selected list without a ranked file for ORA alone.",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "gene_list"
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "ranked_genes"
                    }
                  }
                }
              ]
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L459-L478"
            ]
          },
          {
            "key": "gmt-universe",
            "severity": "error",
            "doc": "Leave background unset to use the GMT union.",
            "assert": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "background"
                }
              }
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L539-L549"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Copy the named files from this release’s testdata/ into fixtures/, preserving their filenames. All teaching resources use the same A–J identifier space. Use gene_list.tsv and gene_sets.gmt. Open the ORA table and identify its GeneRatio and BgRatio denominators.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "gene_sets"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/gene_sets.gmt"
                }
              },
              {
                "ref": {
                  "input": "gene_list"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/gene_list.tsv"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "leaf-ora-gmt"
              }
            ]
          }
        ],
        "results": [
          "tree",
          "ora",
          "gsea",
          "summary",
          "plot",
          "inputs",
          "run-records",
          "messages",
          "replacement",
          "classic-plot",
          "ora-bars",
          "nes-bars",
          "curves",
          "plot-source"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/docs/help.md",
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/README.md",
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L539-L578",
          "https://github.com/taffish/enrichment-r/blob/8e88e03bb0e5f39e1aec6e5baa4a1248ed8133da/R/enrichment_cli.R#L379-L395",
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L668-L744",
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L1092-L1166",
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/docs/help.md#L103-L113",
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L550-L579",
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L748-L756",
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L1169-L1177"
        ]
      },
      {
        "key": "ora-background",
        "label": "Test a selected list against tested genes",
        "doc": "Choose this use for ORA with an explicit universe of tested IDs that includes every selected ID. Supply a list, GMT, background and dedicated directory. Set size and query size are evaluated within that universe.",
        "level": "basic",
        "kind": "analysis",
        "context": {
          "stdin": "unused",
          "doc": "Provide named local files for the chosen input roles."
        },
        "inputs": [
          {
            "input": "gene_list"
          },
          {
            "input": "ranked_genes"
          },
          {
            "input": "gene_sets"
          },
          {
            "input": "background"
          },
          {
            "input": "outdir"
          },
          {
            "input": "id_column"
          },
          {
            "input": "score_column"
          },
          {
            "input": "min_size"
          },
          {
            "input": "max_size"
          },
          {
            "input": "pvalue_cutoff"
          },
          {
            "input": "padj_method"
          },
          {
            "input": "top_n"
          },
          {
            "input": "seed"
          },
          {
            "input": "force"
          }
        ],
        "common": [
          {
            "input": "gene_sets"
          },
          {
            "input": "outdir"
          },
          {
            "input": "gene_list"
          },
          {
            "input": "background"
          }
        ],
        "rules": [
          {
            "key": "list-only",
            "severity": "error",
            "doc": "Use a selected list without a ranked file for ORA alone.",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "gene_list"
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "ranked_genes"
                    }
                  }
                }
              ]
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L459-L478"
            ]
          },
          {
            "key": "explicit-universe",
            "severity": "error",
            "doc": "Provide the tested-gene background for this use.",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "background"
              }
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L478-L493"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Copy the named files from this release’s testdata/ into fixtures/, preserving their filenames. All teaching resources use the same A–J identifier space. Use gene_list.tsv, gene_sets.gmt and background.tsv. Its ten IDs contain the three selected teaching IDs.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "gene_sets"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/gene_sets.gmt"
                }
              },
              {
                "ref": {
                  "input": "gene_list"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/gene_list.tsv"
                }
              },
              {
                "ref": {
                  "input": "background"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/background.tsv"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "leaf-ora-tested"
              }
            ]
          },
          {
            "key": "size-and-display",
            "doc": "Copy the named files from this release’s testdata/ into fixtures/, preserving their filenames. All teaching resources use the same A–J identifier space. Use the same three files. Limit eligible set size and displayed terms. The raw p-value cutoff selects table rows after ORA adjustment. Compare the retained ORA row count with plot_terms in dotplot_source.tsv.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "gene_sets"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/gene_sets.gmt"
                }
              },
              {
                "ref": {
                  "input": "gene_list"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/gene_list.tsv"
                }
              },
              {
                "ref": {
                  "input": "background"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/background.tsv"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "leaf-ora-report"
              },
              {
                "ref": {
                  "input": "min_size"
                },
                "value": 2
              },
              {
                "ref": {
                  "input": "max_size"
                },
                "value": 20
              },
              {
                "ref": {
                  "input": "pvalue_cutoff"
                },
                "value": 0.5
              },
              {
                "ref": {
                  "input": "padj_method"
                },
                "value": "BH"
              },
              {
                "ref": {
                  "input": "top_n"
                },
                "value": 3
              }
            ]
          }
        ],
        "results": [
          "tree",
          "ora",
          "gsea",
          "summary",
          "plot",
          "inputs",
          "run-records",
          "messages",
          "replacement",
          "classic-plot",
          "ora-bars",
          "nes-bars",
          "curves",
          "plot-source"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/docs/help.md",
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/README.md",
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L478-L531",
          "https://github.com/taffish/enrichment-r/blob/8e88e03bb0e5f39e1aec6e5baa4a1248ed8133da/R/enrichment_cli.R#L379-L395",
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L668-L744",
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L1092-L1166",
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/docs/help.md#L103-L113",
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L550-L579",
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L748-L756",
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L1169-L1177"
        ]
      },
      {
        "key": "ranked-only",
        "label": "Inspect preranked enrichment",
        "doc": "Choose this use for a ranked ID and score table with GMT and a new directory. The background of a separate ORA analysis is unnecessary here. If supplied it is checked as an input file, but the ranked-only helper branch does not receive it.",
        "level": "basic",
        "kind": "analysis",
        "context": {
          "stdin": "unused",
          "doc": "Provide named local files for the chosen input roles."
        },
        "inputs": [
          {
            "input": "gene_list"
          },
          {
            "input": "ranked_genes"
          },
          {
            "input": "gene_sets"
          },
          {
            "input": "background"
          },
          {
            "input": "outdir"
          },
          {
            "input": "id_column"
          },
          {
            "input": "score_column"
          },
          {
            "input": "min_size"
          },
          {
            "input": "max_size"
          },
          {
            "input": "pvalue_cutoff"
          },
          {
            "input": "padj_method"
          },
          {
            "input": "top_n"
          },
          {
            "input": "seed"
          },
          {
            "input": "force"
          }
        ],
        "common": [
          {
            "input": "gene_sets"
          },
          {
            "input": "outdir"
          },
          {
            "input": "ranked_genes"
          }
        ],
        "rules": [
          {
            "key": "ranking-only",
            "severity": "error",
            "doc": "Use a ranking without a selected list for the preranked-only task.",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "ranked_genes"
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "gene_list"
                    }
                  }
                }
              ]
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L459-L478"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Copy the named files from this release’s testdata/ into fixtures/, preserving their filenames. All teaching resources use the same A–J identifier space. Use ranked_genes.tsv and gene_sets.gmt without a selected list. Inspect the GSEA result and leadingEdge columns.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "gene_sets"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/gene_sets.gmt"
                }
              },
              {
                "ref": {
                  "input": "ranked_genes"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/ranked_genes.tsv"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "leaf-ranked"
              }
            ]
          },
          {
            "key": "custom-columns",
            "doc": "Copy the named files from this release’s testdata/ into fixtures/, preserving their filenames. All teaching resources use the same A–J identifier space. Copy ranked_genes.tsv as fixtures/custom-ranked.tsv. Change only the header to feature<TAB>statistic, using an actual tab. Keep the eight original teaching rows and use gene_sets.gmt.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "gene_sets"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/gene_sets.gmt"
                }
              },
              {
                "ref": {
                  "input": "ranked_genes"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/custom-ranked.tsv"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "leaf-ranked-custom"
              },
              {
                "ref": {
                  "input": "id_column"
                },
                "value": "feature"
              },
              {
                "ref": {
                  "input": "score_column"
                },
                "value": "statistic"
              },
              {
                "ref": {
                  "input": "seed"
                },
                "value": 7
              }
            ]
          }
        ],
        "results": [
          "tree",
          "ora",
          "gsea",
          "summary",
          "plot",
          "inputs",
          "run-records",
          "messages",
          "replacement",
          "classic-plot",
          "ora-bars",
          "nes-bars",
          "curves",
          "plot-source"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/docs/help.md",
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/README.md",
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L463-L475",
          "https://github.com/taffish/enrichment-r/blob/8e88e03bb0e5f39e1aec6e5baa4a1248ed8133da/R/enrichment_cli.R#L379-L395",
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L668-L744",
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L1092-L1166",
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/docs/help.md#L103-L113",
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L550-L579",
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L748-L756",
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L1169-L1177"
        ]
      },
      {
        "key": "list-and-ranks",
        "label": "Report list and ranked enrichment together",
        "doc": "Choose this use when both a selected list and ranked scores refer to the same local GMT. Give all three files and a destination. Background is optional and applies to ORA. A header-only selected list leaves only preranked GSEA active. Check plot_source in dotplot_source.tsv to learn which table supplied the final figure, and compare the classic dotplot.original.png with the main dotplot.png; raw helper plots are in 02_intermediate/enrichment-r/.",
        "level": "basic",
        "kind": "analysis",
        "context": {
          "stdin": "unused",
          "doc": "Provide named local files for the chosen input roles."
        },
        "inputs": [
          {
            "input": "gene_list"
          },
          {
            "input": "ranked_genes"
          },
          {
            "input": "gene_sets"
          },
          {
            "input": "background"
          },
          {
            "input": "outdir"
          },
          {
            "input": "id_column"
          },
          {
            "input": "score_column"
          },
          {
            "input": "min_size"
          },
          {
            "input": "max_size"
          },
          {
            "input": "pvalue_cutoff"
          },
          {
            "input": "padj_method"
          },
          {
            "input": "top_n"
          },
          {
            "input": "seed"
          },
          {
            "input": "force"
          }
        ],
        "common": [
          {
            "input": "gene_sets"
          },
          {
            "input": "outdir"
          },
          {
            "input": "gene_list"
          },
          {
            "input": "ranked_genes"
          },
          {
            "input": "background"
          }
        ],
        "rules": [
          {
            "key": "both-input-files",
            "severity": "error",
            "doc": "Supply both the selected list and the ranking for this use.",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "gene_list"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "ranked_genes"
                  }
                }
              ]
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L459-L478"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Copy the named files from this release’s testdata/ into fixtures/, preserving their filenames. All teaching resources use the same A–J identifier space. Use gene_list.tsv, ranked_genes.tsv and gene_sets.gmt. Check both retained row counts before reading the plot.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "gene_sets"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/gene_sets.gmt"
                }
              },
              {
                "ref": {
                  "input": "gene_list"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/gene_list.tsv"
                }
              },
              {
                "ref": {
                  "input": "ranked_genes"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/ranked_genes.tsv"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "leaf-enrichment-both"
              }
            ]
          },
          {
            "key": "refresh-with-background",
            "doc": "Copy the named files from this release’s testdata/ into fixtures/, preserving their filenames. All teaching resources use the same A–J identifier space. Use all four tagged input files. Replace only a dedicated disposable leaf-enrichment-refresh run. Inspect the child summary for the actual ORA background.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "gene_sets"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/gene_sets.gmt"
                }
              },
              {
                "ref": {
                  "input": "gene_list"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/gene_list.tsv"
                }
              },
              {
                "ref": {
                  "input": "ranked_genes"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/ranked_genes.tsv"
                }
              },
              {
                "ref": {
                  "input": "background"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/background.tsv"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "leaf-enrichment-refresh"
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
            "key": "no-selected-rows",
            "doc": "Copy the named files from this release’s testdata/ into fixtures/, preserving their filenames. All teaching resources use the same A–J identifier space. Use the ranked file, GMT and background; make fixtures/no-selected.tsv with only the header gene_id and a final newline. The Flow records the input background but forwards only the ranking for analysis.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "gene_sets"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/gene_sets.gmt"
                }
              },
              {
                "ref": {
                  "input": "gene_list"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/no-selected.tsv"
                }
              },
              {
                "ref": {
                  "input": "ranked_genes"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/ranked_genes.tsv"
                }
              },
              {
                "ref": {
                  "input": "background"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/background.tsv"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "leaf-no-selected"
              }
            ]
          }
        ],
        "results": [
          "tree",
          "ora",
          "gsea",
          "summary",
          "plot",
          "inputs",
          "run-records",
          "messages",
          "replacement",
          "classic-plot",
          "ora-bars",
          "nes-bars",
          "curves",
          "plot-source"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/docs/help.md",
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/README.md",
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L539-L580",
          "https://github.com/taffish/enrichment-r/blob/8e88e03bb0e5f39e1aec6e5baa4a1248ed8133da/R/enrichment_cli.R#L379-L395",
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L668-L744",
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L1092-L1166",
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/docs/help.md#L103-L113",
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L550-L579",
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L748-L756",
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L1169-L1177"
        ]
      }
    ],
    "results": [
      {
        "key": "tree",
        "label": "Collect the complete run directory",
        "doc": "The requested --outdir contains 00_inputs, 01_logs, 02_intermediate, 03_results, 04_reports and run.manifest.json. A failed run can leave a partial tree.",
        "kind": "directory",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L357-L393"
        ],
        "output": "run_directory"
      },
      {
        "key": "ora",
        "label": "Read over-representation results",
        "doc": "03_results/enrichment/ora_results.tsv is written on a successful run even when only its header is present. GeneRatio is k/n (hits / query genes inside the effective universe); BgRatio is K/N (eligible set genes / universe genes). Only in-range sets with hits enter ORA adjustment. pvalue is raw; qvalue duplicates p.adjust in this helper.",
        "kind": "file",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L588-L596",
          "https://github.com/taffish/enrichment-r/blob/8e88e03bb0e5f39e1aec6e5baa4a1248ed8133da/R/enrichment_cli.R#L237-L278",
          "https://github.com/taffish/enrichment-r/blob/8e88e03bb0e5f39e1aec6e5baa4a1248ed8133da/R/enrichment_cli.R#L384-L390"
        ]
      },
      {
        "key": "gsea",
        "label": "Read preranked set results",
        "doc": "03_results/enrichment/gsea_results.tsv carries raw pvalue, fgsea p.adjust, ES, NES, size and leadingEdge. Scores are sorted descending and sets intersected with ranked IDs before size filtering. Without a usable ranking or when no rows are retained it can contain just the header.",
        "kind": "file",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L588-L596",
          "https://github.com/taffish/enrichment-r/blob/8e88e03bb0e5f39e1aec6e5baa4a1248ed8133da/R/enrichment_cli.R#L195-L213",
          "https://github.com/taffish/enrichment-r/blob/8e88e03bb0e5f39e1aec6e5baa4a1248ed8133da/R/enrichment_cli.R#L281-L308",
          "https://github.com/taffish/enrichment-r/blob/8e88e03bb0e5f39e1aec6e5baa4a1248ed8133da/R/enrichment_cli.R#L384-L390"
        ]
      },
      {
        "key": "summary",
        "label": "Check denominators and retained row counts",
        "doc": "Read 03_results/enrichment/enrichment_summary.tsv for the helper’s actual background_source, gene_list_count, ranked_gene_count, ora_result_count, gsea_result_count and plot_source. 04_reports/flow_summary.tsv counts the normalized input background even when the helper did not receive it. A zero background_count with gmt_union means no explicit background file reached the helper; the ORA universe can still contain genes. Use the retained result tables to inspect terms. The Flow summary also records rendered_plot_source and plot_terms from the Flow renderer. Compare them with dotplot_source.tsv and inspect plot_summary.tsv for the path and displayed count of each view. With manual --no-plots on the selected helper branch its plot_source can be not_requested; read dotplot_source.tsv for the actual Flow figure.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L586-L1234",
          "https://github.com/taffish/enrichment-r/blob/8e88e03bb0e5f39e1aec6e5baa4a1248ed8133da/R/enrichment_cli.R#L398-L410"
        ]
      },
      {
        "key": "plot",
        "label": "Read the Flow-rendered dotplot",
        "doc": "03_results/enrichment/dotplot.pdf and dotplot.png are redrawn from the retained result tables. ORA takes priority and sorts by p.adjust, then pvalue and ID; if only GSEA has rows, the order for selection is p.adjust, descending absolute NES, then ID. Once the top rows are selected the GSEA y-axis is ordered by signed NES. The first top-n rows are available for display. When both tables are empty the output includes an empty-results label. Long descriptions wrap at word boundaries with target width 48; a single long word can remain unbroken. If wrapped labels collide, the renderer appends available IDs and makes labels unique.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L633-L654",
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L668-L723",
          "https://github.com/taffish/enrichment-r/blob/8e88e03bb0e5f39e1aec6e5baa4a1248ed8133da/docs/help.md#L64-L72"
        ]
      },
      {
        "key": "inputs",
        "label": "Audit the original and normalized data",
        "doc": "Compare 00_inputs/gene_sets.gmt and copied optional input tables with 02_intermediate/gene_list.normalized.tsv, ranked_genes.normalized.tsv and background.normalized.tsv for the supplied files. Check gene_sets.stats.tsv for trimmed GMT statistics. Inspect 01_logs/steps/01_validate_inputs.log for ERROR, overlap counts and normalized row counts. A duplicate or malformed row can leave a partial normalized file and a DONE message.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L430-L535"
        ]
      },
      {
        "key": "run-records",
        "label": "Find commands, versions and helper provenance",
        "doc": "Under 04_reports/ see commands.sh, versions.tsv, enrichment_versions.tsv, methods.txt and flow_summary.tsv. run.manifest.json describes the Flow and 02_intermediate/enrichment-r.run.manifest.json describes the helper. After an input error check these against the normalized tables and the helper’s summary; an empty normalized count can make the outer numeric JSON field invalid. The selected enrichment block appears in 04_reports/commands.sh; each of the two rendering blocks occurs immediately after Rscript. The helper can report different settings if the caller overrides one of its options manually.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L588-L1257",
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L1280-L1319"
        ]
      },
      {
        "key": "messages",
        "label": "Locate diagnostic logs",
        "doc": "Progress goes to stderr and 01_logs/flow.log. In 01_logs/steps/ read 01_validate_inputs.log for row errors, 02_enrichment.log for the helper, 03_render_dotplot.log for the primary figure, and 04_render_extra_plots.log for the classic view, bars and curves. Validation errors can be logged before a DONE line.",
        "kind": "stderr",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L59-L78",
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L748-L765",
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L1169-L1192"
        ]
      },
      {
        "key": "replacement",
        "label": "Understand managed output replacement",
        "doc": "With force, files inside all five managed subtrees and the old root manifest are removed before the entire data validation step.",
        "kind": "side-effect",
        "quantity": "unknown",
        "evidence": [
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L357-L364"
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
        "key": "classic-plot",
        "label": "Find the classic view and the raw helper plot",
        "doc": "03_results/enrichment/dotplot.original.pdf and dotplot.original.png are classic-style plots redrawn by this Flow from the retained output tables. Labels have a 72-character word-wrap target and the canvas is 16 inches wide. For the raw dependency plot open 02_intermediate/enrichment-r/dotplot.pdf or dotplot.png. The classic source and displayed count are classic_plot_source and classic_plot_terms in dotplot_source.tsv. A manually supplied --no-plots on the active enrichment branch suppresses the raw helper image. The Flow renderers still have their own input tables and output paths.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L1093-L1143"
        ]
      },
      {
        "key": "ora-bars",
        "label": "Read the ORA barplot",
        "doc": "03_results/enrichment/ora_barplot.pdf and ora_barplot.png display up to top-n eligible retained ORA rows by adjusted p-value, on a -log10(adjusted p-value) scale. With no ORA rows the files contain a placeholder. Verify ora_barplot_terms in dotplot_source.tsv and compare the terms with ora_results.tsv.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L958-L978"
        ]
      },
      {
        "key": "nes-bars",
        "label": "Read the normalized enrichment scores",
        "doc": "03_results/enrichment/gsea_nes_plot.pdf and gsea_nes_plot.png display up to top-n GSEA rows with signed NES. The renderer selects using adjusted p-value, descending absolute NES and then ID. With no retained rows it creates a placeholder. Check gsea_nes_terms and gsea_results.tsv.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L979-L1000"
        ]
      },
      {
        "key": "curves",
        "label": "Read the running-score curves",
        "doc": "03_results/enrichment/gsea_enrichment_curves.pdf and gsea_enrichment_curves.png consider the first six retained GSEA terms independently of --top-n. Ranking is by decreasing score with gene ID breaking score ties. Curve reconstruction uses exact GMT member strings and requires both a hit and a miss. Missing terms, zero hits or all hits give no curve; the renderer does not look farther down the table to replace a skipped term. The panel can be a placeholder even when the GSEA result table has rows. Compare gsea_curve_terms, gsea_curve_top_n, the normalized ranked file, the original GMT and the retained result IDs.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L1001-L1089"
        ]
      },
      {
        "key": "plot-source",
        "label": "Locate all five plot families and their counts",
        "doc": "03_results/enrichment/dotplot_source.tsv records actual source and terms for the main and classic plots and counts for the ORA bars, NES bars and running-score curves. The main PNG uses 200 dpi; the four additional PNGs use 220. In the adjacent plot_summary.tsv the five rows give plot, source, terms, pdf, png and note. The main row uses the fixed label flow-readable; the three extra method-specific rows keep the labels ora, gsea and gsea even if terms is zero. Use the count to distinguish data from a placeholder. For the main source table read plot_source in dotplot_source.tsv.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-enrichment-flow/blob/633a13101b74274ac1abd3c85021c1b61c235494/src/main.taf#L1115-L1167"
        ]
      }
    ],
    "coverage": {
      "rules": "partial",
      "scenarios": "complete",
      "results": "partial",
      "bindings": "partial",
      "basis": "Four uses distinguish the two ORA universes, ranked-only input and combined inputs. File presence does not determine whether a list contains retained IDs; gene-set membership, score validity and partial normalization need inspection. For manual options keep the helper result tables needed by both renderers. An option appended on a selected helper branch can change its reported results independently of the Flow settings."
    }
  }
}
