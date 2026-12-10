{
  "cwlVersion": "v1.2",
  "$namespaces": {
    "taffish": "https://taffish.com/ns/cwl#"
  },
  "taffish:profile": "help-v1-draft5",
  "taffish:app": {
    "name": "rnaseq-de-flow",
    "command": "taf-rnaseq-de-flow",
    "version": "0.2.0-r1",
    "repository": "https://github.com/taffish/rnaseq-de-flow"
  },
  "taffish:revision": 2,
  "taffish:status": "ready",
  "taffish:entryCoverage": "complete",
  "taffish:entryBasis": "The fixed package, source and help expose one DESeq2 count-matrix Flow.",
  "taffish:baseLanguage": "en",
  "class": "CommandLineTool",
  "id": "#main",
  "baseCommand": [
    "taf-rnaseq-de-flow"
  ],
  "label": "Estimate differential expression from counts and matched metadata",
  "doc": "Supply a raw count matrix, matching sample table, formula, group contrast and dedicated output directory. Choose whether to estimate the declared contrast or override it with a named coefficient, then choose a supported shrinkage method. Open 03_results/de/results.tsv for the base estimate, results_shrunken.tsv for the optional shrinkage estimate and 03_results/gene_lists/ for lists computed from the base estimate. The public MA, volcano and DE-count plots use the shrinkage table. Use 03_results/plots/plot_summary.tsv for their categories and 04_reports/de_summary.tsv for the base lists. Check the model coefficient before interpreting the recorded contrast. File paths resolve from the launch directory. Native help, version and --compile are manual launcher modes. The native launcher also accepts four optional, delimited step blocks. Close each block with @: before the next Flow option. The release smoke example adds @de-plot-step: --vanilla @: before the reporting script. Leave all four empty for the ordinary forms. An unclosed plotting block can absorb a later --padj-cutoff value as an Rscript argument and leave the Flow default at 0.05. A misspelled block can also compile while its tokens reach none of these helpers. Inspect the child commands in the native --compile output when using manual blocks.\n\nTo pass extra arguments on the native Flow command line, add @NAME: followed by the child arguments and close the block with @:. Use the matching package version and command below for option help. The Flow supplies its own inputs, outputs and step settings. These slots are manual and have no typed CWL input. Omitting a block passes no extra arguments for that slot. A block takes effect only when its step runs.\n@deseq2-step: → bioconductor-rnaseq 3.23-r1 / rnaseq-deseq2\n@deseq2-shrink-step: → bioconductor-rnaseq 3.23-r1 / rnaseq-deseq2\n@pca-step: → bioconductor-rnaseq 3.23-r1 / rnaseq-pca\n@de-plot-step: → bioconductor-rnaseq 3.23-r1 / Rscript (interpreter options before the Flow script)",
  "inputs": [
    {
      "id": "counts",
      "type": "File",
      "label": "Unnormalized feature-by-sample count matrix",
      "doc": "Purpose: Supply the counts used to fit the differential expression model.\nValue: Tab-separated text with an LF header. Use one gene-column header and a unique sample ID for each remaining column. Supply at least two uniquely identified features. Use raw nonnegative counts. The tagged matrix can come from rnaseq-count-flow, rnaseq-expression-flow or a compatible source.\nIf omitted: Required for every mode.\nConditions: Count columns and metadata sample IDs must match exactly. The shell recognizes unsigned integer and ordinary decimal text. The pinned fitting helper rounds count values before fitting and reorders the matrix to the metadata sample order. Do not supply TPM, a VST matrix or normalized counts as raw input. Some input diagnostics can be followed by a successful header check; review 01_logs/steps/01_validate_inputs.log.\nExample: Use fixtures/counts.tsv, copied from the tagged testdata/counts.tsv with 40 named features and six sample columns.",
      "inputBinding": {
        "position": 1,
        "prefix": "--counts"
      },
      "taffish:cli": {
        "long": "--counts",
        "origin": "local"
      },
      "taffish:inputRole": "input-path"
    },
    {
      "id": "metadata",
      "type": "File",
      "label": "Sample metadata with experimental groups",
      "doc": "Purpose: Provide the sample IDs, contrast groups and any variables in the chosen design.\nValue: Tab-delimited with an LF header. One row per unique sample. Include the sample key and the named contrast factor. Both comparison levels need at least two samples each. Additional design covariates must be present and support an estimable design.\nIf omitted: Required in every mode.\nConditions: Use the same sample set as the matrix, with identical spelling. The group values are case-sensitive. Do not infer design space or group direction from the file order. Confirm replicates and design yourself. In this release a replicate-count diagnostic can appear even if the validation step continues to its final ID-set check.\nExample: fixtures/metadata.tsv can be the released teaching table with sample and condition columns: c1, c2 and c3 are control; t1, t2 and t3 are treated.",
      "inputBinding": {
        "position": 2,
        "prefix": "--metadata"
      },
      "taffish:cli": {
        "long": "--metadata",
        "origin": "local"
      },
      "taffish:inputRole": "input-path"
    },
    {
      "id": "design",
      "type": "string",
      "label": "DESeq2 design formula",
      "doc": "Purpose: Describe the statistical model for the supplied samples.\nValue: One formula string beginning with ~ and including at least one variable in the metadata. Use column names without whitespace. Supply the whole formula as one argument.\nIf omitted: Required; the Flow does not select a design from the metadata.\nConditions: The Flow removes all whitespace before calling the helper and writes the original value in the reports. Confirm the chosen formula is estimable. For a batch-adjusted design, represent the batches independently of the group comparison.\nExample: ~ condition is the one-factor model for the released two-group fixture. The block-adjusted example uses ~ batch + condition.",
      "inputBinding": {
        "position": 3,
        "prefix": "--design"
      },
      "taffish:cli": {
        "long": "--design",
        "origin": "local"
      }
    },
    {
      "id": "contrast",
      "type": "string",
      "label": "Factor, numerator and denominator",
      "doc": "Purpose: Identify the two groups to validate and report. Without a coefficient override, this sets the statistical comparison.\nValue: One value containing exactly three nonempty colon-separated fields, factor:numerator:denominator, matching the metadata header and group values. Choose distinct, replicated groups.\nIf omitted: Required even when a named coefficient supplies the estimate.\nConditions: For an ordinary contrast the reported log2 fold change uses the numerator relative to the denominator. If --coef is nonempty, the pinned helper uses that coefficient for its results instead. The Flow still validates and records this contrast and groups PCA/heatmap by its factor. Keep coefficient, factor levels and written contrast consistent when interpreting the reports.\nExample: condition:treated:control compares the treated teaching samples with control.",
      "inputBinding": {
        "position": 4,
        "prefix": "--contrast"
      },
      "taffish:cli": {
        "long": "--contrast",
        "origin": "local"
      }
    },
    {
      "id": "outdir",
      "type": "string",
      "label": "Dedicated result directory",
      "doc": "Purpose: Collect the result tables, gene lists, matrices, plots and run provenance in one place.\nValue: An explicit dedicated directory path. For ordinary CWL collection use a fresh relative name inside the runner working directory.\nIf omitted: Required for every mode.\nConditions: The native guard rejects the exact spellings empty, dot, double dot and /. Existing directories need --force. Avoid aliases of the working directory, root or inputs. Reading the input path is checked before an existing output tree is cleared; validation of its table contents comes later.\nExample: leaf-de-contrast is a fresh run directory.",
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
      "id": "sample_column",
      "type": "string?",
      "label": "Metadata sample-ID column",
      "doc": "Purpose: Name the metadata column whose values match the count-matrix sample headers.\nValue: An exact nonempty header from the supplied metadata.\nIf omitted: The native default is sample.\nConditions: Each sample ID must be present once and the set must agree with the count matrix. The same header is passed to the fitting and PCA helpers and to the plots.\nExample: library_id selects the renamed metadata header in the custom-headers example.",
      "inputBinding": {
        "position": 6,
        "prefix": "--sample-column"
      },
      "taffish:cli": {
        "long": "--sample-column",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "sample"
      }
    },
    {
      "id": "gene_column",
      "type": "string?",
      "label": "Count-matrix feature-ID column",
      "doc": "Purpose: Name the column containing each feature identifier.\nValue: An exact nonempty header in the count table. Supply unique nonempty identifiers.\nIf omitted: The native default is gene_id.\nConditions: The per-feature results table uses the gene_id output heading even when the input key has another name. The normalized-count and VST matrix outputs use the requested gene-column name. Use a count matrix containing only the feature key and sample counts.\nExample: feature_id selects the renamed input-matrix header in the custom-headers example.",
      "inputBinding": {
        "position": 7,
        "prefix": "--gene-column"
      },
      "taffish:cli": {
        "long": "--gene-column",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "gene_id"
      }
    },
    {
      "id": "padj_cutoff",
      "type": "double?",
      "label": "Adjusted p-value cutoff",
      "doc": "Purpose: Set the inclusive adjusted p-value threshold for the base gene lists and the unified MA, volcano and DE-count plots.\nValue: A number from 0 through 1. The native parser expects unsigned plain decimal notation, such as 0.05, with a leading digit.\nIf omitted: The release uses 0.05.\nConditions: The significance rule also needs a nonmissing fold change that reaches the absolute fold-change cutoff. The lists use the base table. The final MA, volcano and DE-count plots use results_shrunken.tsv and the two chosen cutoffs. A zero adjusted-p cutoff suppresses the horizontal reference line in the final volcano.\nExample: 0.1 sets the adjusted p-value cutoff to one tenth.",
      "inputBinding": {
        "position": 8,
        "prefix": "--padj-cutoff"
      },
      "taffish:cli": {
        "long": "--padj-cutoff",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "0.05"
      }
    },
    {
      "id": "lfc_cutoff",
      "type": "double?",
      "label": "Absolute log2 fold-change cutoff",
      "doc": "Purpose: Set the inclusive magnitude threshold used with adjusted p-value for the base lists and plotted DE groups.\nValue: A nonnegative number in log2 fold-change units, written with ordinary unsigned decimal digits.\nIf omitted: The native default is 1.\nConditions: The lists are derived from unshrunken results. With a zero cutoff, a zero fold change passing the adjusted p-value cutoff enters the base up list if the base value is zero. The plot code assigns Up first and then overwrites it with Down for a qualifying zero in the plotted table. Compare up_genes.tsv with plot_summary.tsv when interpreting a zero boundary. This threshold does not refit the DESeq2 model.\nExample: 1.5 requires an absolute log2 fold change of at least 1.5.",
      "inputBinding": {
        "position": 9,
        "prefix": "--lfc-cutoff"
      },
      "taffish:cli": {
        "long": "--lfc-cutoff",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "1"
      }
    },
    {
      "id": "fit_type",
      "type": [
        "null",
        {
          "type": "enum",
          "symbols": [
            "parametric",
            "local",
            "mean"
          ]
        }
      ],
      "label": "Dispersion fit type",
      "doc": "Purpose: Choose how DESeq2 fits dispersion as part of each model fit.\nValue: Choose parametric for the parametric trend, local for a local fit or mean for the mean-dispersion fit.\nIf omitted: The helper is called with parametric.\nConditions: The same fit type is forwarded to the base and any optional shrinkage pass. Whether the requested fit is suitable for a real matrix must be checked in the model diagnostics.\nExample: local is the fitting choice used by the release smoke fixture.",
      "inputBinding": {
        "position": 10,
        "prefix": "--fit-type"
      },
      "taffish:cli": {
        "long": "--fit-type",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "parametric"
      }
    },
    {
      "id": "lfc_shrink",
      "type": [
        "null",
        {
          "type": "enum",
          "symbols": [
            "none",
            "ashr",
            "apeglm"
          ]
        }
      ],
      "label": "Fold-change shrinkage method",
      "doc": "Purpose: Select the source of results_shrunken.tsv for the MA, volcano, DE-count and top-gene plots.\nValue: none copies the unshrunken table; ashr runs a second model pass with ashr shrinkage; apeglm runs a second pass using a named coefficient.\nIf omitted: The native default is none.\nConditions: The base results.tsv is written for every successful mode. apeglm needs the exact --coef from the fitted design. ashr can use the contrast or a supplied coefficient. Significant lists and ranked scores continue to use base results even when a second pass is requested.\nExample: ashr in the contrast-ashr example adds the second pass without supplying a coefficient.",
      "inputBinding": {
        "position": 11,
        "prefix": "--lfc-shrink"
      },
      "taffish:cli": {
        "long": "--lfc-shrink",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "none"
      }
    },
    {
      "id": "coef",
      "type": "string?",
      "label": "Exact fitted DESeq2 coefficient name",
      "doc": "Purpose: Request results for a particular fitted coefficient and supply the required target for apeglm.\nValue: One exact nonempty name from DESeq2 resultsNames(dds) for the model, coding and reference levels used.\nIf omitted: Without a coefficient the helper uses the required contrast for none or ashr. apeglm cannot proceed without one.\nConditions: A nonempty coefficient takes precedence in the base model result as well as any shrinkage pass. contrasts.tsv and methods.txt still describe the typed contrast. Record which resultNames entry was intended and confirm the direction before interpreting fold changes.\nExample: condition_treated_vs_control is the example under the stated control-reference design. Confirm the actual resultsNames value for your own design.",
      "inputBinding": {
        "position": 12,
        "prefix": "--coef"
      },
      "taffish:cli": {
        "long": "--coef",
        "origin": "local"
      }
    },
    {
      "id": "min_count",
      "type": "int?",
      "label": "Minimum raw count used for prefiltering",
      "doc": "Purpose: Set the per-sample count boundary used in the feature prefilter.\nValue: A nonnegative integer comparing against rounded counts before fitting.\nIf omitted: The native default is 1.\nConditions: A feature qualifies when at least min-samples values are greater than or equal to this threshold. If fewer than two features qualify, the pinned helper warns and uses all input features rather than an empty or one-row subset.\nExample: 5 asks that qualifying samples have at least five counts.",
      "inputBinding": {
        "position": 13,
        "prefix": "--min-count"
      },
      "taffish:cli": {
        "long": "--min-count",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "1"
      }
    },
    {
      "id": "min_samples",
      "type": "int?",
      "label": "Number of samples meeting the count threshold",
      "doc": "Purpose: Set how many samples must reach min-count for a feature to qualify for the prefilter.\nValue: A nonnegative integer number of samples across the input matrix.\nIf omitted: The native default is 2.\nConditions: Zero makes the sample-count comparison true for every feature. This is independent of the recommended replicate design and of the two-per-contrast-level validation. The helper falls back to all input genes if its prefilter retains fewer than two.\nExample: 3 requests at least three samples with counts meeting the chosen minimum.",
      "inputBinding": {
        "position": 14,
        "prefix": "--min-samples"
      },
      "taffish:cli": {
        "long": "--min-samples",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "2"
      }
    },
    {
      "id": "top_var",
      "type": "int?",
      "label": "Top variable features for PCA",
      "doc": "Purpose: Select the number of VST features used by the separate PCA helper.\nValue: A positive integer. The helper caps selection at the number of available features.\nIf omitted: The native default is 500.\nConditions: Selection is based on row variance of the base VST matrix. It does not restrict which features are fitted or enter the significance lists.\nExample: 10 selects up to ten high-variance features for the teaching PCA.",
      "inputBinding": {
        "position": 15,
        "prefix": "--top-var"
      },
      "taffish:cli": {
        "long": "--top-var",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "500"
      }
    },
    {
      "id": "top_heatmap",
      "type": "int?",
      "label": "Top variable features for the heatmap",
      "doc": "Purpose: Choose how many VST features to show in the heatmap.\nValue: A positive integer. The plotting code selects at most the number of VST rows present.\nIf omitted: The native default is 50.\nConditions: The heatmap row-scales the high-variance features. For the default clustering, use enough nonconstant rows and samples for meaningful distances. A value of 1 passes the CLI check but can leave too few rows to cluster. The separate top_genes_expression plot chooses up to 12 ranked IDs independently of this setting.\nExample: 10 asks for the ten most variable features in the teaching matrix.",
      "inputBinding": {
        "position": 16,
        "prefix": "--top-heatmap"
      },
      "taffish:cli": {
        "long": "--top-heatmap",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "50"
      }
    },
    {
      "id": "force",
      "type": "boolean?",
      "label": "Replace earlier managed outputs",
      "doc": "Purpose: Rerun the Flow in an existing, dedicated result directory.\nValue: A presence switch without an argument.\nIf omitted: An existing destination is refused.\nConditions: The Flow deletes 00_inputs, 01_logs, 02_intermediate, 03_results, 04_reports and run.manifest.json inside that directory, including any user files inside those subtrees. Other top-level entries remain. Later validation or fitting can still fail after replacement has started.\nExample: Select --force only when the dedicated classroom output can be replaced.",
      "inputBinding": {
        "position": 17,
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
      "label": "Complete differential expression run",
      "doc": "The named --outdir inside the CWL working area.",
      "outputBinding": {
        "glob": "$(inputs.outdir)"
      }
    }
  ],
  "taffish:streams": {
    "stderr": {
      "role": "diagnostic",
      "doc": "Progress, failure and output-location messages are written to stderr."
    }
  },
  "taffish:coverage": {
    "inputs": "partial",
    "outputs": "partial",
    "missingInputs": [
      "Native launcher controls -h/--help, -v/--version, --compile and -- are available on the command line.",
      "@deseq2-step: ... @: passes native arguments to rnaseq-deseq2 in the base pass, before the fixed --counts argument in both coefficient branches.",
      "@deseq2-shrink-step: ... @: passes native arguments to the second rnaseq-deseq2 call when shrinkage is ashr or apeglm, before --counts in either coefficient branch. The label in the release help names rnaseq-deseq2-shrink; the executable called is rnaseq-deseq2 with the requested shrink method.",
      "@pca-step: ... @: passes native arguments to rnaseq-pca, before the fixed --matrix argument.",
      "@de-plot-step: ... @: passes native arguments to Rscript, before the generated plotting script and its twelve positional arguments."
    ],
    "missingOutputs": [
      "Individual tables, plots, lists and helper intermediates are retained inside the Directory output."
    ],
    "basis": "All 17 ordinary analysis options are bound, including force. Exact metadata matching, the scientific design and fitted coefficient identity require checks against the supplied data. Ordered native tokens are entered manually with the named block delimiters. Omitted blocks supply zero additional arguments."
  },
  "taffish:verification": [
    {
      "kind": "documentation",
      "result": "pass",
      "scope": [
        "Compared the fixed Flow, teaching fixture and the pinned helpers for counts, coefficient precedence, the nine PDF/PNG pairs, the eleven plot summary metrics, coefficient selection and the zero-cutoff direction difference.",
        "Compared the four manual block declarations and their command-recording and invocation positions in all six helper branches. Each block appears after the child command name and before its fixed arguments."
      ],
      "evidence": "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/src/main.taf",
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
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/src/main.taf#L182-L200"
        ]
      },
      {
        "key": "design-text",
        "severity": "error",
        "doc": "Supply the model formula and its variable.",
        "assert": {
          "op": "all",
          "args": [
            {
              "op": "ne",
              "ref": {
                "input": "design"
              },
              "value": ""
            },
            {
              "op": "ne",
              "ref": {
                "input": "design"
              },
              "value": "~"
            }
          ]
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/src/main.taf#L166-L171"
        ]
      },
      {
        "key": "contrast-text",
        "severity": "error",
        "doc": "Supply a factor and two levels in one text value.",
        "assert": {
          "op": "ne",
          "ref": {
            "input": "contrast"
          },
          "value": ""
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/src/main.taf#L173-L176"
        ]
      },
      {
        "key": "named-sample-column",
        "severity": "error",
        "doc": "Specify a nonempty table header.",
        "assert": {
          "op": "ne",
          "ref": {
            "input": "sample_column"
          },
          "value": ""
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/src/main.taf#L268-L286"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "sample_column"
          }
        }
      },
      {
        "key": "named-gene-column",
        "severity": "error",
        "doc": "Specify a nonempty table header.",
        "assert": {
          "op": "ne",
          "ref": {
            "input": "gene_column"
          },
          "value": ""
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/src/main.taf#L268-L286"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "gene_column"
          }
        }
      },
      {
        "key": "adjusted-p-range",
        "severity": "error",
        "doc": "Use an adjusted p-value cutoff from zero to one.",
        "assert": {
          "op": "all",
          "args": [
            {
              "op": "ge",
              "ref": {
                "input": "padj_cutoff"
              },
              "value": 0
            },
            {
              "op": "le",
              "ref": {
                "input": "padj_cutoff"
              },
              "value": 1
            }
          ]
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/src/main.taf#L156-L157"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "padj_cutoff"
          }
        }
      },
      {
        "key": "minimum-lfc-cutoff",
        "severity": "error",
        "doc": "Use a value of at least 0.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "lfc_cutoff"
          },
          "value": 0
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/src/main.taf#L158-L164"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "lfc_cutoff"
          }
        }
      },
      {
        "key": "minimum-min-count",
        "severity": "error",
        "doc": "Use a value of at least 0.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "min_count"
          },
          "value": 0
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/src/main.taf#L158-L164"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "min_count"
          }
        }
      },
      {
        "key": "minimum-min-samples",
        "severity": "error",
        "doc": "Use a value of at least 0.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "min_samples"
          },
          "value": 0
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/src/main.taf#L158-L164"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "min_samples"
          }
        }
      },
      {
        "key": "minimum-top-var",
        "severity": "error",
        "doc": "Use a value of at least 1.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "top_var"
          },
          "value": 1
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/src/main.taf#L158-L164"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "top_var"
          }
        }
      },
      {
        "key": "minimum-top-heatmap",
        "severity": "error",
        "doc": "Use a value of at least 1.",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "top_heatmap"
          },
          "value": 1
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/src/main.taf#L158-L164"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "top_heatmap"
          }
        }
      },
      {
        "key": "apeglm-coef",
        "severity": "error",
        "doc": "Specify a nonempty model coefficient for apeglm.",
        "assert": {
          "op": "all",
          "args": [
            {
              "op": "defined",
              "ref": {
                "input": "coef"
              }
            },
            {
              "op": "ne",
              "ref": {
                "input": "coef"
              },
              "value": ""
            }
          ]
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/src/main.taf#L178-L180"
        ],
        "when": {
          "op": "eq",
          "ref": {
            "input": "lfc_shrink"
          },
          "value": "apeglm"
        }
      }
    ],
    "scenarios": [
      {
        "key": "contrast-none",
        "level": "basic",
        "kind": "analysis",
        "label": "Estimate the specified group contrast without shrinkage",
        "doc": "Use the metadata contrast for the base estimate and leave the coefficient unset. Keep the original fold changes in both result paths. Start with a count matrix, matching sample metadata, formula and contrast. Open both effect tables and compare plot_summary.tsv with the base-result lists and de_summary.tsv.",
        "context": {
          "stdin": "unused",
          "doc": "Supply named files. This Flow reads neither table from stdin."
        },
        "inputs": [
          {
            "input": "counts"
          },
          {
            "input": "metadata"
          },
          {
            "input": "design"
          },
          {
            "input": "contrast"
          },
          {
            "input": "outdir"
          },
          {
            "input": "sample_column"
          },
          {
            "input": "gene_column"
          },
          {
            "input": "padj_cutoff"
          },
          {
            "input": "lfc_cutoff"
          },
          {
            "input": "fit_type"
          },
          {
            "input": "lfc_shrink"
          },
          {
            "input": "coef"
          },
          {
            "input": "min_count"
          },
          {
            "input": "min_samples"
          },
          {
            "input": "top_var"
          },
          {
            "input": "top_heatmap"
          },
          {
            "input": "force"
          }
        ],
        "common": [
          {
            "input": "counts"
          },
          {
            "input": "metadata"
          },
          {
            "input": "design"
          },
          {
            "input": "contrast"
          },
          {
            "input": "outdir"
          }
        ],
        "rules": [
          {
            "key": "method-none",
            "severity": "error",
            "doc": "Select none shrinkage for this use.",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "lfc_shrink"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "lfc_shrink"
                  },
                  "value": "none"
                }
              ]
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/src/main.taf#L146-L154"
            ]
          },
          {
            "key": "use-contrast",
            "severity": "error",
            "doc": "Use the metadata contrast for the base estimate and leave the coefficient unset.",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "coef"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "coef"
                  },
                  "value": ""
                }
              ]
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/src/main.taf#L415-L432"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Copy this release’s testdata/counts.tsv and testdata/metadata.tsv into fixtures/ using the same filenames. They contain 40 example features and six matched samples, c1/c2/c3 in control and t1/t2/t3 in treated. Use a fresh output directory. Use the metadata contrast for the base estimate and leave the coefficient unset.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "counts"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/counts.tsv"
                }
              },
              {
                "ref": {
                  "input": "metadata"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/metadata.tsv"
                }
              },
              {
                "ref": {
                  "input": "design"
                },
                "value": "~ condition"
              },
              {
                "ref": {
                  "input": "contrast"
                },
                "value": "condition:treated:control"
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "leaf-de-contrast-none"
              }
            ]
          },
          {
            "key": "custom-headers-and-batch",
            "doc": "Start from the same two teaching tables. Rename gene_id to feature_id in counts-custom.tsv and sample to library_id in metadata-batch.tsv. Add a batch column with A, B, C, A, B, C for c1, c2, c3, t1, t2, t3 respectively. Both groups are present in each batch. Request the design including batch, the local fit and a fresh output directory.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "counts"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/counts-custom.tsv"
                }
              },
              {
                "ref": {
                  "input": "metadata"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/metadata-batch.tsv"
                }
              },
              {
                "ref": {
                  "input": "design"
                },
                "value": "~ batch + condition"
              },
              {
                "ref": {
                  "input": "contrast"
                },
                "value": "condition:treated:control"
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "leaf-de-batch"
              },
              {
                "ref": {
                  "input": "sample_column"
                },
                "value": "library_id"
              },
              {
                "ref": {
                  "input": "gene_column"
                },
                "value": "feature_id"
              },
              {
                "ref": {
                  "input": "fit_type"
                },
                "value": "local"
              },
              {
                "ref": {
                  "input": "min_count"
                },
                "value": 5
              },
              {
                "ref": {
                  "input": "min_samples"
                },
                "value": 3
              }
            ]
          },
          {
            "key": "zero-fold-change-boundary",
            "doc": "Use the released teaching tables and keep the base estimates. At an exact zero fold change meeting the adjusted-p threshold, compare the base up_genes.tsv with the down_for_volcano count in plot_summary.tsv. The direction assignments follow different branches even when both result tables contain identical bytes.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "counts"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/counts.tsv"
                }
              },
              {
                "ref": {
                  "input": "metadata"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/metadata.tsv"
                }
              },
              {
                "ref": {
                  "input": "design"
                },
                "value": "~ condition"
              },
              {
                "ref": {
                  "input": "contrast"
                },
                "value": "condition:treated:control"
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "leaf-de-zero-cutoff"
              },
              {
                "ref": {
                  "input": "lfc_cutoff"
                },
                "value": 0
              },
              {
                "ref": {
                  "input": "padj_cutoff"
                },
                "value": 0.05
              }
            ]
          }
        ],
        "results": [
          "tree",
          "tables",
          "matrices",
          "lists",
          "plots",
          "provenance",
          "replace",
          "messages",
          "sample-qc",
          "top-expression"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/docs/help.md",
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/testdata/counts.tsv",
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/testdata/metadata.tsv",
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/src/main.taf#L415-L475",
          "https://github.com/taffish/bioconductor-rnaseq/blob/cb26b858867006d8646b15b5452e45ad75763b59/docker/R/rnaseq_deseq2.R#L85-L121"
        ]
      },
      {
        "key": "coefficient-none",
        "level": "basic",
        "kind": "analysis",
        "label": "Estimate a named coefficient without shrinkage",
        "doc": "Select the named coefficient for both the base result and any second pass. This teaching design assumes control is the reference and condition_treated_vs_control is a fitted resultsNames entry. Keep the original fold changes in both result paths. Start with a count matrix, matching sample metadata, formula and contrast. Open both effect tables and compare plot_summary.tsv with the base-result lists and de_summary.tsv.",
        "context": {
          "stdin": "unused",
          "doc": "Supply named files. This Flow reads neither table from stdin."
        },
        "inputs": [
          {
            "input": "counts"
          },
          {
            "input": "metadata"
          },
          {
            "input": "design"
          },
          {
            "input": "contrast"
          },
          {
            "input": "outdir"
          },
          {
            "input": "sample_column"
          },
          {
            "input": "gene_column"
          },
          {
            "input": "padj_cutoff"
          },
          {
            "input": "lfc_cutoff"
          },
          {
            "input": "fit_type"
          },
          {
            "input": "lfc_shrink"
          },
          {
            "input": "coef"
          },
          {
            "input": "min_count"
          },
          {
            "input": "min_samples"
          },
          {
            "input": "top_var"
          },
          {
            "input": "top_heatmap"
          },
          {
            "input": "force"
          }
        ],
        "common": [
          {
            "input": "counts"
          },
          {
            "input": "metadata"
          },
          {
            "input": "design"
          },
          {
            "input": "contrast"
          },
          {
            "input": "outdir"
          },
          {
            "input": "coef"
          }
        ],
        "rules": [
          {
            "key": "method-none",
            "severity": "error",
            "doc": "Select none shrinkage for this use.",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "lfc_shrink"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "lfc_shrink"
                  },
                  "value": "none"
                }
              ]
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/src/main.taf#L146-L154"
            ]
          },
          {
            "key": "named-coefficient",
            "severity": "error",
            "doc": "Select the named coefficient for both the base result and any second pass. This teaching design assumes control is the reference and condition_treated_vs_control is a fitted resultsNames entry.",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "coef"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "coef"
                  },
                  "value": ""
                }
              ]
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/src/main.taf#L415-L432"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Copy this release’s testdata/counts.tsv and testdata/metadata.tsv into fixtures/ using the same filenames. They contain 40 example features and six matched samples, c1/c2/c3 in control and t1/t2/t3 in treated. Use a fresh output directory. Select the named coefficient for both the base result and any second pass. This teaching design assumes control is the reference and condition_treated_vs_control is a fitted resultsNames entry.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "counts"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/counts.tsv"
                }
              },
              {
                "ref": {
                  "input": "metadata"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/metadata.tsv"
                }
              },
              {
                "ref": {
                  "input": "design"
                },
                "value": "~ condition"
              },
              {
                "ref": {
                  "input": "contrast"
                },
                "value": "condition:treated:control"
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "leaf-de-coefficient-none"
              },
              {
                "ref": {
                  "input": "coef"
                },
                "value": "condition_treated_vs_control"
              }
            ]
          }
        ],
        "results": [
          "tree",
          "tables",
          "matrices",
          "lists",
          "plots",
          "provenance",
          "replace",
          "messages",
          "sample-qc",
          "top-expression"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/docs/help.md",
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/testdata/counts.tsv",
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/testdata/metadata.tsv",
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/src/main.taf#L415-L475",
          "https://github.com/taffish/bioconductor-rnaseq/blob/cb26b858867006d8646b15b5452e45ad75763b59/docker/R/rnaseq_deseq2.R#L85-L121"
        ]
      },
      {
        "key": "contrast-ashr",
        "level": "basic",
        "kind": "analysis",
        "label": "Estimate the specified group contrast with ashr shrinkage",
        "doc": "Use the metadata contrast for the base estimate and leave the coefficient unset. Request a second fit to obtain the ashr-shrunken table and its unified report plots. Start with a count matrix, matching sample metadata, formula and contrast. Open both effect tables and compare plot_summary.tsv with the base-result lists and de_summary.tsv.",
        "context": {
          "stdin": "unused",
          "doc": "Supply named files. This Flow reads neither table from stdin."
        },
        "inputs": [
          {
            "input": "counts"
          },
          {
            "input": "metadata"
          },
          {
            "input": "design"
          },
          {
            "input": "contrast"
          },
          {
            "input": "outdir"
          },
          {
            "input": "sample_column"
          },
          {
            "input": "gene_column"
          },
          {
            "input": "padj_cutoff"
          },
          {
            "input": "lfc_cutoff"
          },
          {
            "input": "fit_type"
          },
          {
            "input": "lfc_shrink"
          },
          {
            "input": "coef"
          },
          {
            "input": "min_count"
          },
          {
            "input": "min_samples"
          },
          {
            "input": "top_var"
          },
          {
            "input": "top_heatmap"
          },
          {
            "input": "force"
          }
        ],
        "common": [
          {
            "input": "counts"
          },
          {
            "input": "metadata"
          },
          {
            "input": "design"
          },
          {
            "input": "contrast"
          },
          {
            "input": "outdir"
          },
          {
            "input": "lfc_shrink"
          }
        ],
        "rules": [
          {
            "key": "method-ashr",
            "severity": "error",
            "doc": "Select ashr shrinkage for this use.",
            "assert": {
              "op": "eq",
              "ref": {
                "input": "lfc_shrink"
              },
              "value": "ashr"
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/src/main.taf#L146-L154"
            ]
          },
          {
            "key": "use-contrast",
            "severity": "error",
            "doc": "Use the metadata contrast for the base estimate and leave the coefficient unset.",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "coef"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "coef"
                  },
                  "value": ""
                }
              ]
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/src/main.taf#L415-L432"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Copy this release’s testdata/counts.tsv and testdata/metadata.tsv into fixtures/ using the same filenames. They contain 40 example features and six matched samples, c1/c2/c3 in control and t1/t2/t3 in treated. Use a fresh output directory. Use the metadata contrast for the base estimate and leave the coefficient unset.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "counts"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/counts.tsv"
                }
              },
              {
                "ref": {
                  "input": "metadata"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/metadata.tsv"
                }
              },
              {
                "ref": {
                  "input": "design"
                },
                "value": "~ condition"
              },
              {
                "ref": {
                  "input": "contrast"
                },
                "value": "condition:treated:control"
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "leaf-de-contrast-ashr"
              },
              {
                "ref": {
                  "input": "lfc_shrink"
                },
                "value": "ashr"
              }
            ]
          },
          {
            "key": "report-thresholds",
            "doc": "Use the matched teaching inputs from minimal. Set both list and plot cutoffs. Request up to ten high-variance features for PCA and the variable-feature heatmap. The top-expression panel has its own 12-ID ceiling. Refresh a dedicated disposable output tree.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "counts"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/counts.tsv"
                }
              },
              {
                "ref": {
                  "input": "metadata"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/metadata.tsv"
                }
              },
              {
                "ref": {
                  "input": "design"
                },
                "value": "~ condition"
              },
              {
                "ref": {
                  "input": "contrast"
                },
                "value": "condition:treated:control"
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "leaf-de-report"
              },
              {
                "ref": {
                  "input": "lfc_shrink"
                },
                "value": "ashr"
              },
              {
                "ref": {
                  "input": "padj_cutoff"
                },
                "value": 0.1
              },
              {
                "ref": {
                  "input": "lfc_cutoff"
                },
                "value": 1.5
              },
              {
                "ref": {
                  "input": "top_var"
                },
                "value": 10
              },
              {
                "ref": {
                  "input": "top_heatmap"
                },
                "value": 10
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
          "tables",
          "matrices",
          "lists",
          "plots",
          "provenance",
          "replace",
          "messages",
          "sample-qc",
          "top-expression"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/docs/help.md",
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/testdata/counts.tsv",
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/testdata/metadata.tsv",
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/src/main.taf#L415-L475",
          "https://github.com/taffish/bioconductor-rnaseq/blob/cb26b858867006d8646b15b5452e45ad75763b59/docker/R/rnaseq_deseq2.R#L85-L121"
        ]
      },
      {
        "key": "coefficient-ashr",
        "level": "basic",
        "kind": "analysis",
        "label": "Estimate a named coefficient with ashr shrinkage",
        "doc": "Select the named coefficient for both the base result and any second pass. This teaching design assumes control is the reference and condition_treated_vs_control is a fitted resultsNames entry. Request a second fit to obtain the ashr-shrunken table and its unified report plots. Start with a count matrix, matching sample metadata, formula and contrast. Open both effect tables and compare plot_summary.tsv with the base-result lists and de_summary.tsv.",
        "context": {
          "stdin": "unused",
          "doc": "Supply named files. This Flow reads neither table from stdin."
        },
        "inputs": [
          {
            "input": "counts"
          },
          {
            "input": "metadata"
          },
          {
            "input": "design"
          },
          {
            "input": "contrast"
          },
          {
            "input": "outdir"
          },
          {
            "input": "sample_column"
          },
          {
            "input": "gene_column"
          },
          {
            "input": "padj_cutoff"
          },
          {
            "input": "lfc_cutoff"
          },
          {
            "input": "fit_type"
          },
          {
            "input": "lfc_shrink"
          },
          {
            "input": "coef"
          },
          {
            "input": "min_count"
          },
          {
            "input": "min_samples"
          },
          {
            "input": "top_var"
          },
          {
            "input": "top_heatmap"
          },
          {
            "input": "force"
          }
        ],
        "common": [
          {
            "input": "counts"
          },
          {
            "input": "metadata"
          },
          {
            "input": "design"
          },
          {
            "input": "contrast"
          },
          {
            "input": "outdir"
          },
          {
            "input": "lfc_shrink"
          },
          {
            "input": "coef"
          }
        ],
        "rules": [
          {
            "key": "method-ashr",
            "severity": "error",
            "doc": "Select ashr shrinkage for this use.",
            "assert": {
              "op": "eq",
              "ref": {
                "input": "lfc_shrink"
              },
              "value": "ashr"
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/src/main.taf#L146-L154"
            ]
          },
          {
            "key": "named-coefficient",
            "severity": "error",
            "doc": "Select the named coefficient for both the base result and any second pass. This teaching design assumes control is the reference and condition_treated_vs_control is a fitted resultsNames entry.",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "coef"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "coef"
                  },
                  "value": ""
                }
              ]
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/src/main.taf#L415-L432"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Copy this release’s testdata/counts.tsv and testdata/metadata.tsv into fixtures/ using the same filenames. They contain 40 example features and six matched samples, c1/c2/c3 in control and t1/t2/t3 in treated. Use a fresh output directory. Select the named coefficient for both the base result and any second pass. This teaching design assumes control is the reference and condition_treated_vs_control is a fitted resultsNames entry.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "counts"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/counts.tsv"
                }
              },
              {
                "ref": {
                  "input": "metadata"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/metadata.tsv"
                }
              },
              {
                "ref": {
                  "input": "design"
                },
                "value": "~ condition"
              },
              {
                "ref": {
                  "input": "contrast"
                },
                "value": "condition:treated:control"
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "leaf-de-coefficient-ashr"
              },
              {
                "ref": {
                  "input": "lfc_shrink"
                },
                "value": "ashr"
              },
              {
                "ref": {
                  "input": "coef"
                },
                "value": "condition_treated_vs_control"
              }
            ]
          }
        ],
        "results": [
          "tree",
          "tables",
          "matrices",
          "lists",
          "plots",
          "provenance",
          "replace",
          "messages",
          "sample-qc",
          "top-expression"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/docs/help.md",
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/testdata/counts.tsv",
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/testdata/metadata.tsv",
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/src/main.taf#L415-L475",
          "https://github.com/taffish/bioconductor-rnaseq/blob/cb26b858867006d8646b15b5452e45ad75763b59/docker/R/rnaseq_deseq2.R#L85-L121"
        ]
      },
      {
        "key": "coefficient-apeglm",
        "level": "basic",
        "kind": "analysis",
        "label": "Estimate a named coefficient with apeglm shrinkage",
        "doc": "Select the named coefficient for both the base result and any second pass. This teaching design assumes control is the reference and condition_treated_vs_control is a fitted resultsNames entry. Request a second pass to shrink that coefficient with apeglm. Start with a count matrix, matching sample metadata, formula and contrast. Open both effect tables and compare plot_summary.tsv with the base-result lists and de_summary.tsv.",
        "context": {
          "stdin": "unused",
          "doc": "Supply named files. This Flow reads neither table from stdin."
        },
        "inputs": [
          {
            "input": "counts"
          },
          {
            "input": "metadata"
          },
          {
            "input": "design"
          },
          {
            "input": "contrast"
          },
          {
            "input": "outdir"
          },
          {
            "input": "sample_column"
          },
          {
            "input": "gene_column"
          },
          {
            "input": "padj_cutoff"
          },
          {
            "input": "lfc_cutoff"
          },
          {
            "input": "fit_type"
          },
          {
            "input": "lfc_shrink"
          },
          {
            "input": "coef"
          },
          {
            "input": "min_count"
          },
          {
            "input": "min_samples"
          },
          {
            "input": "top_var"
          },
          {
            "input": "top_heatmap"
          },
          {
            "input": "force"
          }
        ],
        "common": [
          {
            "input": "counts"
          },
          {
            "input": "metadata"
          },
          {
            "input": "design"
          },
          {
            "input": "contrast"
          },
          {
            "input": "outdir"
          },
          {
            "input": "lfc_shrink"
          },
          {
            "input": "coef"
          }
        ],
        "rules": [
          {
            "key": "method-apeglm",
            "severity": "error",
            "doc": "Select apeglm shrinkage for this use.",
            "assert": {
              "op": "eq",
              "ref": {
                "input": "lfc_shrink"
              },
              "value": "apeglm"
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/src/main.taf#L146-L154"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Copy this release’s testdata/counts.tsv and testdata/metadata.tsv into fixtures/ using the same filenames. They contain 40 example features and six matched samples, c1/c2/c3 in control and t1/t2/t3 in treated. Use a fresh output directory. Select the named coefficient for both the base result and any second pass. This teaching design assumes control is the reference and condition_treated_vs_control is a fitted resultsNames entry.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "counts"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/counts.tsv"
                }
              },
              {
                "ref": {
                  "input": "metadata"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/metadata.tsv"
                }
              },
              {
                "ref": {
                  "input": "design"
                },
                "value": "~ condition"
              },
              {
                "ref": {
                  "input": "contrast"
                },
                "value": "condition:treated:control"
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "leaf-de-coefficient-apeglm"
              },
              {
                "ref": {
                  "input": "lfc_shrink"
                },
                "value": "apeglm"
              },
              {
                "ref": {
                  "input": "coef"
                },
                "value": "condition_treated_vs_control"
              }
            ]
          }
        ],
        "results": [
          "tree",
          "tables",
          "matrices",
          "lists",
          "plots",
          "provenance",
          "replace",
          "messages",
          "sample-qc",
          "top-expression"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/docs/help.md",
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/testdata/counts.tsv",
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/testdata/metadata.tsv",
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/src/main.taf#L415-L475",
          "https://github.com/taffish/bioconductor-rnaseq/blob/cb26b858867006d8646b15b5452e45ad75763b59/docker/R/rnaseq_deseq2.R#L85-L121"
        ]
      }
    ],
    "results": [
      {
        "key": "tree",
        "label": "Collect the complete run directory",
        "doc": "The named run directory contains input snapshots, logs, modeling intermediates, result tables and reports. The CWL Directory output collects a relative path inside the working area. A failure may leave partial outputs.",
        "kind": "directory",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/src/main.taf#L182-L238"
        ],
        "output": "run_directory"
      },
      {
        "key": "tables",
        "label": "Distinguish the two effect tables",
        "doc": "<outdir>/03_results/de/results.tsv contains the unshrunken result. results_shrunken.tsv in the same directory is a byte copy when shrinkage is none; ashr and apeglm produce it from a second helper pass. With --coef the base result also refers to that named coefficient. Check it against the design and the declared contrast. The per-feature result table has gene_id, log2FoldChange and padj; unavailable statistics may be NA.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/src/main.taf#L415-L475",
          "https://github.com/taffish/bioconductor-rnaseq/blob/cb26b858867006d8646b15b5452e45ad75763b59/docker/R/rnaseq_deseq2.R#L85-L131"
        ]
      },
      {
        "key": "matrices",
        "label": "Find normalized counts and the VST matrix",
        "doc": "03_results/de/normalized_counts.tsv and 03_results/de/vst_matrix.tsv come from the base fit. Their first header is the chosen gene-column name. The final public MA plot is redrawn by the reporting step. The intermediate helper MA remains in 02_intermediate/deseq2/. Inspect the base helper log if thresholds retained very few input features.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/src/main.taf#L465-L476",
          "https://github.com/taffish/bioconductor-rnaseq/blob/cb26b858867006d8646b15b5452e45ad75763b59/docker/R/rnaseq_deseq2.R#L63-L84",
          "https://github.com/taffish/bioconductor-rnaseq/blob/cb26b858867006d8646b15b5452e45ad75763b59/docker/R/rnaseq_deseq2.R#L133-L140"
        ]
      },
      {
        "key": "lists",
        "label": "Read the base-result lists and ranking",
        "doc": "03_results/gene_lists/up_genes.tsv, down_genes.tsv and significant_genes.tsv use results.tsv. Adjusted p-value and absolute log2 fold-change boundaries are inclusive, and literal NA values are skipped. With lfc-cutoff zero, exactly zero qualifies in the up branch first. A header-only significant list is possible. ranked_genes.tsv instead sorts descending by the base stat, falling back to base log2FoldChange when stat is missing. It is not limited to significant rows.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/src/main.taf#L847-L907"
        ]
      },
      {
        "key": "plots",
        "label": "Read the final MA, volcano and differential gene counts",
        "doc": "In 03_results/plots/ the final ma_plot, volcano_plot and deg_counts_barplot each have a PDF and a PNG. They use results_shrunken.tsv and both chosen cutoffs. plot_summary.tsv reports up_for_volcano, down_for_volcano, significant_for_volcano and not_significant_for_volcano from these plotted statuses. When both the fold-change cutoff and a qualifying fold change are zero, the later Down assignment wins here. The base up list takes that row first. Even at other cutoffs the counts can differ when shrinkage changes the selected values. Inspect 03_results/de/results.tsv for the lists and 03_results/de/results_shrunken.tsv for plotted results.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/src/main.taf#L570-L658",
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/src/main.taf#L775-L804",
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/src/main.taf#L807-L839",
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/src/main.taf#L849-L889"
        ]
      },
      {
        "key": "provenance",
        "label": "Trace the model, reports and validation",
        "doc": "04_reports/de_summary.tsv and its copy flow_summary.tsv summarize the base-result lists. contrasts.tsv and methods.txt retain the requested contrast, even if --coef selected a different model coefficient. Cross-check the coef parameter in run.manifest.json, the actual commands in 04_reports/commands.sh, and the model metadata. 00_inputs/ preserves the count and metadata tables; 01_logs/flow.log and its steps record each phase. Read 01_logs/steps/01_validate_inputs.log for diagnostics even if it ends with sample_match exact. The additional shrinkage step log is conditional. For manual step blocks, compare 04_reports/commands.sh and 01_logs/steps/ with the actual helper and argument order. The shrink step is skipped for none. Its manual block targets the second invocation of rnaseq-deseq2.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/src/main.taf#L904-L993",
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/src/main.taf#L257-L266",
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/src/main.taf#L339-L409",
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/src/main.taf#L441-L463",
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/docs/help.md#L117-L124",
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/src/main.taf#L419-L433",
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/src/main.taf#L440-L456",
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/src/main.taf#L479-L486",
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/src/main.taf#L808-L815"
        ]
      },
      {
        "key": "replace",
        "label": "Understand managed output replacement",
        "doc": "If force is selected for an existing dedicated directory, its five managed subtrees and root manifest are removed before validating the count and metadata contents.",
        "kind": "side-effect",
        "quantity": "unknown",
        "evidence": [
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/src/main.taf#L191-L201"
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
        "label": "Find progress and output locations",
        "doc": "The Flow writes progress and errors to stderr and, after initialization, to 01_logs/flow.log. Completion messages give the result and report directories. Tables and plots are file outputs.",
        "kind": "stderr",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/src/main.taf#L995-L996"
        ]
      },
      {
        "key": "sample-qc",
        "label": "Relate sample QC plots to the input matrices",
        "doc": "In 03_results/plots/, open pca_plot.pdf or .png and check pca_scores.tsv and pca_variance.tsv. The PCA helper uses top-var VST features; the reporting step redraws the public PCA. heatmap uses up to top-heatmap high-variance VST rows, row-scaled. sample_correlation_heatmap uses Pearson correlation across the VST matrix with pairwise-complete observations. expression_distribution shows VST values by sample; normalized_count_distribution shows log10(normalized count + 1). Each of these plot stems also has a PDF and a PNG. The report uses the supplied metadata sample order and requested contrast factor for group labels. Check plotted_heatmap_genes, pca_samples, sample_correlation_samples and distribution_samples in plot_summary.tsv.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/src/main.taf#L660-L758",
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/src/main.taf#L592-L608",
          "https://github.com/taffish/bioconductor-rnaseq/blob/cb26b858867006d8646b15b5452e45ad75763b59/docker/R/rnaseq_pca.R#L60-L88",
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/src/main.taf#L776-L804"
        ]
      },
      {
        "key": "top-expression",
        "label": "Look up the genes selected for the expression panels",
        "doc": "top_genes_expression.pdf and .png in 03_results/plots/ show group-wise VST values. The plotter orders the selected DE result table by ascending adjusted p-value, breaking ties with larger absolute log2 fold change first. It chooses up to 12 rows with a gene ID, including available nonsignificant rows when applicable. top-heatmap controls the separate variable-feature heatmap. In plot_summary.tsv, top_expression_genes counts selected IDs. The final manifest names the nine PDF plots; sibling PNGs are checked separately by the Flow.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/src/main.taf#L760-L804",
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/src/main.taf#L816-L838",
          "https://github.com/taffish/rnaseq-de-flow/blob/b1d03524100dcf85e7b80d08fd2f2f1e6006f255/src/main.taf#L972-L986"
        ]
      }
    ],
    "coverage": {
      "rules": "partial",
      "scenarios": "complete",
      "results": "partial",
      "bindings": "partial",
      "basis": "Five common choices cover contrast or named-coefficient results under none and ashr, and the required named-coefficient mode for apeglm. Numeric ranges and example choices are machine checked. Verify exact formula syntax, contrast fields, metadata values, replication, model estimability, coefficient names and real fit behavior separately. The report paths, filenames and matrix contracts assume that extra native options retain the required helper outputs."
    }
  }
}
