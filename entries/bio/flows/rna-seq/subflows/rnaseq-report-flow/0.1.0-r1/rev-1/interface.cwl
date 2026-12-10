{
  "cwlVersion": "v1.2",
  "$namespaces": {
    "taffish": "https://taffish.com/ns/cwl#"
  },
  "taffish:profile": "help-v1-draft5",
  "taffish:app": {
    "name": "rnaseq-report-flow",
    "command": "taf-rnaseq-report-flow",
    "version": "0.1.0-r1",
    "repository": "https://github.com/taffish/rnaseq-report-flow"
  },
  "taffish:revision": 1,
  "taffish:status": "ready",
  "taffish:entryCoverage": "complete",
  "taffish:entryBasis": "The fixed release exposes one callable wrapper with no subcommands.",
  "taffish:baseLanguage": "en",
  "class": "CommandLineTool",
  "id": "#main",
  "baseCommand": [
    "taf-rnaseq-report-flow"
  ],
  "label": "Collect upstream RNA-seq results into a project report",
  "doc": "Supply one or more existing RNA-seq output directories and a separate report destination. A nonempty recognized file is required somewhere among the selected modules. Open 04_reports/rnaseq_report.html and trace any counted file through 04_reports/collected_files.tsv. This release assembles the static HTML with local shell utilities. Native help, version and compile controls are available.",
  "inputs": [
    {
      "id": "expression_out",
      "type": "Directory?",
      "label": "Expression result directory",
      "doc": "Purpose: Collect the sample expression summary, quantification-file list and available gene and transcript count/TPM matrices.\nValue: One existing local rnaseq-expression-flow output directory. For the teaching example use fixtures/expression-out and its nonempty 04_reports/expression_summary.tsv.\nIf omitted: This module is skipped. At least one of the six module directories must be supplied overall.\nConditions: Point at the parent of 03_results and 04_reports. Supply the complete upstream output. The report reads the table of quantification files but does not copy each Salmon quant.sf. At least one recognized nonempty file must be collected across all selected directories.\nExample: Use fixtures/expression-out in the expression single-module example.",
      "inputBinding": {
        "position": 1,
        "prefix": "--expression-out"
      },
      "taffish:cli": {
        "long": "--expression-out",
        "origin": "local"
      },
      "taffish:inputRole": "input-path"
    },
    {
      "id": "alignment_out",
      "type": "Directory?",
      "label": "Alignment result directory",
      "doc": "Purpose: Collect the mapping summary and BAM path inventory for a completed alignment.\nValue: One existing local rnaseq-alignment-flow output directory. For the teaching example use fixtures/align-out and its nonempty 03_results/alignment_summary.tsv.\nIf omitted: This module is skipped. At least one of the six module directories must be supplied overall.\nConditions: Use the run root containing 03_results/alignment_summary.tsv or 04_reports/bam_files.tsv. The inventory lists upstream BAM paths; the report copies the table without transporting the alignment files. At least one recognized nonempty file must be collected across all selected directories.\nExample: Use fixtures/align-out in the alignment single-module example.",
      "inputBinding": {
        "position": 2,
        "prefix": "--alignment-out"
      },
      "taffish:cli": {
        "long": "--alignment-out",
        "origin": "local"
      },
      "taffish:inputRole": "input-path"
    },
    {
      "id": "count_out",
      "type": "Directory?",
      "label": "Gene counting result directory",
      "doc": "Purpose: Collect the count summary, gene count matrix and assignment summary for a counting run.\nValue: One existing local rnaseq-count-flow output directory. For the teaching example use fixtures/count-out and its nonempty 03_results/matrices/gene_counts.tsv.\nIf omitted: This module is skipped. At least one of the six module directories must be supplied overall.\nConditions: Use the run root above 04_reports/count_summary.tsv, 03_results/matrices/gene_counts.tsv and 03_results/assignment_summary.tsv. These files are collected independently when present and nonempty. At least one recognized nonempty file must be collected across all selected directories.\nExample: Use fixtures/count-out in the count single-module example.",
      "inputBinding": {
        "position": 3,
        "prefix": "--count-out"
      },
      "taffish:cli": {
        "long": "--count-out",
        "origin": "local"
      },
      "taffish:inputRole": "input-path"
    },
    {
      "id": "alignment_qc_out",
      "type": "Directory?",
      "label": "Alignment quality-control result directory",
      "doc": "Purpose: Collect the result and report copies of the alignment-QC summary as separate roles.\nValue: One existing local rnaseq-alignment-qc-flow output directory. For the teaching example use fixtures/alignment-qc-out and its nonempty 03_results/rnaseq_qc_summary.tsv.\nIf omitted: This module is skipped. At least one of the six module directories must be supplied overall.\nConditions: Use the run root, not its report subdirectory. 03_results/rnaseq_qc_summary.tsv and 04_reports/rnaseq_qc_summary.tsv can both be copied, even when their bytes are identical. Original per-sample RSeQC reports stay upstream. At least one recognized nonempty file must be collected across all selected directories.\nExample: Use fixtures/alignment-qc-out in the alignment-qc single-module example.",
      "inputBinding": {
        "position": 4,
        "prefix": "--alignment-qc-out"
      },
      "taffish:cli": {
        "long": "--alignment-qc-out",
        "origin": "local"
      },
      "taffish:inputRole": "input-path"
    },
    {
      "id": "de_out",
      "type": "Directory?",
      "label": "Differential expression result directory",
      "doc": "Purpose: Collect completed differential expression summaries, contrast tables, gene lists and available PDF plots.\nValue: One existing local rnaseq-de-flow output directory. For the teaching example use fixtures/de-out and its nonempty 03_results/de/results.tsv.\nIf omitted: This module is skipped. At least one of the six module directories must be supplied overall.\nConditions: Use the root containing 04_reports and 03_results. The fixed filenames include de/results.tsv and plots/pca_plot.pdf below 03_results. Supply enrichment separately if those results should appear too. At least one recognized nonempty file must be collected across all selected directories.\nExample: Use fixtures/de-out in the de single-module example.",
      "inputBinding": {
        "position": 5,
        "prefix": "--de-out"
      },
      "taffish:cli": {
        "long": "--de-out",
        "origin": "local"
      },
      "taffish:inputRole": "input-path"
    },
    {
      "id": "enrichment_out",
      "type": "Directory?",
      "label": "Enrichment result directory",
      "doc": "Purpose: Collect the supplied enrichment summary, ORA and GSEA tables and dotplot files.\nValue: One existing local rnaseq-enrichment-flow output directory. For the teaching example use fixtures/enrichment-out and its nonempty 03_results/enrichment/ora_results.tsv.\nIf omitted: This module is skipped. At least one of the six module directories must be supplied overall.\nConditions: Use the root above 03_results/enrichment/. The collector copies enrichment_summary.tsv, ora_results.tsv, gsea_results.tsv, dotplot.pdf and dotplot.png when available. It does not calculate enrichment. At least one recognized nonempty file must be collected across all selected directories.\nExample: Use fixtures/enrichment-out in the enrichment single-module example.",
      "inputBinding": {
        "position": 6,
        "prefix": "--enrichment-out"
      },
      "taffish:cli": {
        "long": "--enrichment-out",
        "origin": "local"
      },
      "taffish:inputRole": "input-path"
    },
    {
      "id": "outdir",
      "type": "string",
      "label": "Destination for the collected report",
      "doc": "Purpose: Choose where to create the HTML, copies of selected upstream files, inventories and provenance.\nValue: A dedicated output directory. Use a named relative child of the CWL working area for portable output collection.\nIf omitted: Required for every run. The native wrapper creates a new destination and ordinarily refuses one that already exists.\nConditions: Use a path separate from all source runs. Empty text, dot, dot-dot and the filesystem root are refused. A failed collection can leave logs or partial copies in a newly created directory.\nExample: Set leaf-report to create the report in leaf-report/04_reports/rnaseq_report.html.",
      "inputBinding": {
        "position": 7,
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
      "id": "project_name",
      "type": "string?",
      "label": "Project title",
      "doc": "Purpose: Place a project title in the page heading, project summary and run manifest.\nValue: One single-line text value such as Leaf time course. Spaces within the title belong to the same command argument.\nIf omitted: The native wrapper uses RNA-seq project.\nConditions: Use ordinary single-line text suitable for a tab-separated summary. The title changes report labels; it does not supply input files or name the HTML file.\nExample: Set Leaf time course for the combined differential expression and enrichment report.",
      "inputBinding": {
        "position": 8,
        "prefix": "--project-name"
      },
      "taffish:cli": {
        "long": "--project-name",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "RNA-seq project"
      }
    },
    {
      "id": "force",
      "type": "boolean?",
      "label": "Replace an existing report",
      "doc": "Purpose: Permit replacement of managed report products under the selected output root.\nValue: A switch supplied without a value.\nIf omitted: An existing output path causes the run to stop.\nConditions: With an existing directory, the native wrapper removes 00_inputs, 01_logs, 03_results, 04_reports and run.manifest.json before it checks that every source directory exists or that any usable file can be collected. Unrelated paths are outside this cleanup list.\nExample: Enable force to regenerate a dedicated teaching report whose previous managed contents may be replaced.",
      "inputBinding": {
        "position": 9,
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
      "label": "Complete report directory",
      "doc": "The named --outdir child containing the report and its collected files.",
      "outputBinding": {
        "glob": "$(inputs.outdir)"
      }
    }
  ],
  "taffish:streams": {
    "stderr": {
      "role": "diagnostic",
      "doc": "Status and early errors. Detailed input and HTML diagnostics are also written under 01_logs/steps."
    }
  },
  "taffish:coverage": {
    "inputs": "partial",
    "outputs": "partial",
    "missingInputs": [
      "Use native launcher controls -h/--help, -v/--version, --compile and -- manually."
    ],
    "missingOutputs": [
      "HTML, selected copies, inventories and provenance are collected within run_directory."
    ],
    "basis": "All nine ordinary options are bound. Filesystem and upstream table content are checked separately from CWL directory types."
  },
  "taffish:verification": [
    {
      "kind": "documentation",
      "result": "pass",
      "scope": [
        "Checked native CLI, the fixed list of recognized input files, collection and report-writing code and teaching examples in the release tests."
      ],
      "evidence": "https://github.com/taffish/rnaseq-report-flow/blob/e48f84e8b568d4ab38b13383ebc99b9897d266d3/src/main.taf",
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
        "key": "supply-a-module",
        "severity": "error",
        "doc": "Supply at least one existing upstream output directory.",
        "assert": {
          "op": "any",
          "args": [
            {
              "op": "defined",
              "ref": {
                "input": "expression_out"
              }
            },
            {
              "op": "defined",
              "ref": {
                "input": "alignment_out"
              }
            },
            {
              "op": "defined",
              "ref": {
                "input": "count_out"
              }
            },
            {
              "op": "defined",
              "ref": {
                "input": "alignment_qc_out"
              }
            },
            {
              "op": "defined",
              "ref": {
                "input": "de_out"
              }
            },
            {
              "op": "defined",
              "ref": {
                "input": "enrichment_out"
              }
            }
          ]
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/e48f84e8b568d4ab38b13383ebc99b9897d266d3/src/main.taf#L295-L313"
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
          "https://github.com/taffish/rnaseq-report-flow/blob/e48f84e8b568d4ab38b13383ebc99b9897d266d3/src/main.taf#L288-L294"
        ]
      }
    ],
    "scenarios": [
      {
        "key": "one-module",
        "label": "Report one upstream module",
        "doc": "Choose this when you have one completed expression, alignment, count, alignment-QC, differential expression or enrichment run. Supply its root under the matching option, choose a dedicated output directory and make sure at least one recognized file is nonempty.",
        "level": "basic",
        "kind": "analysis",
        "context": {
          "stdin": "unused",
          "doc": "Supply existing local upstream output roots as directory arguments. Each report uses only the fixed filenames it recognizes."
        },
        "inputs": [
          {
            "input": "expression_out"
          },
          {
            "input": "alignment_out"
          },
          {
            "input": "count_out"
          },
          {
            "input": "alignment_qc_out"
          },
          {
            "input": "de_out"
          },
          {
            "input": "enrichment_out"
          },
          {
            "input": "outdir"
          },
          {
            "input": "project_name"
          },
          {
            "input": "force"
          }
        ],
        "common": [
          {
            "input": "outdir"
          }
        ],
        "rules": [
          {
            "key": "one-module-only",
            "severity": "error",
            "doc": "Choose exactly one source for a single-module report. Use the combined report for multiple sources.",
            "assert": {
              "op": "not",
              "arg": {
                "op": "any",
                "args": [
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "expression_out"
                        }
                      },
                      {
                        "op": "defined",
                        "ref": {
                          "input": "alignment_out"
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
                          "input": "expression_out"
                        }
                      },
                      {
                        "op": "defined",
                        "ref": {
                          "input": "count_out"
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
                          "input": "expression_out"
                        }
                      },
                      {
                        "op": "defined",
                        "ref": {
                          "input": "alignment_qc_out"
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
                          "input": "expression_out"
                        }
                      },
                      {
                        "op": "defined",
                        "ref": {
                          "input": "de_out"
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
                          "input": "expression_out"
                        }
                      },
                      {
                        "op": "defined",
                        "ref": {
                          "input": "enrichment_out"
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
                          "input": "alignment_out"
                        }
                      },
                      {
                        "op": "defined",
                        "ref": {
                          "input": "count_out"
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
                          "input": "alignment_out"
                        }
                      },
                      {
                        "op": "defined",
                        "ref": {
                          "input": "alignment_qc_out"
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
                          "input": "alignment_out"
                        }
                      },
                      {
                        "op": "defined",
                        "ref": {
                          "input": "de_out"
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
                          "input": "alignment_out"
                        }
                      },
                      {
                        "op": "defined",
                        "ref": {
                          "input": "enrichment_out"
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
                          "input": "count_out"
                        }
                      },
                      {
                        "op": "defined",
                        "ref": {
                          "input": "alignment_qc_out"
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
                          "input": "count_out"
                        }
                      },
                      {
                        "op": "defined",
                        "ref": {
                          "input": "de_out"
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
                          "input": "count_out"
                        }
                      },
                      {
                        "op": "defined",
                        "ref": {
                          "input": "enrichment_out"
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
                          "input": "alignment_qc_out"
                        }
                      },
                      {
                        "op": "defined",
                        "ref": {
                          "input": "de_out"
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
                          "input": "alignment_qc_out"
                        }
                      },
                      {
                        "op": "defined",
                        "ref": {
                          "input": "enrichment_out"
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
                          "input": "de_out"
                        }
                      },
                      {
                        "op": "defined",
                        "ref": {
                          "input": "enrichment_out"
                        }
                      }
                    ]
                  }
                ]
              }
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-report-flow/blob/e48f84e8b568d4ab38b13383ebc99b9897d266d3/src/main.taf#L309-L313"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "expression",
            "doc": "Use the rnaseq-expression-flow output root fixtures/expression-out. For a standalone teaching input, make 04_reports/expression_summary.tsv below that root with these tab-separated lines:\nsample_id\tlayout\nLeafA\tpaired\nUse the named destination and locate the expression entry in 04_reports/collected_files.tsv.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "expression_out"
                },
                "value": {
                  "class": "Directory",
                  "location": "fixtures/expression-out"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "expression-report"
              }
            ]
          },
          {
            "key": "alignment",
            "doc": "Use the rnaseq-alignment-flow output root fixtures/align-out. For a standalone teaching input, make 03_results/alignment_summary.tsv below that root with these tab-separated lines:\nsample_id\tmapped_reads\nLeafA\t10\nUse the named destination and locate the alignment entry in 04_reports/collected_files.tsv.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "alignment_out"
                },
                "value": {
                  "class": "Directory",
                  "location": "fixtures/align-out"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "alignment-report"
              }
            ]
          },
          {
            "key": "count",
            "doc": "Use the rnaseq-count-flow output root fixtures/count-out. For a standalone teaching input, make 03_results/matrices/gene_counts.tsv below that root with these tab-separated lines:\ngene_id\tLeafA\nGeneA\t10\nUse the named destination and locate the count entry in 04_reports/collected_files.tsv.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "count_out"
                },
                "value": {
                  "class": "Directory",
                  "location": "fixtures/count-out"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "count-report"
              }
            ]
          },
          {
            "key": "alignment-qc",
            "doc": "Use the rnaseq-alignment-qc-flow output root fixtures/alignment-qc-out. For a standalone teaching input, make 03_results/rnaseq_qc_summary.tsv below that root with these tab-separated lines:\nsample_id\ttotal_records\nLeafA\t10\nUse the named destination and locate the alignment-qc entry in 04_reports/collected_files.tsv.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "alignment_qc_out"
                },
                "value": {
                  "class": "Directory",
                  "location": "fixtures/alignment-qc-out"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "alignment-qc-report"
              }
            ]
          },
          {
            "key": "de",
            "doc": "Use the rnaseq-de-flow output root fixtures/de-out. For a standalone teaching input, make 03_results/de/results.tsv below that root with these tab-separated lines:\ngene_id\tlog2FoldChange\tpadj\nGeneA\t1\t0.05\nUse the named destination and locate the de entry in 04_reports/collected_files.tsv.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "de_out"
                },
                "value": {
                  "class": "Directory",
                  "location": "fixtures/de-out"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "de-report"
              }
            ]
          },
          {
            "key": "enrichment",
            "doc": "Use the rnaseq-enrichment-flow output root fixtures/enrichment-out. For a standalone teaching input, make 03_results/enrichment/ora_results.tsv below that root with these tab-separated lines:\nset_id\tpvalue\nSetA\t0.05\nUse the named destination and locate the enrichment entry in 04_reports/collected_files.tsv.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "enrichment_out"
                },
                "value": {
                  "class": "Directory",
                  "location": "fixtures/enrichment-out"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "enrichment-report"
              }
            ]
          }
        ],
        "results": [
          "bundle",
          "html",
          "inventory",
          "summary",
          "provenance",
          "expression-files",
          "alignment-files",
          "count-files",
          "alignment-qc-files",
          "de-files",
          "enrichment-files",
          "diagnostics",
          "replacement"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/e48f84e8b568d4ab38b13383ebc99b9897d266d3/docs/help.md#L13-L63",
          "https://github.com/taffish/rnaseq-report-flow/blob/e48f84e8b568d4ab38b13383ebc99b9897d266d3/README.md",
          "https://github.com/taffish/rnaseq-report-flow/blob/e48f84e8b568d4ab38b13383ebc99b9897d266d3/tests/smoke.sh",
          "https://github.com/taffish/rnaseq-report-flow/blob/e48f84e8b568d4ab38b13383ebc99b9897d266d3/src/main.taf#L309-L322",
          "https://github.com/taffish/rnaseq-report-flow/blob/e48f84e8b568d4ab38b13383ebc99b9897d266d3/src/main.taf#L365-L394"
        ]
      },
      {
        "key": "combined-report",
        "label": "Combine upstream modules into one report",
        "doc": "Choose this to review two or more existing output roots from the same project. Any combination of the six module roles is accepted. The Flow adds counts across roles and preserves the upstream results. Verify sample identity and compatibility yourself.",
        "level": "basic",
        "kind": "analysis",
        "context": {
          "stdin": "unused",
          "doc": "Supply existing local upstream output roots as directory arguments. Each report uses only the fixed filenames it recognizes."
        },
        "inputs": [
          {
            "input": "expression_out"
          },
          {
            "input": "alignment_out"
          },
          {
            "input": "count_out"
          },
          {
            "input": "alignment_qc_out"
          },
          {
            "input": "de_out"
          },
          {
            "input": "enrichment_out"
          },
          {
            "input": "outdir"
          },
          {
            "input": "project_name"
          },
          {
            "input": "force"
          }
        ],
        "common": [
          {
            "input": "outdir"
          }
        ],
        "rules": [
          {
            "key": "combine-modules",
            "severity": "error",
            "doc": "Choose two or more sources for a combined report. A single source can be reported on its own.",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "expression_out"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignment_out"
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
                        "input": "expression_out"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "count_out"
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
                        "input": "expression_out"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignment_qc_out"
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
                        "input": "expression_out"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "de_out"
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
                        "input": "expression_out"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "enrichment_out"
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
                        "input": "alignment_out"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "count_out"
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
                        "input": "alignment_out"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignment_qc_out"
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
                        "input": "alignment_out"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "de_out"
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
                        "input": "alignment_out"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "enrichment_out"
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
                        "input": "count_out"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignment_qc_out"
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
                        "input": "count_out"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "de_out"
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
                        "input": "count_out"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "enrichment_out"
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
                        "input": "alignment_qc_out"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "de_out"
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
                        "input": "alignment_qc_out"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "enrichment_out"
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
                        "input": "de_out"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "enrichment_out"
                      }
                    }
                  ]
                }
              ]
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-report-flow/blob/e48f84e8b568d4ab38b13383ebc99b9897d266d3/src/main.taf#L309-L313"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "de-and-enrichment",
            "doc": "Use the rnaseq-de-flow output root fixtures/de-out. For a standalone teaching input, make 03_results/de/results.tsv below that root with these tab-separated lines:\ngene_id\tlog2FoldChange\tpadj\nGeneA\t1\t0.05\n\nUse the rnaseq-enrichment-flow output root fixtures/enrichment-out. For a standalone teaching input, make 03_results/enrichment/ora_results.tsv below that root with these tab-separated lines:\nset_id\tpvalue\nSetA\t0.05\nLook up the DE and enrichment originals in the resulting inventory.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "de_out"
                },
                "value": {
                  "class": "Directory",
                  "location": "fixtures/de-out"
                }
              },
              {
                "ref": {
                  "input": "enrichment_out"
                },
                "value": {
                  "class": "Directory",
                  "location": "fixtures/enrichment-out"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "leaf-report"
              },
              {
                "ref": {
                  "input": "project_name"
                },
                "value": "Leaf time course"
              }
            ]
          },
          {
            "key": "expression-route",
            "doc": "Use the rnaseq-expression-flow output root fixtures/expression-out. For a standalone teaching input, make 04_reports/expression_summary.tsv below that root with these tab-separated lines:\nsample_id\tlayout\nLeafA\tpaired\n\nUse the rnaseq-de-flow output root fixtures/de-out. For a standalone teaching input, make 03_results/de/results.tsv below that root with these tab-separated lines:\ngene_id\tlog2FoldChange\tpadj\nGeneA\t1\t0.05\n\nUse the rnaseq-enrichment-flow output root fixtures/enrichment-out. For a standalone teaching input, make 03_results/enrichment/ora_results.tsv below that root with these tab-separated lines:\nset_id\tpvalue\nSetA\t0.05\nCollect transcript-derived expression with downstream DE and enrichment.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "expression_out"
                },
                "value": {
                  "class": "Directory",
                  "location": "fixtures/expression-out"
                }
              },
              {
                "ref": {
                  "input": "de_out"
                },
                "value": {
                  "class": "Directory",
                  "location": "fixtures/de-out"
                }
              },
              {
                "ref": {
                  "input": "enrichment_out"
                },
                "value": {
                  "class": "Directory",
                  "location": "fixtures/enrichment-out"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "expression-route-report"
              }
            ]
          },
          {
            "key": "alignment-route",
            "doc": "Use the rnaseq-alignment-flow output root fixtures/align-out. For a standalone teaching input, make 03_results/alignment_summary.tsv below that root with these tab-separated lines:\nsample_id\tmapped_reads\nLeafA\t10\n\nUse the rnaseq-count-flow output root fixtures/count-out. For a standalone teaching input, make 03_results/matrices/gene_counts.tsv below that root with these tab-separated lines:\ngene_id\tLeafA\nGeneA\t10\n\nUse the rnaseq-alignment-qc-flow output root fixtures/alignment-qc-out. For a standalone teaching input, make 03_results/rnaseq_qc_summary.tsv below that root with these tab-separated lines:\nsample_id\ttotal_records\nLeafA\t10\n\nUse the rnaseq-de-flow output root fixtures/de-out. For a standalone teaching input, make 03_results/de/results.tsv below that root with these tab-separated lines:\ngene_id\tlog2FoldChange\tpadj\nGeneA\t1\t0.05\n\nUse the rnaseq-enrichment-flow output root fixtures/enrichment-out. For a standalone teaching input, make 03_results/enrichment/ora_results.tsv below that root with these tab-separated lines:\nset_id\tpvalue\nSetA\t0.05\nCollect an alignment/count route plus QC and both downstream modules. Enable force only to replace the existing managed contents of this dedicated teaching destination.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "alignment_out"
                },
                "value": {
                  "class": "Directory",
                  "location": "fixtures/align-out"
                }
              },
              {
                "ref": {
                  "input": "count_out"
                },
                "value": {
                  "class": "Directory",
                  "location": "fixtures/count-out"
                }
              },
              {
                "ref": {
                  "input": "alignment_qc_out"
                },
                "value": {
                  "class": "Directory",
                  "location": "fixtures/alignment-qc-out"
                }
              },
              {
                "ref": {
                  "input": "de_out"
                },
                "value": {
                  "class": "Directory",
                  "location": "fixtures/de-out"
                }
              },
              {
                "ref": {
                  "input": "enrichment_out"
                },
                "value": {
                  "class": "Directory",
                  "location": "fixtures/enrichment-out"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "alignment-route-report"
              },
              {
                "ref": {
                  "input": "project_name"
                },
                "value": "Leaf alignment route"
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
            "key": "all-modules",
            "doc": "Use the rnaseq-expression-flow output root fixtures/expression-out. For a standalone teaching input, make 04_reports/expression_summary.tsv below that root with these tab-separated lines:\nsample_id\tlayout\nLeafA\tpaired\n\nUse the rnaseq-alignment-flow output root fixtures/align-out. For a standalone teaching input, make 03_results/alignment_summary.tsv below that root with these tab-separated lines:\nsample_id\tmapped_reads\nLeafA\t10\n\nUse the rnaseq-count-flow output root fixtures/count-out. For a standalone teaching input, make 03_results/matrices/gene_counts.tsv below that root with these tab-separated lines:\ngene_id\tLeafA\nGeneA\t10\n\nUse the rnaseq-alignment-qc-flow output root fixtures/alignment-qc-out. For a standalone teaching input, make 03_results/rnaseq_qc_summary.tsv below that root with these tab-separated lines:\nsample_id\ttotal_records\nLeafA\t10\n\nUse the rnaseq-de-flow output root fixtures/de-out. For a standalone teaching input, make 03_results/de/results.tsv below that root with these tab-separated lines:\ngene_id\tlog2FoldChange\tpadj\nGeneA\t1\t0.05\n\nUse the rnaseq-enrichment-flow output root fixtures/enrichment-out. For a standalone teaching input, make 03_results/enrichment/ora_results.tsv below that root with these tab-separated lines:\nset_id\tpvalue\nSetA\t0.05\nCollect all six module roles and compare provided_modules to the TSV inventory.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "expression_out"
                },
                "value": {
                  "class": "Directory",
                  "location": "fixtures/expression-out"
                }
              },
              {
                "ref": {
                  "input": "alignment_out"
                },
                "value": {
                  "class": "Directory",
                  "location": "fixtures/align-out"
                }
              },
              {
                "ref": {
                  "input": "count_out"
                },
                "value": {
                  "class": "Directory",
                  "location": "fixtures/count-out"
                }
              },
              {
                "ref": {
                  "input": "alignment_qc_out"
                },
                "value": {
                  "class": "Directory",
                  "location": "fixtures/alignment-qc-out"
                }
              },
              {
                "ref": {
                  "input": "de_out"
                },
                "value": {
                  "class": "Directory",
                  "location": "fixtures/de-out"
                }
              },
              {
                "ref": {
                  "input": "enrichment_out"
                },
                "value": {
                  "class": "Directory",
                  "location": "fixtures/enrichment-out"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "all-module-report"
              }
            ]
          }
        ],
        "results": [
          "bundle",
          "html",
          "inventory",
          "summary",
          "provenance",
          "expression-files",
          "alignment-files",
          "count-files",
          "alignment-qc-files",
          "de-files",
          "enrichment-files",
          "diagnostics",
          "replacement"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/e48f84e8b568d4ab38b13383ebc99b9897d266d3/docs/help.md#L13-L63",
          "https://github.com/taffish/rnaseq-report-flow/blob/e48f84e8b568d4ab38b13383ebc99b9897d266d3/README.md",
          "https://github.com/taffish/rnaseq-report-flow/blob/e48f84e8b568d4ab38b13383ebc99b9897d266d3/tests/smoke.sh",
          "https://github.com/taffish/rnaseq-report-flow/blob/e48f84e8b568d4ab38b13383ebc99b9897d266d3/src/main.taf#L309-L322",
          "https://github.com/taffish/rnaseq-report-flow/blob/e48f84e8b568d4ab38b13383ebc99b9897d266d3/src/main.taf#L365-L394"
        ]
      }
    ],
    "results": [
      {
        "key": "bundle",
        "label": "Collect the report directory",
        "doc": "Under --outdir, the Flow creates 00_inputs, 01_logs, 03_results, 04_reports and run.manifest.json. Keep upstream data available separately when sharing the report. It only carries its selected copies.",
        "kind": "directory",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/e48f84e8b568d4ab38b13383ebc99b9897d266d3/src/main.taf#L324-L344"
        ],
        "output": "run_directory"
      },
      {
        "key": "html",
        "label": "Open the static project report",
        "doc": "Open 04_reports/rnaseq_report.html. Its project summary, upstream inventory and collected-file table show metrics, module names, paths and sizes. In this release the file locations appear as text, and plots stay in separate files under 03_results/collected_plots/. The report contains no new statistical interpretation.",
        "kind": "file",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/e48f84e8b568d4ab38b13383ebc99b9897d266d3/src/main.taf#L258-L281"
        ]
      },
      {
        "key": "inventory",
        "label": "Find the original source and each local copy",
        "doc": "04_reports/collected_files.tsv records module, role, original_path, local_path, kind and bytes for each collected file. The recorded paths are absolute paths from the run. After moving the bundle or receiving a staged CWL output, take the basename of local_path and open it under the returned bundle’s 03_results/collected_tables/ for table or 03_results/collected_plots/ for plot. The filename is formed from module, role and original basename. A nonempty header-only table is enough to be copied; inspect the file itself for usable rows.",
        "kind": "file",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/e48f84e8b568d4ab38b13383ebc99b9897d266d3/src/main.taf#L170-L197"
        ]
      },
      {
        "key": "summary",
        "label": "Read module and file counts",
        "doc": "00_inputs/upstream_outputs.tsv lists the provided module roles and their resolved input paths. A provided module need not contribute a file when another module does. 04_reports/project_summary.tsv records provided_modules, collected_files, collected_tables and collected_plots. Text methods and JSON manifests count as tables here. Identical bytes copied under different roles count separately. 04_reports/flow_summary.tsv is a copy of the project summary in this release.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/e48f84e8b568d4ab38b13383ebc99b9897d266d3/src/main.taf#L365-L394",
          "https://github.com/taffish/rnaseq-report-flow/blob/e48f84e8b568d4ab38b13383ebc99b9897d266d3/src/main.taf#L401-L418"
        ]
      },
      {
        "key": "provenance",
        "label": "Review upstream methods, versions and commands",
        "doc": "For each selected directory the collector looks for 04_reports/flow_summary.tsv, 04_reports/methods.txt and run.manifest.json as common collected files. Its own 04_reports/versions.tsv adds upstream version rows with their module, methods.txt appends upstream methods, and commands.sh appends the upstream command logs as text. Commands and versions alone do not satisfy the recognized-file requirement. run.manifest.json records the project name, counts and output paths.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/e48f84e8b568d4ab38b13383ebc99b9897d266d3/src/main.taf#L123-L198",
          "https://github.com/taffish/rnaseq-report-flow/blob/e48f84e8b568d4ab38b13383ebc99b9897d266d3/src/main.taf#L346-L366",
          "https://github.com/taffish/rnaseq-report-flow/blob/e48f84e8b568d4ab38b13383ebc99b9897d266d3/src/main.taf#L420-L439"
        ]
      },
      {
        "key": "expression-files",
        "label": "Expression result files",
        "doc": "The expression role copies 04_reports/expression_summary.tsv and quant_files.tsv, and the available gene_counts, gene_tpm, transcript_counts and transcript_tpm TSVs under 03_results/matrices. Per-sample quantification and read-level data remain in the original run. A representative copy is 03_results/collected_tables/expression.summary.expression_summary.tsv.",
        "kind": "file",
        "quantity": "zero-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/e48f84e8b568d4ab38b13383ebc99b9897d266d3/src/main.taf#L200-L209"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "expression_out"
          }
        }
      },
      {
        "key": "alignment-files",
        "label": "Alignment result files",
        "doc": "Look for copies of the alignment summary and bam_files.tsv. Use the upstream BAM and index paths to inspect the underlying alignments. Neither file is embedded in the HTML. A representative copy is 03_results/collected_tables/alignment.summary.alignment_summary.tsv.",
        "kind": "file",
        "quantity": "zero-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/e48f84e8b568d4ab38b13383ebc99b9897d266d3/src/main.taf#L211-L216"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "alignment_out"
          }
        }
      },
      {
        "key": "count-files",
        "label": "Gene counting result files",
        "doc": "Count summary, gene_counts.tsv and assignment_summary.tsv appear when provided. Use module and role to distinguish the counting matrix from an expression matrix with the same basename. A representative copy is 03_results/collected_tables/count.gene_counts.gene_counts.tsv.",
        "kind": "file",
        "quantity": "zero-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/e48f84e8b568d4ab38b13383ebc99b9897d266d3/src/main.taf#L218-L224"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "count_out"
          }
        }
      },
      {
        "key": "alignment-qc-files",
        "label": "Alignment quality-control result files",
        "doc": "Both upstream rnaseq_qc_summary.tsv paths may appear, under the summary and report_summary roles. The report preserves the upstream numbers and text. For rnaseq-alignment-qc-flow 0.1.0-r1 and 0.2.0-r1, unique_mapq_ge_cut can contain the literal mapq_cut or a fallback zero. Read the number after the colon on the mapq >= mapq_cut (unique): line in the original <alignment-qc-out>/03_results/rseqc/<sample_id>.bam_stat.txt. That raw file stays in the upstream directory. A representative copy is 03_results/collected_tables/alignment_qc.summary.rnaseq_qc_summary.tsv.",
        "kind": "file",
        "quantity": "zero-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/e48f84e8b568d4ab38b13383ebc99b9897d266d3/src/main.taf#L226-L231",
          "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/8bfb188e83def0659d40e43712bce120f002f55c/src/main.taf#L123-L143",
          "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/8bfb188e83def0659d40e43712bce120f002f55c/src/main.taf#L524-L540",
          "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/src/main.taf#L133-L153",
          "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/src/main.taf#L534-L550"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "alignment_qc_out"
          }
        }
      },
      {
        "key": "de-files",
        "label": "Differential expression result files",
        "doc": "The selected tables include 04_reports/de_summary.tsv and contrasts.tsv, 03_results/de/results.tsv and results_shrunken.tsv, and significant_genes.tsv and ranked_genes.tsv under 03_results/gene_lists/. Potential plots are pca_plot.pdf, ma_plot.pdf, volcano_plot.pdf and heatmap.pdf under 03_results/plots/. Only present, nonempty files are copied. A representative copy is 03_results/collected_tables/de.results.results.tsv.",
        "kind": "file",
        "quantity": "zero-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/e48f84e8b568d4ab38b13383ebc99b9897d266d3/src/main.taf#L233-L246"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "de_out"
          }
        }
      },
      {
        "key": "enrichment-files",
        "label": "Enrichment result files",
        "doc": "Use the summary, ORA and GSEA table copies and any dotplot PDF/PNG. A header-only result file can still be counted. More detailed enrichment plots or databases stay upstream. A representative copy is 03_results/collected_tables/enrichment.ora_results.ora_results.tsv.",
        "kind": "file",
        "quantity": "zero-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/e48f84e8b568d4ab38b13383ebc99b9897d266d3/src/main.taf#L248-L256"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "enrichment_out"
          }
        }
      },
      {
        "key": "diagnostics",
        "label": "Read collection and rendering diagnostics",
        "doc": "Open 01_logs/flow.log and 01_logs/steps/01_collect_inputs.log. The collection step lists module, file, table and plot counts. When no recognizable nonempty file is copied it stops before writing the finished HTML. A successful 01_logs/steps/02_render_report.log names the completed report, summary and inventory.",
        "kind": "stderr",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/e48f84e8b568d4ab38b13383ebc99b9897d266d3/src/main.taf#L368-L399",
          "https://github.com/taffish/rnaseq-report-flow/blob/e48f84e8b568d4ab38b13383ebc99b9897d266d3/src/main.taf#L35-L45",
          "https://github.com/taffish/rnaseq-report-flow/blob/e48f84e8b568d4ab38b13383ebc99b9897d266d3/src/main.taf#L441-L452"
        ]
      },
      {
        "key": "replacement",
        "label": "Identify the scope of a forced rerun",
        "doc": "Only use a dedicated destination for --force. Its 00_inputs, 01_logs, 03_results, 04_reports and run.manifest.json are removed before collecting new inputs. A later collection error can leave a partial replacement. Keep all source directories outside those managed paths.",
        "kind": "side-effect",
        "quantity": "unknown",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/e48f84e8b568d4ab38b13383ebc99b9897d266d3/src/main.taf#L315-L332"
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
      "basis": "The two uses distinguish one source from combining sources. Every permitted role has a complete standalone example and a conditional output card. Directory type cannot verify that any recognized file is present and nonempty."
    }
  }
}
