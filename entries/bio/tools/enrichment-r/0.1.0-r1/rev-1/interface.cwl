{
  "cwlVersion": "v1.2",
  "$namespaces": {
    "taffish": "https://taffish.com/ns/cwl#"
  },
  "taffish:profile": "help-v1-draft5",
  "taffish:revision": 1,
  "taffish:status": "ready",
  "taffish:baseLanguage": "en",
  "taffish:entryCoverage": "complete",
  "taffish:entryBasis": "The release owns enrichment-r-run and enrichment-r-versions. Three host wrapper queries, the primary program's three data modes and information queries, and the component helper's meaningful queries are included. Rscript and the installed R libraries are dependencies. Their own command-line and programming interfaces belong to their respective projects.",
  "taffish:app": {
    "repository": "https://github.com/taffish/enrichment-r",
    "name": "enrichment-r",
    "version": "0.1.0-r1",
    "command": "taf-enrichment-r"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose an enrichment-r task",
      "doc": "Select ORA for an unranked shortlist, GSEA for a scored list, or combined for both. A local GMT and an output directory are required for each analysis. Choose a query to inspect wrapper, native CLI or component versions. Wrapper -h and --help display this overview.",
      "baseCommand": [
        "taf-enrichment-r",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Prints the tagged package help with input and output formats.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics",
          "doc": "The tested queries left stderr empty. A malformed invocation can report an error here.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "All named tasks here take named files, directories or no data. Leave stdin unused."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Prints the tagged package help with input and output formats."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The tested queries left stderr empty. A malformed invocation can report an error here."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/docs/help.md"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#package-version",
            "#compile-default",
            "#analysis",
            "#native-info",
            "#components"
          ]
        },
        "aliases": [],
        "groups": [
          {
            "key": "options",
            "label": "Inputs and options",
            "inputs": []
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "read",
            "label": "Read the packaging guide",
            "doc": "Read the package help, then choose the data or information form for your task.",
            "kind": "navigation",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/host-01/result.json"
            ],
            "context": {
              "stdin": "unused",
              "doc": "This query reads no files or input stream."
            },
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the package help, then choose the data or information form for your task.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Prints the tagged package help with input and output formats.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/host-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The tested queries left stderr empty. A malformed invocation can report an error here.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/host-01/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#package-version",
      "class": "CommandLineTool",
      "label": "Identify the TAFFISH release",
      "doc": "Use --version or -v to read the exact packaging revision.",
      "baseCommand": [
        "taf-enrichment-r",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Prints launcher, package, version 0.1.0-r1, kind and repository.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics",
          "doc": "The tested queries left stderr empty. A malformed invocation can report an error here.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "All named tasks here take named files, directories or no data. Leave stdin unused."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Prints launcher, package, version 0.1.0-r1, kind and repository."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The tested queries left stderr empty. A malformed invocation can report an error here."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/docs/help.md"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "callable",
          "targets": []
        },
        "aliases": [],
        "groups": [
          {
            "key": "options",
            "label": "Inputs and options",
            "inputs": []
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "read",
            "label": "Read the packaging version",
            "doc": "No data are needed. The version line contains the complete packaging revision.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/host-01/result.json"
            ],
            "context": {
              "stdin": "unused",
              "doc": "This query reads no files or input stream."
            },
            "examples": [
              {
                "key": "minimal",
                "doc": "No data are needed. The version line contains the complete packaging revision.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Prints launcher, package, version 0.1.0-r1, kind and repository.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/host-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The tested queries left stderr empty. A malformed invocation can report an error here.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/host-01/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#compile-default",
      "class": "CommandLineTool",
      "label": "Inspect the default container invocation",
      "doc": "Print the shell command for the default enrichment-r-run entry. When previewing a native query, use --compile enrichment-r-run --help. In this wrapper --compile -- --help keeps the extra -- in its displayed command. The normal -- --help route forwards just --help.",
      "baseCommand": [
        "taf-enrichment-r",
        "--compile"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Prints generated shell code for the selected backend.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics",
          "doc": "The tested queries left stderr empty. A malformed invocation can report an error here.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "All named tasks here take named files, directories or no data. Leave stdin unused."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Prints generated shell code for the selected backend."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The tested queries left stderr empty. A malformed invocation can report an error here."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/host-01/result.json"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "callable",
          "targets": []
        },
        "aliases": [],
        "groups": [
          {
            "key": "options",
            "label": "Inputs and options",
            "inputs": []
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "read",
            "label": "Inspect the default launch",
            "doc": "Read the generated shell to see the image and packaged executable without starting a container.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/host-01/result.json",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/routes-01/result.json",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/src/main.taf"
            ],
            "context": {
              "stdin": "unused",
              "doc": "This query reads no files or input stream."
            },
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the generated shell to see the image and packaged executable without starting a container.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Prints generated shell code for the selected backend.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/host-01/result.json",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/routes-01/result.json",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The tested queries left stderr empty. A malformed invocation can report an error here.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/host-01/result.json",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/routes-01/result.json",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#analysis",
      "class": "CommandLineTool",
      "label": "Run offline gene-set enrichment",
      "doc": "Use a gene list for ORA, ranked scores for GSEA, or both. Supply a local GMT in the same identifier space and a writable output directory. The wrapper accepts the data flags directly, following --, or after the explicit enrichment-r-run command. All three routes produced the same ORA table on the tagged data. Use the information queries for help and versions.",
      "baseCommand": [
        "taf-enrichment-r"
      ],
      "inputs": [
        {
          "id": "gene_list",
          "label": "Query gene list",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--gene-list",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Test which GMT sets contain more members of the supplied shortlist than expected from the background.\nValue: A tab-separated file with the ID column, or a single column of IDs with no header. Provide one gene per row. IDs use the same spelling as the GMT.\nIf omitted: ORA is skipped. Provide ranked genes to run GSEA, or supply this list for ORA.\nConditions: IDs are trimmed and must be unique among nonempty records. Only IDs in the ORA universe count toward GeneRatio.\nExample: gene_list.tsv contains a gene_id header followed by A, B and C.",
          "taffish:cli": {
            "origin": "local",
            "long": "--gene-list"
          },
          "taffish:nativeDefault": {
            "doc": "ORA is skipped. Provide ranked genes to run GSEA, or supply this list for ORA."
          }
        },
        {
          "id": "ranked_genes",
          "label": "Ranked genes and scores",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--ranked-genes",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Calculate preranked GSEA from signed numerical scores assigned to gene IDs.\nValue: A tab-separated table with an ID column and a score column. Provide finite signed scores for distinct, case-sensitive IDs.\nIf omitted: GSEA is skipped. Provide a gene list to run ORA, or supply this table for GSEA.\nConditions: The parser drops rows with missing IDs or unparseable scores, rejects duplicate retained IDs and sorts scores in descending order. Input row order need not match the ranking.\nExample: ranked_genes.tsv has columns gene_id and score, with A at 3 and H at -5.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ranked-genes"
          },
          "taffish:nativeDefault": {
            "doc": "GSEA is skipped. Provide a gene list to run ORA, or supply this table for GSEA."
          }
        },
        {
          "id": "gene_sets",
          "label": "GMT gene sets",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "prefix": "--gene-sets",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Define the sets to test and their descriptions. In ORA this file also supplies the default background.\nValue: A tab-separated GMT file without a header. Each line begins with set ID and description, followed by at least one member ID. At least one set must have usable members.\nIf omitted: Every analysis requires this file.\nConditions: Set IDs must be unique. The reader removes repeated members within each set. Sizes are checked after intersecting with the applicable genes.\nExample: gene_sets.gmt defines set_alpha, set_beta and set_gamma.",
          "taffish:cli": {
            "origin": "local",
            "long": "--gene-sets"
          },
          "taffish:nativeDefault": {
            "doc": "Every analysis requires this file."
          }
        },
        {
          "id": "background",
          "label": "ORA background genes",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--background",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Choose the eligible genes for the ORA sampling universe.\nValue: A tab-separated gene list using the same ID-column rule as the shortlist. All unique supplied members count toward the background, including genes outside the GMT.\nIf omitted: ORA uses the union of distinct genes in the GMT. The summary then records background_count as 0 and background_source as gmt_union.\nConditions: The list and each set are intersected with this universe. GSEA uses its ranked genes. If a background file is provided with GSEA alone it is read and recorded, and must still be valid.\nExample: background.tsv supplies genes A through J.",
          "taffish:cli": {
            "origin": "local",
            "long": "--background"
          },
          "taffish:nativeDefault": {
            "doc": "ORA uses the union of distinct genes in the GMT. The summary then records background_count as 0 and background_source as gmt_union."
          }
        },
        {
          "id": "outdir",
          "label": "Result directory",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--outdir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write both result tables, a summary, component versions, a run manifest and the requested plots to one directory.\nValue: A writable directory path. For CWL collection, choose a new relative path inside the job working directory. A nested relative path is supported.\nIf omitted: Every analysis requires an output directory.\nConditions: An absent directory or an existing empty directory works. A nonempty directory requires --overwrite. Parent directories are created before the data are parsed, so a failed read can leave a directory.\nExample: batch/one/out puts all products from this run in the same directory.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outdir"
          },
          "taffish:nativeDefault": {
            "doc": "Every analysis requires an output directory."
          }
        },
        {
          "id": "id_column",
          "label": "Gene ID column",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--id-column",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the identifier column in ranked data, the ORA list and any explicit background.\nValue: One case-sensitive header name. Use the same column convention across the supplied files.\nIf omitted: Use gene_id.\nConditions: Ranked input requires a matching column. For a shortlist or background, a missing column name enables single-column reading. An unrecognized single-column header can be read as a gene ID.\nExample: symbol selects the symbol column in named-genes.tsv and named-ranks.tsv.",
          "taffish:cli": {
            "origin": "local",
            "long": "--id-column"
          },
          "taffish:nativeDefault": {
            "doc": "Use gene_id."
          }
        },
        {
          "id": "score_column",
          "label": "Ranking score column",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--score-column",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the numerical values used to order the GSEA input.\nValue: One case-sensitive column header in the ranked table. Larger scores appear earlier in the ordering.\nIf omitted: Use score.\nConditions: Only ranked input uses this column. Rows without a numerical score are dropped. At least one valid gene and score row must remain.\nExample: weight selects the signed numerical scores in named-ranks.tsv.",
          "taffish:cli": {
            "origin": "local",
            "long": "--score-column"
          },
          "taffish:nativeDefault": {
            "doc": "Use score."
          }
        },
        {
          "id": "min_size",
          "label": "Smallest eligible gene set",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--min-size"
          },
          "doc": "Purpose: Exclude sets with fewer eligible members than this number.\nValue: A count of genes, at least 1, inclusive.\nIf omitted: Use 1 member.\nConditions: The maximum must be at least the minimum. ORA intersects with the background and GSEA with the ranked gene IDs before testing size.\nExample: 4 retains four-member ranked sets and omits a set with two ranked members.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-size"
          },
          "taffish:nativeDefault": {
            "doc": "Use 1 member."
          }
        },
        {
          "id": "max_size",
          "label": "Largest eligible gene set",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--max-size"
          },
          "doc": "Purpose: Exclude sets with more eligible members than this number.\nValue: An inclusive integer count of genes.\nIf omitted: Use 500 members.\nConditions: Must be at least the effective minimum size. Equal bounds select exactly one gene-set size.\nExample: 4 with --min-size 4 selects sets of exactly four eligible members.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max-size"
          },
          "taffish:nativeDefault": {
            "doc": "Use 500 members."
          }
        },
        {
          "id": "pvalue_cutoff",
          "label": "Maximum raw p-value to report",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--pvalue-cutoff"
          },
          "doc": "Purpose: Keep rows whose unadjusted p-value is at or below the cutoff after the enrichment test and adjustment.\nValue: A number from 0 to 1 inclusive.\nIf omitted: Use 1 and retain all returned test rows.\nConditions: Applied independently to ORA and GSEA results. A retained row can have an adjusted p-value above the specified cutoff. Filtering can leave both tables header-only.\nExample: 0.05 retains set_alpha in the tagged ORA example, with raw p about 0.0333 and BH-adjusted p about 0.0667.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pvalue-cutoff"
          },
          "taffish:nativeDefault": {
            "doc": "Use 1 and retain all returned test rows."
          }
        },
        {
          "id": "padj_method",
          "label": "ORA multiple-testing method",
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
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--padj-method"
          },
          "doc": "Purpose: Adjust the p-values for size-eligible ORA sets with at least one hit.\nValue: holm uses a step-down family-wise adjustment, hochberg a step-up adjustment, hommel a closed-testing adjustment and bonferroni a single-step adjustment. BH and its synonym fdr use Benjamini–Hochberg. BY uses Benjamini–Yekutieli. none retains the raw p-values.\nIf omitted: Use BH.\nConditions: The parser checks the method on all analyses. It affects ORA only. In the ORA table the qvalue column copies p.adjust. GSEA uses fgsea's own adjusted values.\nExample: none produces identical pvalue, p.adjust and qvalue values in the ORA table.",
          "taffish:cli": {
            "origin": "local",
            "long": "--padj-method"
          },
          "taffish:nativeDefault": {
            "doc": "Use BH."
          }
        },
        {
          "id": "top_n",
          "label": "Maximum number of terms plotted",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--top-n"
          },
          "doc": "Purpose: Limit how many retained enrichment terms are drawn in the dotplot.\nValue: A positive integer number of terms.\nIf omitted: Use up to 20 terms.\nConditions: The program validates this count even when plotting is disabled. This setting does not limit either TSV result table. The plot uses ORA rows first and falls back to GSEA rows.\nExample: 1 plots the highest-ranked retained term and keeps every retained row in its table.",
          "taffish:cli": {
            "origin": "local",
            "long": "--top-n"
          },
          "taffish:nativeDefault": {
            "doc": "Use up to 20 terms."
          }
        },
        {
          "id": "seed",
          "label": "GSEA random seed",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--seed"
          },
          "doc": "Purpose: Set the R random-number seed before fgsea estimates enrichment probabilities.\nValue: One integer accepted by the R runtime.\nIf omitted: Use 1.\nConditions: Used when a ranked table is present. The ORA hypergeometric calculation uses no random seed. Compare repeated results under the same runtime and data.\nExample: 17 records the selected seed for the ranked analysis.",
          "taffish:cli": {
            "origin": "local",
            "long": "--seed"
          },
          "taffish:nativeDefault": {
            "doc": "Use 1."
          }
        },
        {
          "id": "no_plots",
          "label": "Skip creating plots",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--no-plots"
          },
          "doc": "Purpose: Produce tabular and provenance outputs without writing new PDF or PNG files.\nValue: A switch with no following argument.\nIf omitted: Create dotplot.pdf and dotplot.png, including a no-result figure if neither table retains a term.\nConditions: The summary records not_requested. When reusing an output directory, plots left by an older run can still be present.\nExample: Enable --no-plots to write the two result tables and the three metadata files.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-plots"
          },
          "taffish:nativeDefault": {
            "doc": "Create dotplot.pdf and dotplot.png, including a no-result figure if neither table retains a term."
          }
        },
        {
          "id": "overwrite",
          "label": "Permit a nonempty result directory",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--overwrite"
          },
          "doc": "Purpose: Allow writing the current run's products into a directory that already contains files.\nValue: A switch with no following argument.\nIf omitted: Accept an absent or empty directory. Refuse a nonempty directory.\nConditions: Current products with the same names may be replaced. Files the new run does not write can survive, including prior plots when plotting is disabled.\nExample: Enable --overwrite together with --no-plots to regenerate the tables in a disposable earlier output directory.",
          "taffish:cli": {
            "origin": "local",
            "long": "--overwrite"
          },
          "taffish:nativeDefault": {
            "doc": "Accept an absent or empty directory. Refuse a nonempty directory."
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The verified analyses left stdout empty. Read the files in the result directory for the numeric results.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics",
          "doc": "Read actual process errors and the exit status. Some successful graphics runs printed a Fontconfig initialization warning.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "analysis_directory",
          "label": "Complete result directory",
          "type": "Directory",
          "doc": "Both result TSVs, the summary, version table and run manifest are written here. With plotting enabled it also contains the PDF and PNG. A fresh relative path within the job directory permits CWL to return the complete directory, including nested relative paths.",
          "outputBinding": {
            "glob": "$(inputs.outdir)"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "All named tasks here take named files, directories or no data. Leave stdin unused."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The verified analyses left stdout empty. Read the files in the result directory for the numeric results."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read actual process errors and the exit status. Some successful graphics runs printed a Fontconfig initialization warning."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/R/enrichment_cli.R"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Both result TSVs, provenance, directory effects and figure contents were checked on the release's A–J dataset and bounded input variations in Linux ARM64 Docker."
          ],
          "evidence": "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/products-01/result.json"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "callable",
          "targets": []
        },
        "aliases": [],
        "groups": [
          {
            "key": "data",
            "label": "Data and GMT",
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
                "input": "id_column"
              },
              {
                "input": "score_column"
              }
            ]
          },
          {
            "key": "tests",
            "label": "Testing and reporting",
            "inputs": [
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
                "input": "seed"
              }
            ]
          },
          {
            "key": "output",
            "label": "Output settings",
            "inputs": [
              {
                "input": "outdir"
              },
              {
                "input": "top_n"
              },
              {
                "input": "no_plots"
              },
              {
                "input": "overwrite"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "analysis-input",
            "severity": "error",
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
            "doc": "Provide a shortlist or ranked scores. Both are accepted together.",
            "evidence": [
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/R/enrichment_cli.R",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "outdir-text",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "outdir"
              },
              "value": ""
            },
            "doc": "Supply a nonempty output path.",
            "evidence": [
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/R/enrichment_cli.R",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "minimum-at-least-one",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "min_size"
              },
              "value": 1
            },
            "doc": "The inclusive minimum number of eligible set members is at least one.",
            "evidence": [
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/R/enrichment_cli.R",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "min_size"
              }
            }
          },
          {
            "key": "maximum-at-least-one",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "max_size"
              },
              "value": 1
            },
            "doc": "The maximum cannot be lower than the smallest allowed minimum.",
            "evidence": [
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/R/enrichment_cli.R",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "max_size"
              }
            }
          },
          {
            "key": "implicit-maximum",
            "severity": "error",
            "assert": {
              "op": "le",
              "ref": {
                "input": "min_size"
              },
              "value": 500
            },
            "doc": "When no maximum is supplied, the minimum must not exceed the native maximum of 500.",
            "evidence": [
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/R/enrichment_cli.R",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/SOURCE-NOTES.md"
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
            "key": "probability-range",
            "severity": "error",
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
            "doc": "Use an inclusive probability threshold between zero and one.",
            "evidence": [
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/R/enrichment_cli.R",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "pvalue_cutoff"
              }
            }
          },
          {
            "key": "positive-term-count",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "top_n"
              },
              "value": 1
            },
            "doc": "The maximum plot term count must be positive, even when plotting is disabled.",
            "evidence": [
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/R/enrichment_cli.R",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "top_n"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "ora",
            "label": "Test a gene shortlist against the GMT sets",
            "doc": "Provide a shortlist, a GMT and an output directory. A background list is optional. Read hits, denominators and raw and adjusted p-values in ora_results.tsv.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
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
                "input": "id_column"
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
                "input": "background"
              },
              {
                "input": "no_plots"
              },
              {
                "input": "overwrite"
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
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide a shortlist, a GMT and an output directory. A background list is optional. Read hits, denominators and raw and adjusted p-values in ora_results.tsv.",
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
                      "location": "gene_sets.gmt"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "result"
                  },
                  {
                    "ref": {
                      "input": "gene_list"
                    },
                    "value": {
                      "class": "File",
                      "location": "gene_list.tsv"
                    }
                  }
                ]
              },
              {
                "key": "background",
                "doc": "Use a five-gene background and a three-gene list containing one ID outside the universe. Inspect the two denominator columns.",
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
                      "location": "gene_sets.gmt"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "result"
                  },
                  {
                    "ref": {
                      "input": "gene_list"
                    },
                    "value": {
                      "class": "File",
                      "location": "outside.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "background"
                    },
                    "value": {
                      "class": "File",
                      "location": "restricted.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "no_plots"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "raw-cutoff",
                "doc": "Retain rows at raw p ≤ 0.05. Inspect both raw and adjusted columns in the retained ORA row.",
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
                      "location": "gene_sets.gmt"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "result"
                  },
                  {
                    "ref": {
                      "input": "gene_list"
                    },
                    "value": {
                      "class": "File",
                      "location": "gene_list.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "pvalue_cutoff"
                    },
                    "value": 0.05
                  },
                  {
                    "ref": {
                      "input": "no_plots"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "single-column",
                "doc": "Use a single-column shortlist without a header and a nested output directory.",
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
                      "location": "gene_sets.gmt"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "batch/one/out"
                  },
                  {
                    "ref": {
                      "input": "gene_list"
                    },
                    "value": {
                      "class": "File",
                      "location": "headerless.tsv"
                    }
                  }
                ]
              },
              {
                "key": "reuse",
                "doc": "Permit writing tables to a disposable earlier directory and skip new plots. Inspect the manifest and any pre-existing files separately.",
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
                      "location": "gene_sets.gmt"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "result"
                  },
                  {
                    "ref": {
                      "input": "gene_list"
                    },
                    "value": {
                      "class": "File",
                      "location": "gene_list.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "overwrite"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "no_plots"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "no-overlap",
                "doc": "Use genes outside the GMT to obtain two header-only tables and the no-result figure.",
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
                      "location": "gene_sets.gmt"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "result"
                  },
                  {
                    "ref": {
                      "input": "gene_list"
                    },
                    "value": {
                      "class": "File",
                      "location": "unmatched.tsv"
                    }
                  }
                ]
              },
              {
                "key": "top-term",
                "doc": "Draw at most one retained term while preserving both returned ORA rows in the table.",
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
                      "location": "gene_sets.gmt"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "result"
                  },
                  {
                    "ref": {
                      "input": "gene_list"
                    },
                    "value": {
                      "class": "File",
                      "location": "gene_list.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "top_n"
                    },
                    "value": 1
                  }
                ]
              },
              {
                "key": "adjust-holm",
                "doc": "Report ORA values using holm and read the adjusted and qvalue columns.",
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
                      "location": "gene_sets.gmt"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "result"
                  },
                  {
                    "ref": {
                      "input": "gene_list"
                    },
                    "value": {
                      "class": "File",
                      "location": "gene_list.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "padj_method"
                    },
                    "value": "holm"
                  },
                  {
                    "ref": {
                      "input": "no_plots"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "adjust-hochberg",
                "doc": "Report ORA values using hochberg and read the adjusted and qvalue columns.",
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
                      "location": "gene_sets.gmt"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "result"
                  },
                  {
                    "ref": {
                      "input": "gene_list"
                    },
                    "value": {
                      "class": "File",
                      "location": "gene_list.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "padj_method"
                    },
                    "value": "hochberg"
                  },
                  {
                    "ref": {
                      "input": "no_plots"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "adjust-hommel",
                "doc": "Report ORA values using hommel and read the adjusted and qvalue columns.",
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
                      "location": "gene_sets.gmt"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "result"
                  },
                  {
                    "ref": {
                      "input": "gene_list"
                    },
                    "value": {
                      "class": "File",
                      "location": "gene_list.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "padj_method"
                    },
                    "value": "hommel"
                  },
                  {
                    "ref": {
                      "input": "no_plots"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "adjust-bonferroni",
                "doc": "Report ORA values using bonferroni and read the adjusted and qvalue columns.",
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
                      "location": "gene_sets.gmt"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "result"
                  },
                  {
                    "ref": {
                      "input": "gene_list"
                    },
                    "value": {
                      "class": "File",
                      "location": "gene_list.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "padj_method"
                    },
                    "value": "bonferroni"
                  },
                  {
                    "ref": {
                      "input": "no_plots"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "adjust-bh",
                "doc": "Report ORA values using BH and read the adjusted and qvalue columns.",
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
                      "location": "gene_sets.gmt"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "result"
                  },
                  {
                    "ref": {
                      "input": "gene_list"
                    },
                    "value": {
                      "class": "File",
                      "location": "gene_list.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "padj_method"
                    },
                    "value": "BH"
                  },
                  {
                    "ref": {
                      "input": "no_plots"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "adjust-by",
                "doc": "Report ORA values using BY and read the adjusted and qvalue columns.",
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
                      "location": "gene_sets.gmt"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "result"
                  },
                  {
                    "ref": {
                      "input": "gene_list"
                    },
                    "value": {
                      "class": "File",
                      "location": "gene_list.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "padj_method"
                    },
                    "value": "BY"
                  },
                  {
                    "ref": {
                      "input": "no_plots"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "adjust-fdr",
                "doc": "Report ORA values using fdr and read the adjusted and qvalue columns.",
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
                      "location": "gene_sets.gmt"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "result"
                  },
                  {
                    "ref": {
                      "input": "gene_list"
                    },
                    "value": {
                      "class": "File",
                      "location": "gene_list.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "padj_method"
                    },
                    "value": "fdr"
                  },
                  {
                    "ref": {
                      "input": "no_plots"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "adjust-none",
                "doc": "Report ORA values using none and read the adjusted and qvalue columns.",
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
                      "location": "gene_sets.gmt"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "result"
                  },
                  {
                    "ref": {
                      "input": "gene_list"
                    },
                    "value": {
                      "class": "File",
                      "location": "gene_list.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "padj_method"
                    },
                    "value": "none"
                  },
                  {
                    "ref": {
                      "input": "no_plots"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-ora",
                "severity": "error",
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
                "doc": "The selected task requires its indicated gene input combination. All three tasks require GMT and an output path.",
                "evidence": [
                  "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/R/enrichment_cli.R",
                  "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "directory",
              "ora-table",
              "gsea-table",
              "summary",
              "versions-file",
              "manifest",
              "plot-pdf",
              "plot-png",
              "reuse-output"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/R/enrichment_cli.R",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "gsea",
            "label": "Test enrichment along a ranked list",
            "doc": "Supply a scored TSV, the GMT and an output path. Read positive and negative ES/NES and leading-edge members in gsea_results.tsv.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "gene_sets"
              },
              {
                "input": "outdir"
              },
              {
                "input": "ranked_genes"
              },
              {
                "input": "id_column"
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
                "input": "background"
              },
              {
                "input": "no_plots"
              },
              {
                "input": "overwrite"
              },
              {
                "input": "score_column"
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
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a scored TSV, the GMT and an output path. Read positive and negative ES/NES and leading-edge members in gsea_results.tsv.",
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
                      "location": "gene_sets.gmt"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "result"
                  },
                  {
                    "ref": {
                      "input": "ranked_genes"
                    },
                    "value": {
                      "class": "File",
                      "location": "ranked_genes.tsv"
                    }
                  }
                ]
              },
              {
                "key": "four-members",
                "doc": "Keep sets of exactly four ranked genes and use a fixed random seed without plots.",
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
                      "location": "gene_sets.gmt"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "result"
                  },
                  {
                    "ref": {
                      "input": "ranked_genes"
                    },
                    "value": {
                      "class": "File",
                      "location": "ranked_genes.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_size"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "max_size"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "seed"
                    },
                    "value": 17
                  },
                  {
                    "ref": {
                      "input": "no_plots"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "named-columns",
                "doc": "Select symbol and weight in a ranked table with one unusable score. Read ranked_gene_count after filtering.",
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
                      "location": "gene_sets.gmt"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "result"
                  },
                  {
                    "ref": {
                      "input": "ranked_genes"
                    },
                    "value": {
                      "class": "File",
                      "location": "named-ranks.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "id_column"
                    },
                    "value": "symbol"
                  },
                  {
                    "ref": {
                      "input": "score_column"
                    },
                    "value": "weight"
                  }
                ]
              },
              {
                "key": "record-background",
                "doc": "Supply a valid background with GSEA alone. It is recorded in the summary, while ranking and set intersections still use the scored genes.",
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
                      "location": "gene_sets.gmt"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "result"
                  },
                  {
                    "ref": {
                      "input": "ranked_genes"
                    },
                    "value": {
                      "class": "File",
                      "location": "ranked_genes.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "background"
                    },
                    "value": {
                      "class": "File",
                      "location": "restricted.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "no_plots"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-gsea",
                "severity": "error",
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
                "doc": "The selected task requires its indicated gene input combination. All three tasks require GMT and an output path.",
                "evidence": [
                  "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/R/enrichment_cli.R",
                  "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "directory",
              "ora-table",
              "gsea-table",
              "summary",
              "versions-file",
              "manifest",
              "plot-pdf",
              "plot-png",
              "reuse-output"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/R/enrichment_cli.R",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "combined",
            "label": "Run ORA and GSEA on the same GMT",
            "doc": "Give both input tables and an output directory. Read both result TSVs. When both contain terms the one dotplot shows ORA.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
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
                "input": "id_column"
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
                "input": "background"
              },
              {
                "input": "no_plots"
              },
              {
                "input": "overwrite"
              },
              {
                "input": "score_column"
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
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give both input tables and an output directory. Read both result TSVs. When both contain terms the one dotplot shows ORA.",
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
                      "location": "gene_sets.gmt"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "result"
                  },
                  {
                    "ref": {
                      "input": "gene_list"
                    },
                    "value": {
                      "class": "File",
                      "location": "gene_list.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "ranked_genes"
                    },
                    "value": {
                      "class": "File",
                      "location": "ranked_genes.tsv"
                    }
                  }
                ]
              },
              {
                "key": "explicit-background",
                "doc": "Use the tagged ten-gene background for ORA and the separate eight-gene ranking for GSEA.",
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
                      "location": "gene_sets.gmt"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "result"
                  },
                  {
                    "ref": {
                      "input": "gene_list"
                    },
                    "value": {
                      "class": "File",
                      "location": "gene_list.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "ranked_genes"
                    },
                    "value": {
                      "class": "File",
                      "location": "ranked_genes.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "background"
                    },
                    "value": {
                      "class": "File",
                      "location": "background.tsv"
                    }
                  }
                ]
              },
              {
                "key": "gsea-plot",
                "doc": "Supply an unmatched shortlist with a valid ranking to obtain a GSEA plot in a combined run.",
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
                      "location": "gene_sets.gmt"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "result"
                  },
                  {
                    "ref": {
                      "input": "gene_list"
                    },
                    "value": {
                      "class": "File",
                      "location": "unmatched.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "ranked_genes"
                    },
                    "value": {
                      "class": "File",
                      "location": "ranked_genes.tsv"
                    }
                  }
                ]
              },
              {
                "key": "zero-cutoff",
                "doc": "Apply an inclusive raw cutoff of zero; the tagged inputs leave two header-only TSVs and a no-result figure.",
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
                      "location": "gene_sets.gmt"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "result"
                  },
                  {
                    "ref": {
                      "input": "gene_list"
                    },
                    "value": {
                      "class": "File",
                      "location": "gene_list.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "ranked_genes"
                    },
                    "value": {
                      "class": "File",
                      "location": "ranked_genes.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "pvalue_cutoff"
                    },
                    "value": 0.0
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-combined",
                "severity": "error",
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
                "doc": "The selected task requires its indicated gene input combination. All three tasks require GMT and an output path.",
                "evidence": [
                  "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/R/enrichment_cli.R",
                  "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "directory",
              "ora-table",
              "gsea-table",
              "summary",
              "versions-file",
              "manifest",
              "plot-pdf",
              "plot-png",
              "reuse-output"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/R/enrichment_cli.R",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The verified analyses left stdout empty. Read the files in the result directory for the numeric results.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/R/enrichment_cli.R",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read actual process errors and the exit status. Some successful graphics runs printed a Fontconfig initialization warning.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/R/enrichment_cli.R",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "directory",
            "label": "Result directory",
            "doc": "Open the directory named by --outdir. Use the summary to identify the result and plotting state of this run.",
            "kind": "directory",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/R/enrichment_cli.R",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/SOURCE-NOTES.md"
            ],
            "output": "analysis_directory"
          },
          {
            "key": "ora-table",
            "label": "Over-representation test table",
            "doc": "ora_results.tsv contains ID, Description, GeneRatio (hit genes / eligible query genes), BgRatio (eligible set members / universe), pvalue, p.adjust, qvalue, slash-separated geneID and Count. Here qvalue copies p.adjust. A skipped mode or no retained terms leaves the header.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/R/enrichment_cli.R",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "gsea-table",
            "label": "Preranked GSEA table",
            "doc": "gsea_results.tsv contains ID, Description, pvalue, p.adjust, enrichment score ES, normalized score NES, intersected set size and slash-separated leadingEdge genes. A skipped mode or no retained terms leaves the header.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/R/enrichment_cli.R",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "summary",
            "label": "Counts and plot selection",
            "doc": "enrichment_summary.tsv is a metric/value table. gene_list_count is the length read before the ORA intersection. background_count counts only explicit background input. With gmt_union, read the BgRatio denominator in an ORA result for the actual universe size. plot_source can be ora, gsea, empty or not_requested.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/R/enrichment_cli.R",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "versions-file",
            "label": "Component versions",
            "doc": "versions.tsv records the application, R and eleven packaged libraries as a two-column TSV.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/R/enrichment_cli.R",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "manifest",
            "label": "Inputs, effective settings and output names",
            "doc": "run.manifest.json records the command, input paths, parameters, counts, outputs and component versions. Counts are strings. In the verified release absent input paths and skipped plot filenames appear as empty JSON objects.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/R/enrichment_cli.R",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "plot-pdf",
            "label": "PDF dotplot",
            "doc": "dotplot.pdf shows the top retained ORA terms when present, otherwise GSEA terms or a no-result figure. Read the summary's plot_source for the actual selection.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/R/enrichment_cli.R",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "emitted",
                "ref": {
                  "input": "no_plots"
                }
              }
            }
          },
          {
            "key": "plot-png",
            "label": "PNG dotplot",
            "doc": "dotplot.png shows the top retained ORA terms when present, otherwise GSEA terms or a no-result figure. Read the summary's plot_source for the actual selection.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/R/enrichment_cli.R",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "emitted",
                "ref": {
                  "input": "no_plots"
                }
              }
            }
          },
          {
            "key": "reuse-output",
            "label": "Reuse of existing files",
            "doc": "With overwrite, files written in this run may replace those at the same paths. Earlier products that are not generated again can survive, including plots when --no-plots is used.",
            "kind": "side-effect",
            "quantity": "unknown",
            "evidence": [
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/R/enrichment_cli.R",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "emitted",
              "ref": {
                "input": "overwrite"
              }
            }
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "All data switches are bound. Comparison between the two supplied set-size fields, file content, readable inputs, output permissions and directory state require native checks."
        }
      },
      "stderr": "capture.stderr",
      "requirements": [
        {
          "class": "InlineJavascriptRequirement",
          "expressionLib": [
            "function tf_string_v1(value) {\n  if (typeof value !== \"string\") { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (/[\\u0000\\r\\n]/.test(value)) { throw new Error(\"TF_ENCODING_UNSUPPORTED_CONTROL\"); }\n  for (var i = 0; i < value.length; i++) {\n    var c = value.charCodeAt(i);\n    if (c >= 55296 && c <= 56319) {\n      i++;\n      if (i >= value.length || value.charCodeAt(i) < 56320 || value.charCodeAt(i) > 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n    } else if (c >= 56320 && c <= 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n  }\n  return value;\n}\nfunction tf_csv_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push('\"' + tf_string_v1(values[i]).replace(/\"/g, '\"\"') + '\"'); }\n  return out.join(\",\");\n}\nfunction tf_word_v1(value) {\n  value = tf_string_v1(value);\n  if (/[;&|<>`]/.test(value) || value.indexOf(\"$(\") !== -1) { throw new Error(\"TF_ENCODING_UNSUPPORTED_TRANSPORT\"); }\n  return \"'\" + value.replace(/'/g, \"'\\\"'\\\"'\") + \"'\";\n}\nfunction tf_words_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i])); }\n  return out;\n}\nfunction tf_csv_word_v1(values) {\n  var csv = tf_csv_v1(values);\n  return csv === null ? null : tf_word_v1(csv);\n}\nfunction tf_paths_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i].path)); }\n  return out;\n}\n"
          ]
        }
      ]
    },
    {
      "id": "#native-info",
      "class": "CommandLineTool",
      "label": "Read native enrichment-r information",
      "doc": "Use the explicit enrichment-r-run command to query the native CLI. The bare wrapper also prints the native usage. On the outer launcher, --help and --version address the package, while -- --help and -- --version reach the native program. For data analysis use the analysis form.",
      "baseCommand": [
        "taf-enrichment-r",
        "enrichment-r-run"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Native usage",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "--help"
          },
          "doc": "Purpose: Print the R command's input formats, modes and flags.\nValue: A switch with no following argument.\nIf omitted: With no arguments the native CLI prints usage.\nConditions: No data are required. The first help or native-version flag encountered ends parsing.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          },
          "taffish:nativeDefault": {
            "doc": "With no arguments the native CLI prints usage."
          }
        },
        {
          "id": "version",
          "label": "Native CLI version",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--version"
          },
          "doc": "Purpose: Print the application version embedded in the R CLI.\nValue: A switch with no following argument.\nIf omitted: With no arguments the native CLI prints usage.\nConditions: No data are required. This reports 0.1.0. Query the outer wrapper for the full packaging version.\nExample: Enable --version.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version",
            "short": "-v"
          },
          "taffish:nativeDefault": {
            "doc": "With no arguments the native CLI prints usage."
          }
        },
        {
          "id": "versions",
          "label": "Component version table",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--versions"
          },
          "doc": "Purpose: List the CLI, R and eleven packaged R libraries.\nValue: A switch with no following argument.\nIf omitted: With no arguments the native CLI prints usage.\nConditions: Help or the native version can return before printing the table. Other valid data options have no analysis effect in component-query mode.\nExample: Enable --versions.",
          "taffish:cli": {
            "origin": "local",
            "long": "--versions"
          },
          "taffish:nativeDefault": {
            "doc": "With no arguments the native CLI prints usage."
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Help is plain text, native version is one line, and the component list is a TSV with component and version.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics",
          "doc": "The tested queries left stderr empty. A malformed invocation can report an error here.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "All named tasks here take named files, directories or no data. Leave stdin unused."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Help is plain text, native version is one line, and the component list is a TSV with component and version."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The tested queries left stderr empty. A malformed invocation can report an error here."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/R/enrichment_cli.R"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Compared the native usage, one-line CLI version and component TSV on the fixed Linux ARM64 image."
          ],
          "evidence": "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/native-01/result.json"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "callable",
          "targets": []
        },
        "aliases": [],
        "groups": [
          {
            "key": "options",
            "label": "Inputs and options",
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "versions"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read native CLI help",
            "doc": "Read the native usage, including the three supported data-input combinations and option defaults.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "help"
              }
            ],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the native usage, including the three supported data-input combinations and option defaults.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              },
              {
                "key": "explicit",
                "doc": "Request this report explicitly.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-help",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "version"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "versions"
                        }
                      }
                    }
                  ]
                },
                "doc": "Choose the flags for this report. The other report selectors belong to their own task.",
                "evidence": [
                  "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/R/enrichment_cli.R",
                  "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/bin/enrichment-r-run",
                  "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/native-01/helper-components/native/stdout",
                  "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/native-01/run-help/native/stdout",
                  "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/routes-01/result.json",
                  "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/R/enrichment_cli.R",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/bin/enrichment-r-run",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/native-01/helper-components/native/stdout",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/native-01/run-help/native/stdout",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/routes-01/result.json",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "version",
            "label": "Read the native CLI version",
            "doc": "Read enrichment-r 0.1.0 on stdout without loading an input dataset.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "version"
              }
            ],
            "common": [
              {
                "input": "version"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read enrichment-r 0.1.0 on stdout without loading an input dataset.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "version"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-version",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "version"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "versions"
                        }
                      }
                    }
                  ]
                },
                "doc": "Choose the flags for this report. The other report selectors belong to their own task.",
                "evidence": [
                  "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/R/enrichment_cli.R",
                  "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/bin/enrichment-r-run",
                  "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/native-01/helper-components/native/stdout",
                  "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/native-01/run-help/native/stdout",
                  "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/routes-01/result.json",
                  "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/R/enrichment_cli.R",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/bin/enrichment-r-run",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/native-01/helper-components/native/stdout",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/native-01/run-help/native/stdout",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/routes-01/result.json",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "versions",
            "label": "List R and packaged library versions",
            "doc": "Read the component and version columns of the 13-row TSV on stdout. The first two rows identify the R CLI and R itself.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "versions"
              }
            ],
            "common": [
              {
                "input": "versions"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the component and version columns of the 13-row TSV on stdout. The first two rows identify the R CLI and R itself.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "versions"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-versions",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "versions"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "version"
                        }
                      }
                    }
                  ]
                },
                "doc": "Choose the flags for this report. The other report selectors belong to their own task.",
                "evidence": [
                  "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/R/enrichment_cli.R",
                  "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/bin/enrichment-r-run",
                  "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/native-01/helper-components/native/stdout",
                  "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/native-01/run-help/native/stdout",
                  "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/routes-01/result.json",
                  "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/R/enrichment_cli.R",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/bin/enrichment-r-run",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/native-01/helper-components/native/stdout",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/native-01/run-help/native/stdout",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/routes-01/result.json",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Help is plain text, native version is one line, and the component list is a TSV with component and version.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/R/enrichment_cli.R",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/bin/enrichment-r-run",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/native-01/helper-components/native/stdout",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/native-01/run-help/native/stdout",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/routes-01/result.json",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The tested queries left stderr empty. A malformed invocation can report an error here.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/R/enrichment_cli.R",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/bin/enrichment-r-run",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/native-01/helper-components/native/stdout",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/native-01/run-help/native/stdout",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/routes-01/result.json",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#components",
      "class": "CommandLineTool",
      "label": "Read packaged component versions",
      "doc": "With no extra flags the component helper prints 13 component/version rows for this image. It forwards the arguments to the same R script after --versions. Explicit help or the native version can return earlier. Recognized analysis options parsed in this mode do not generate files.",
      "baseCommand": [
        "taf-enrichment-r",
        "enrichment-r-versions"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Native usage",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "--help"
          },
          "doc": "Purpose: Print the R command's input formats, modes and flags.\nValue: A switch with no following argument.\nIf omitted: With no arguments this helper prints component versions.\nConditions: No data are required. The first help or native-version flag encountered ends parsing.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          },
          "taffish:nativeDefault": {
            "doc": "With no arguments this helper prints component versions."
          }
        },
        {
          "id": "version",
          "label": "Native CLI version",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--version"
          },
          "doc": "Purpose: Print the application version embedded in the R CLI.\nValue: A switch with no following argument.\nIf omitted: With no arguments this helper prints component versions.\nConditions: No data are required. This reports 0.1.0. Query the outer wrapper for the full packaging version.\nExample: Enable --version.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version",
            "short": "-v"
          },
          "taffish:nativeDefault": {
            "doc": "With no arguments this helper prints component versions."
          }
        },
        {
          "id": "versions",
          "label": "Component version table",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--versions"
          },
          "doc": "Purpose: List the CLI, R and eleven packaged R libraries.\nValue: A switch with no following argument.\nIf omitted: The helper already requests the table.\nConditions: Help or the native version can return before printing the table. Other valid data options have no analysis effect in component-query mode.\nExample: Enable --versions.",
          "taffish:cli": {
            "origin": "local",
            "long": "--versions"
          },
          "taffish:nativeDefault": {
            "doc": "The helper already requests the table."
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Help is plain text, native version is one line, and the component list is a TSV with component and version.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics",
          "doc": "The tested queries left stderr empty. A malformed invocation can report an error here.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "All named tasks here take named files, directories or no data. Leave stdin unused."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Help is plain text, native version is one line, and the component list is a TSV with component and version."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The tested queries left stderr empty. A malformed invocation can report an error here."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/R/enrichment_cli.R"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Compared the native usage, one-line CLI version and component TSV on the fixed Linux ARM64 image."
          ],
          "evidence": "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/native-01/result.json"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "callable",
          "targets": []
        },
        "aliases": [],
        "groups": [
          {
            "key": "options",
            "label": "Inputs and options",
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "versions"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read native CLI help",
            "doc": "Read the native usage, including the three supported data-input combinations and option defaults.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "help"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the native usage, including the three supported data-input combinations and option defaults.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-help",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "help"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "version"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "versions"
                        }
                      }
                    }
                  ]
                },
                "doc": "Choose the flags for this report. The other report selectors belong to their own task.",
                "evidence": [
                  "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/R/enrichment_cli.R",
                  "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/bin/enrichment-r-versions",
                  "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/native-01/helper-components/native/stdout",
                  "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/native-01/run-help/native/stdout",
                  "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/routes-01/result.json",
                  "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/R/enrichment_cli.R",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/bin/enrichment-r-versions",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/native-01/helper-components/native/stdout",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/native-01/run-help/native/stdout",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/routes-01/result.json",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "version",
            "label": "Read the native CLI version",
            "doc": "Read enrichment-r 0.1.0 on stdout without loading an input dataset.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "version"
              }
            ],
            "common": [
              {
                "input": "version"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read enrichment-r 0.1.0 on stdout without loading an input dataset.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "version"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-version",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "version"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "versions"
                        }
                      }
                    }
                  ]
                },
                "doc": "Choose the flags for this report. The other report selectors belong to their own task.",
                "evidence": [
                  "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/R/enrichment_cli.R",
                  "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/bin/enrichment-r-versions",
                  "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/native-01/helper-components/native/stdout",
                  "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/native-01/run-help/native/stdout",
                  "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/routes-01/result.json",
                  "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/R/enrichment_cli.R",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/bin/enrichment-r-versions",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/native-01/helper-components/native/stdout",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/native-01/run-help/native/stdout",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/routes-01/result.json",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "versions",
            "label": "List R and packaged library versions",
            "doc": "Read the component and version columns of the 13-row TSV on stdout. The first two rows identify the R CLI and R itself.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "versions"
              }
            ],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the component and version columns of the 13-row TSV on stdout. The first two rows identify the R CLI and R itself.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              },
              {
                "key": "explicit",
                "doc": "Request this report explicitly.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "versions"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-versions",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "version"
                        }
                      }
                    }
                  ]
                },
                "doc": "Choose the flags for this report. The other report selectors belong to their own task.",
                "evidence": [
                  "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/R/enrichment_cli.R",
                  "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/bin/enrichment-r-versions",
                  "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/native-01/helper-components/native/stdout",
                  "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/native-01/run-help/native/stdout",
                  "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/routes-01/result.json",
                  "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/R/enrichment_cli.R",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/bin/enrichment-r-versions",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/native-01/helper-components/native/stdout",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/native-01/run-help/native/stdout",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/routes-01/result.json",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Help is plain text, native version is one line, and the component list is a TSV with component and version.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/R/enrichment_cli.R",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/bin/enrichment-r-versions",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/native-01/helper-components/native/stdout",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/native-01/run-help/native/stdout",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/routes-01/result.json",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The tested queries left stderr empty. A malformed invocation can report an error here.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/R/enrichment_cli.R",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/source/package/bin/enrichment-r-versions",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/native-01/helper-components/native/stdout",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/native-01/run-help/native/stdout",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/routes-01/result.json",
              "../../../../../../logs/bio/tools/enrichment-r/0.1.0-r1/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
        }
      },
      "stderr": "capture.stderr"
    }
  ]
}
