{
  "cwlVersion": "v1.2",
  "$namespaces": {
    "taffish": "https://taffish.com/ns/cwl#"
  },
  "taffish:profile": "help-v1-draft5",
  "taffish:app": {
    "name": "rnaseq-report-flow",
    "command": "taf-rnaseq-report-flow",
    "version": "0.1.0-r4",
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
  "doc": "Provide a completed standard-flow root, individual upstream module directories, or a parent run with an explicit module override. The collector assembles a bilingual static report from existing outputs using shell utilities. Keep the returned directory together and open 04_reports/rnaseq_report.html. Use Reading guide to open the offline interpretation companion beside the project report. Use the Deliverables section for output locations and the module and file inventories to trace the upstream sources.",
  "inputs": [
    {
      "id": "standard_out",
      "type": "Directory?",
      "label": "Completed standard-flow run",
      "doc": "Purpose: Collect the parent project and discover its available reference, expression, alignment, count, alignment_qc, de and enrichment block directories.\nValue: One existing local rnaseq-standard-flow run directory. The teaching example uses fixtures/standard-out with a nonempty 04_reports/flow_summary.tsv.\nIf omitted: Directly supply at least one of the seven upstream module directories.\nConditions: Pass the standard run root. Each available 03_results/<module> is used only if its separate role was not explicitly supplied. If 03_results/plots exists, this release reads *.png and *.pdf directly under it, then png/*.png and pdf/*.pdf. Its presence suppresses DE and enrichment subdirectory figures even when no usable file is found there. At least one recognized nonempty file must be collected across all roles.\nExample: Use fixtures/standard-out as the completed standard-flow run and choose a separate output directory.",
      "inputBinding": {
        "position": 1,
        "prefix": "--standard-out"
      },
      "taffish:cli": {
        "long": "--standard-out",
        "origin": "local"
      },
      "taffish:inputRole": "input-path"
    },
    {
      "id": "reference_out",
      "type": "Directory?",
      "label": "Reference result directory",
      "doc": "Purpose: Include the reference preparation summary, genome-index inventory and transcript-to-gene table.\nValue: One existing local rnaseq-index-flow run directory. The teaching example uses fixtures/reference-out with a nonempty 04_reports/reference_summary.tsv.\nIf omitted: The collector uses the standard run’s 03_results/reference directory if available. Otherwise this role is skipped.\nConditions: Use the root holding 04_reports/reference_summary.tsv, 04_reports/genome_index.tsv or 03_results/tx2gene.tsv. The collector does not copy the actual genome, transcriptome or index shards. At least one recognized nonempty file must be collected across all roles.\nExample: Use fixtures/reference-out as the reference result directory and choose a separate output directory.",
      "inputBinding": {
        "position": 2,
        "prefix": "--reference-out"
      },
      "taffish:cli": {
        "long": "--reference-out",
        "origin": "local"
      },
      "taffish:inputRole": "input-path"
    },
    {
      "id": "expression_out",
      "type": "Directory?",
      "label": "Expression result directory",
      "doc": "Purpose: Collect expression summaries, quantification-file paths, gene and transcript matrices, and available MultiQC and FastQC reports.\nValue: One existing local rnaseq-expression-flow run directory. The teaching example uses fixtures/expression-out with a nonempty 04_reports/expression_summary.tsv.\nIf omitted: The collector uses the standard run’s 03_results/expression directory if available. Otherwise this role is skipped.\nConditions: Use the directory above 03_results and 04_reports. Keep the original per-sample quantification upstream. If estimated_num_reads appears in the expression summary, the report uses that column for its average. At least one recognized nonempty file must be collected across all roles.\nExample: Use fixtures/expression-out as the expression result directory and choose a separate output directory.",
      "inputBinding": {
        "position": 3,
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
      "doc": "Purpose: Collect the alignment summary, BAM inventory and available MultiQC report.\nValue: One existing local rnaseq-alignment-flow run directory. The teaching example uses fixtures/align-out with a nonempty 03_results/alignment_summary.tsv.\nIf omitted: The collector uses the standard run’s 03_results/alignment directory if available. Otherwise this role is skipped.\nConditions: Use the directory holding 03_results/alignment_summary.tsv or 04_reports/bam_files.tsv. The mapped_percent column can populate the report average. Keep the original BAMs and their indexes available separately. At least one recognized nonempty file must be collected across all roles.\nExample: Use fixtures/align-out as the alignment result directory and choose a separate output directory.",
      "inputBinding": {
        "position": 4,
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
      "doc": "Purpose: Collect the count summary, gene count matrix, assignment summary and available MultiQC report.\nValue: One existing local rnaseq-count-flow run directory. The teaching example uses fixtures/count-out with a nonempty 03_results/matrices/gene_counts.tsv.\nIf omitted: The collector uses the standard run’s 03_results/count directory if available. Otherwise this role is skipped.\nConditions: Use the run root above 04_reports/count_summary.tsv and 03_results. The featureCounts assigned card reads the assigned_reads row of the count summary; a matrix alone cannot populate that metric. At least one recognized nonempty file must be collected across all roles.\nExample: Use fixtures/count-out as the gene counting result directory and choose a separate output directory.",
      "inputBinding": {
        "position": 5,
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
      "doc": "Purpose: Collect the upstream alignment-QC summaries and any MultiQC or per-sample Qualimap reports.\nValue: One existing local rnaseq-alignment-qc-flow run directory. The teaching example uses fixtures/alignment-qc-out with a nonempty 04_reports/rnaseq_qc_summary.tsv.\nIf omitted: The collector uses the standard run’s 03_results/alignment_qc directory if available. Otherwise this role is skipped.\nConditions: Supply the run root. The metric QC assigned tags sums assigned_tags from 04_reports/rnaseq_qc_summary.tsv. The two upstream summary files can be identical yet be collected under separate roles. Each original per-sample RSeQC bam_stat.txt stays upstream. At least one recognized nonempty file must be collected across all roles.\nExample: Use fixtures/alignment-qc-out as the alignment quality-control result directory and choose a separate output directory.",
      "inputBinding": {
        "position": 6,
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
      "doc": "Purpose: Collect differential expression tables, matrices, gene lists, summary tables and available plot files.\nValue: One existing local rnaseq-de-flow run directory. The teaching example uses fixtures/de-out with a nonempty 03_results/de/results.tsv.\nIf omitted: The collector uses the standard run’s 03_results/de directory if available. Otherwise this role is skipped.\nConditions: Use the upstream root containing 03_results/de and 04_reports. The HTML previews up to 20 DE result rows and seven columns. A standard-run 03_results/plots directory takes precedence over this module’s own figures. At least one recognized nonempty file must be collected across all roles.\nExample: Use fixtures/de-out as the differential expression result directory and choose a separate output directory.",
      "inputBinding": {
        "position": 7,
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
      "doc": "Purpose: Collect enrichment, ORA and GSEA tables, dotplot_source.tsv, plot_summary.tsv and available PDF/PNG figures. The figures may include a readable or classic dotplot, an ORA barplot, a GSEA NES plot and GSEA enrichment curves.\nValue: One existing local rnaseq-enrichment-flow run directory. The teaching example uses fixtures/enrichment-out with a nonempty 03_results/enrichment/plot_summary.tsv.\nIf omitted: The collector uses the standard run’s 03_results/enrichment directory if available. Otherwise this role is skipped.\nConditions: Use the directory above 03_results/enrichment. The ORA/GSEA metric cards follow ora_result_count and gsea_result_count from enrichment_summary.tsv. A standard-run 03_results/plots directory takes precedence over the module’s own figures. At least one recognized nonempty file must be collected across all roles.\nExample: Use fixtures/enrichment-out as the enrichment result directory and choose a separate output directory.",
      "inputBinding": {
        "position": 8,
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
      "doc": "Purpose: Choose where to create the project and interpretation HTML pages, copies of selected upstream files, inventories and provenance.\nValue: A dedicated output directory. Use a named relative child of the CWL working area for portable output collection.\nIf omitted: Required for every run. The native wrapper creates a new destination and ordinarily refuses one that already exists.\nConditions: Use a path separate from all source runs. Empty text, dot, dot-dot and the filesystem root are refused. A failed collection can leave logs or partial copies in a newly created directory.\nExample: Set leaf-report to create the report in leaf-report/04_reports/rnaseq_report.html.",
      "inputBinding": {
        "position": 9,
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
      "doc": "Purpose: Place a project title in the main heading, the companion page title, the project summary and the run manifest.\nValue: One single-line text value such as Leaf time course. Spaces within the title belong to the same command argument.\nIf omitted: The native wrapper uses RNA-seq project.\nConditions: Use single-line text suitable for the report and its TSV. The encoding check scans the rendered page. A legitimate title containing ä, å, æ or ç can trigger conversion and stop rendering. For example, Fjäll class failed with this release. The render log names the affected page.\nExample: Set Leaf time course for the combined differential expression and enrichment report.",
      "inputBinding": {
        "position": 10,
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
      "doc": "Purpose: Permit replacement of managed report products under the selected output root.\nValue: A switch supplied without a value.\nIf omitted: An existing output path causes the run to stop.\nConditions: With an existing directory, the native wrapper removes 00_inputs, 01_logs, 03_results, 04_reports and run.manifest.json after validating the standard run root when supplied but before checking each module directory and collecting files. Unrelated paths are outside this cleanup list.\nExample: Enable force to regenerate a dedicated teaching report whose previous managed contents may be replaced.",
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
      "label": "Complete report directory",
      "doc": "The named --outdir child with the project report, offline interpretation companion and collected files.",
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
    "basis": "All eleven ordinary options are bound. Filesystem and upstream table content are checked separately from CWL directory types."
  },
  "taffish:verification": [
    {
      "kind": "documentation",
      "result": "pass",
      "scope": [
        "Checked native CLI, the fixed list of recognized input files, collection and report-writing code and teaching examples in the release tests."
      ],
      "evidence": "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/src/main.taf",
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
        "key": "supply-a-source",
        "severity": "error",
        "doc": "Supply the standard run directory or at least one module output directory.",
        "assert": {
          "op": "any",
          "args": [
            {
              "op": "defined",
              "ref": {
                "input": "standard_out"
              }
            },
            {
              "op": "defined",
              "ref": {
                "input": "reference_out"
              }
            },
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
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/src/main.taf#L1406-L1430"
        ]
      },
      {
        "key": "dedicated-output",
        "severity": "error",
        "doc": "Choose a dedicated report output directory.",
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
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/src/main.taf#L1390-L1395"
        ]
      }
    ],
    "scenarios": [
      {
        "key": "standard-run",
        "label": "Report a completed standard-flow project",
        "doc": "Choose this when you have the parent rnaseq-standard-flow output. The collector discovers seven module directories by their names in 03_results. An explicit directory replaces that role’s discovered source. An existing 03_results/plots/ directory selects the standard run’s flat and png/ or pdf/ plot files, including when an individual module is overridden. Check which sources were selected in 00_inputs/upstream_outputs.tsv.",
        "level": "basic",
        "kind": "analysis",
        "context": {
          "stdin": "unused",
          "doc": "Supply the upstream run root, a separate report destination, and at least one recognized nonempty file across the selected roles. All paths in the teaching examples are local."
        },
        "inputs": [
          {
            "input": "standard_out"
          },
          {
            "input": "reference_out"
          },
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
            "key": "standard-required",
            "severity": "error",
            "doc": "Select the completed standard run to discover its nested modules.",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "standard_out"
              }
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/src/main.taf#L1415-L1424"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "automatic-blocks",
            "doc": "Use the rnaseq-standard-flow run root fixtures/standard-out. For a teaching input, create 04_reports/flow_summary.tsv beneath it with these tab-separated lines:\nmetric\tvalue\nsample_count\t2\nroute\texpression\n\nIn the same root include 03_results/expression/04_reports/expression_summary.tsv with these tab-separated lines:\nsample_id\testimated_num_reads\nLeafB\t220\nBoth HTML pages are produced. The standard flow summary is collected under two roles and the nested expression summary under one. In key_metrics.tsv expect Samples 2 and Avg Salmon reads 220.00.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "standard_out"
                },
                "value": {
                  "class": "Directory",
                  "location": "fixtures/standard-out"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "standard-report"
              }
            ]
          },
          {
            "key": "override-expression",
            "doc": "Use the rnaseq-standard-flow run root fixtures/standard-out. For a teaching input, create 04_reports/flow_summary.tsv beneath it with these tab-separated lines:\nmetric\tvalue\nsample_count\t2\nroute\texpression\n\nIn the same root include 03_results/expression/04_reports/expression_summary.tsv with these tab-separated lines:\nsample_id\testimated_num_reads\nLeafB\t220\n\nUse the rnaseq-expression-flow run root fixtures/expression-out. For a teaching input, create 04_reports/expression_summary.tsv beneath it with these tab-separated lines:\nsample_id\testimated_num_reads\nLeafA\t110\nThe explicit expression table contains LeafA in place of nested LeafB. Check the inventory and the average 110.00 in key_metrics.tsv; the standard summary still supplies Samples 2.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "standard_out"
                },
                "value": {
                  "class": "Directory",
                  "location": "fixtures/standard-out"
                }
              },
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
                "value": "override-report"
              },
              {
                "ref": {
                  "input": "project_name"
                },
                "value": "Leaf override"
              }
            ]
          }
        ],
        "results": [
          "bundle",
          "html",
          "reading-guide",
          "encoding-check",
          "inventory",
          "summary",
          "metrics",
          "plots",
          "deliverables",
          "qc-html",
          "provenance",
          "standard-files",
          "reference-files",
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
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/docs/help.md#L18-L81",
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/README.md",
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/tests/smoke.sh",
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/src/main.taf#L1406-L1439",
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/src/main.taf#L1499-L1527"
        ]
      },
      {
        "key": "one-module",
        "label": "Report one individual module",
        "doc": "Choose this when you have a single completed reference, expression, alignment, count, alignment-QC, differential expression or enrichment run. Select its matching role and a dedicated destination.",
        "level": "basic",
        "kind": "analysis",
        "context": {
          "stdin": "unused",
          "doc": "Supply the upstream run root, a separate report destination, and at least one recognized nonempty file across the selected roles. All paths in the teaching examples are local."
        },
        "inputs": [
          {
            "input": "standard_out"
          },
          {
            "input": "reference_out"
          },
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
            "key": "direct-single-only",
            "severity": "error",
            "doc": "Select exactly one explicit module here. Use the standard-run or combined-module form for other inputs.",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "standard_out"
                    }
                  }
                },
                {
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
                              "input": "reference_out"
                            }
                          },
                          {
                            "op": "defined",
                            "ref": {
                              "input": "expression_out"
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
                              "input": "reference_out"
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
                              "input": "reference_out"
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
                              "input": "reference_out"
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
                              "input": "reference_out"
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
                              "input": "reference_out"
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
                }
              ]
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/src/main.taf#L1406-L1430"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "reference",
            "doc": "Use the rnaseq-index-flow run root fixtures/reference-out. For a teaching input, create 04_reports/reference_summary.tsv beneath it with these tab-separated lines:\nmetric\tvalue\ntranscript_count\t2\nLook for the reference entry in 04_reports/collected_files.tsv and open 04_reports/rnaseq_report.html. Follow Reading guide to the sibling report_interpretation.html, then use its return link.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "reference_out"
                },
                "value": {
                  "class": "Directory",
                  "location": "fixtures/reference-out"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "reference-report"
              }
            ]
          },
          {
            "key": "expression",
            "doc": "Use the rnaseq-expression-flow run root fixtures/expression-out. For a teaching input, create 04_reports/expression_summary.tsv beneath it with these tab-separated lines:\nsample_id\testimated_num_reads\nLeafA\t110\nLook for the expression entry in 04_reports/collected_files.tsv and open 04_reports/rnaseq_report.html. Follow Reading guide to the sibling report_interpretation.html, then use its return link.",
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
            "doc": "Use the rnaseq-alignment-flow run root fixtures/align-out. For a teaching input, create 03_results/alignment_summary.tsv beneath it with these tab-separated lines:\nsample_id\tmapped_percent\nLeafA\t80.0\nLook for the alignment entry in 04_reports/collected_files.tsv and open 04_reports/rnaseq_report.html. Follow Reading guide to the sibling report_interpretation.html, then use its return link.",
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
            "doc": "Use the rnaseq-count-flow run root fixtures/count-out. For a teaching input, create 03_results/matrices/gene_counts.tsv beneath it with these tab-separated lines:\ngene_id\tLeafA\nGeneA\t10\nLook for the count entry in 04_reports/collected_files.tsv and open 04_reports/rnaseq_report.html. Follow Reading guide to the sibling report_interpretation.html, then use its return link.",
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
            "doc": "Use the rnaseq-alignment-qc-flow run root fixtures/alignment-qc-out. For a teaching input, create 04_reports/rnaseq_qc_summary.tsv beneath it with these tab-separated lines:\nsample_id\tassigned_tags\nLeafA\t10\nLook for the alignment-qc entry in 04_reports/collected_files.tsv and open 04_reports/rnaseq_report.html. Follow Reading guide to the sibling report_interpretation.html, then use its return link.",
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
            "doc": "Use the rnaseq-de-flow run root fixtures/de-out. For a teaching input, create 03_results/de/results.tsv beneath it with these tab-separated lines:\ngene_id\tlog2FoldChange\tpadj\nGeneA\t1\t0.05\nLook for the de entry in 04_reports/collected_files.tsv and open 04_reports/rnaseq_report.html. Follow Reading guide to the sibling report_interpretation.html, then use its return link.",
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
            "doc": "Use the rnaseq-enrichment-flow run root fixtures/enrichment-out. For a teaching input, create 03_results/enrichment/plot_summary.tsv beneath it with these tab-separated lines:\nmetric\tvalue\nplot_style\tclassroom-summary\nLook for the enrichment entry in 04_reports/collected_files.tsv and open 04_reports/rnaseq_report.html. Follow Reading guide to the sibling report_interpretation.html, then use its return link.",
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
          "reading-guide",
          "encoding-check",
          "inventory",
          "summary",
          "metrics",
          "plots",
          "deliverables",
          "qc-html",
          "provenance",
          "standard-files",
          "reference-files",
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
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/docs/help.md#L18-L81",
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/README.md",
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/tests/smoke.sh",
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/src/main.taf#L1406-L1439",
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/src/main.taf#L1499-L1527"
        ]
      },
      {
        "key": "combined-report",
        "label": "Combine individual module directories",
        "doc": "Choose this to combine two or more individual upstream modules without a standard-flow parent. Use corresponding outputs from the same project. The report preserves the sources, and sample or reference compatibility requires separate verification.",
        "level": "basic",
        "kind": "analysis",
        "context": {
          "stdin": "unused",
          "doc": "Supply the upstream run root, a separate report destination, and at least one recognized nonempty file across the selected roles. All paths in the teaching examples are local."
        },
        "inputs": [
          {
            "input": "standard_out"
          },
          {
            "input": "reference_out"
          },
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
            "key": "direct-combined-only",
            "severity": "error",
            "doc": "Supply two or more individual modules without a standard run. Use the standard-run form when starting from the parent run.",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "standard_out"
                    }
                  }
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "reference_out"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "expression_out"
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
                            "input": "reference_out"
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
                            "input": "reference_out"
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
                            "input": "reference_out"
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
                            "input": "reference_out"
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
                            "input": "reference_out"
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
              ]
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/src/main.taf#L1406-L1430"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "de-and-enrichment",
            "doc": "Use the rnaseq-de-flow run root fixtures/de-out. For a teaching input, create 03_results/de/results.tsv beneath it with these tab-separated lines:\ngene_id\tlog2FoldChange\tpadj\nGeneA\t1\t0.05\n\nUse the rnaseq-enrichment-flow run root fixtures/enrichment-out. For a teaching input, create 03_results/enrichment/plot_summary.tsv beneath it with these tab-separated lines:\nmetric\tvalue\nplot_style\tclassroom-summary\nInspect the DE preview and find the copied enrichment.plot_summary.plot_summary.tsv in the file inventory. This example supplies plot metadata only, so the ORA and GSEA figures are absent.",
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
            "doc": "Use the rnaseq-index-flow run root fixtures/reference-out. For a teaching input, create 04_reports/reference_summary.tsv beneath it with these tab-separated lines:\nmetric\tvalue\ntranscript_count\t2\n\nUse the rnaseq-expression-flow run root fixtures/expression-out. For a teaching input, create 04_reports/expression_summary.tsv beneath it with these tab-separated lines:\nsample_id\testimated_num_reads\nLeafA\t110\n\nUse the rnaseq-de-flow run root fixtures/de-out. For a teaching input, create 03_results/de/results.tsv beneath it with these tab-separated lines:\ngene_id\tlog2FoldChange\tpadj\nGeneA\t1\t0.05\n\nUse the rnaseq-enrichment-flow run root fixtures/enrichment-out. For a teaching input, create 03_results/enrichment/plot_summary.tsv beneath it with these tab-separated lines:\nmetric\tvalue\nplot_style\tclassroom-summary\nReview the reference, expression table and both downstream modules in the same report.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "reference_out"
                },
                "value": {
                  "class": "Directory",
                  "location": "fixtures/reference-out"
                }
              },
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
            "doc": "Use the rnaseq-alignment-flow run root fixtures/align-out. For a teaching input, create 03_results/alignment_summary.tsv beneath it with these tab-separated lines:\nsample_id\tmapped_percent\nLeafA\t80.0\n\nUse the rnaseq-count-flow run root fixtures/count-out. For a teaching input, create 03_results/matrices/gene_counts.tsv beneath it with these tab-separated lines:\ngene_id\tLeafA\nGeneA\t10\n\nUse the rnaseq-alignment-qc-flow run root fixtures/alignment-qc-out. For a teaching input, create 04_reports/rnaseq_qc_summary.tsv beneath it with these tab-separated lines:\nsample_id\tassigned_tags\nLeafA\t10\n\nUse the rnaseq-de-flow run root fixtures/de-out. For a teaching input, create 03_results/de/results.tsv beneath it with these tab-separated lines:\ngene_id\tlog2FoldChange\tpadj\nGeneA\t1\t0.05\n\nUse the rnaseq-enrichment-flow run root fixtures/enrichment-out. For a teaching input, create 03_results/enrichment/plot_summary.tsv beneath it with these tab-separated lines:\nmetric\tvalue\nplot_style\tclassroom-summary\nReview the alignment, count, alignment-QC and downstream tables. Use force only for this dedicated teaching destination.",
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
                  "input": "force"
                },
                "value": true
              },
              {
                "ref": {
                  "input": "project_name"
                },
                "value": "Leaf alignment route"
              }
            ]
          },
          {
            "key": "all-individual",
            "doc": "Use the rnaseq-index-flow run root fixtures/reference-out. For a teaching input, create 04_reports/reference_summary.tsv beneath it with these tab-separated lines:\nmetric\tvalue\ntranscript_count\t2\n\nUse the rnaseq-expression-flow run root fixtures/expression-out. For a teaching input, create 04_reports/expression_summary.tsv beneath it with these tab-separated lines:\nsample_id\testimated_num_reads\nLeafA\t110\n\nUse the rnaseq-alignment-flow run root fixtures/align-out. For a teaching input, create 03_results/alignment_summary.tsv beneath it with these tab-separated lines:\nsample_id\tmapped_percent\nLeafA\t80.0\n\nUse the rnaseq-count-flow run root fixtures/count-out. For a teaching input, create 03_results/matrices/gene_counts.tsv beneath it with these tab-separated lines:\ngene_id\tLeafA\nGeneA\t10\n\nUse the rnaseq-alignment-qc-flow run root fixtures/alignment-qc-out. For a teaching input, create 04_reports/rnaseq_qc_summary.tsv beneath it with these tab-separated lines:\nsample_id\tassigned_tags\nLeafA\t10\n\nUse the rnaseq-de-flow run root fixtures/de-out. For a teaching input, create 03_results/de/results.tsv beneath it with these tab-separated lines:\ngene_id\tlog2FoldChange\tpadj\nGeneA\t1\t0.05\n\nUse the rnaseq-enrichment-flow run root fixtures/enrichment-out. For a teaching input, create 03_results/enrichment/plot_summary.tsv beneath it with these tab-separated lines:\nmetric\tvalue\nplot_style\tclassroom-summary\nOpen the inventory for all seven explicit modules. Expect seven fixture tables and seven provided module rows.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "reference_out"
                },
                "value": {
                  "class": "Directory",
                  "location": "fixtures/reference-out"
                }
              },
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
          "reading-guide",
          "encoding-check",
          "inventory",
          "summary",
          "metrics",
          "plots",
          "deliverables",
          "qc-html",
          "provenance",
          "standard-files",
          "reference-files",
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
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/docs/help.md#L18-L81",
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/README.md",
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/tests/smoke.sh",
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/src/main.taf#L1406-L1439",
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/src/main.taf#L1499-L1527"
        ]
      }
    ],
    "results": [
      {
        "key": "bundle",
        "label": "Keep the whole output directory",
        "doc": "Look in the named output directory for 00_inputs, 01_logs, 03_results, 04_reports and run.manifest.json. Keep the whole tree together. The two main files 04_reports/rnaseq_report.html and 04_reports/report_interpretation.html link to each other. They include the logo inline. Figures and collected QC subpages use neighboring files.",
        "kind": "directory",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/src/main.taf#L1441-L1468"
        ],
        "output": "run_directory"
      },
      {
        "key": "html",
        "label": "Open the English/Chinese project report",
        "doc": "Open 04_reports/rnaseq_report.html. Use English or 中文 to switch languages. Use the sidebar to visit the overview, reading guide, workflow, reference, read QC, alignment/counting, DE, enrichment, deliverables, tools and provenance. Static workflow diagrams explain the routes even in a one-module report. Check the detected module table to see which sources were supplied. Where the browser supports IntersectionObserver, scrolling can update the highlighted section. DE results show at most 20 data rows and 7 columns, and ORA/GSEA previews show at most 20 rows and 8 columns. Open the original table or its copy for all rows. Keep 03_results/ alongside 04_reports/ to retain local links.",
        "kind": "file",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/src/main.taf#L1185-L1383"
        ]
      },
      {
        "key": "reading-guide",
        "label": "Open the offline reading guide",
        "doc": "Follow Reading guide on 04_reports/rnaseq_report.html or open 04_reports/report_interpretation.html directly. The page has its own English and Chinese navigation, a reading order, plot and statistics glossaries, and a link back to the main report. Both pages use the same saved language preference when the browser permits local storage. Use the project report and its source tables for measurements. The companion is written locally even for a single module. Its two Markdown manuals are part of the packaged documentation.",
        "kind": "file",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/src/main.taf#L1005-L1183",
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/docs/help.md#L125-L142",
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/docs/report-interpretation.en.md",
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/docs/report-interpretation.zh.md",
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/src/main.taf#L1286-L1301",
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/src/main.taf#L1559-L1578"
        ]
      },
      {
        "key": "encoding-check",
        "label": "Check that both pages finished rendering",
        "doc": "Both HTML files can appear before the final encoding check. An ordinary letter matching the release’s UTF-8/Latin-1 byte markers, including ä, å, æ or ç, can trigger an iconv conversion on an otherwise valid report. On a failure inspect 01_logs/steps/02_render_report.log and the process exit status. The root run.manifest.json is written after both page checks. A main or companion HTML file on its own does not establish successful completion.",
        "kind": "file",
        "quantity": "zero-or-one",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/src/main.taf#L622-L646",
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/src/main.taf#L1538-L1545",
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/src/main.taf#L1559-L1578"
        ]
      },
      {
        "key": "inventory",
        "label": "Trace each copied file",
        "doc": "04_reports/collected_files.tsv lists module, role, original_path, local_path, kind and bytes. For table copies in a moved or CWL-staged result, open the basename of local_path under 03_results/collected_tables/. For plots and HTML bundles use relative_path in 04_reports/plot_files.tsv or 04_reports/html_reports.tsv, resolved from 04_reports/. Absolute paths record the generation location. A table with a header alone can be collected.",
        "kind": "file",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/src/main.taf#L262-L355"
        ]
      },
      {
        "key": "summary",
        "label": "Distinguish inputs, file copies and figure groups",
        "doc": "00_inputs/upstream_outputs.tsv records the supplied standard root, discovered blocks and explicit modules. One supplied standard root can add several module rows. A supplied module need not contribute any files if another one does. 04_reports/project_summary.tsv counts provided_modules, all collected files, tables, individual plot files, HTML reports, plot groups and HTML links. 04_reports/flow_summary.tsv is its byte-for-byte copy. A standard-root flow_summary.tsv is copied twice under distinct roles.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/src/main.taf#L985-L1003",
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/src/main.taf#L358-L385",
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/src/main.taf#L1500-L1527"
        ]
      },
      {
        "key": "metrics",
        "label": "Trace the overview cards to the upstream tables",
        "doc": "Read 04_reports/key_metrics.tsv (metric, value, note). Samples uses the standard flow_summary.tsv sample_count, then the DE summary samples row if the first value is missing. The two averages read estimated_num_reads and mapped_percent. QC assigned tags sums assigned_tags in the alignment-QC 04_reports summary. Missing values normally show a dot. ORA/GSEA counts use the corresponding rows in enrichment_summary.tsv. Collected plots counts module/role groups. Check plot_files.tsv for individual PNG/PDFs.",
        "kind": "file",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/src/main.taf#L938-L983",
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/src/main.taf#L132-L213"
        ]
      },
      {
        "key": "plots",
        "label": "Locate PNG/PDF copies and paired figure groups",
        "doc": "04_reports/plot_files.tsv contains one row per copied file. plot_gallery.tsv groups formats by module and plot role. A section displays a thumbnail for a recognized group with a PNG. A PDF-only or unrecognized group can still be present in the index. The logo is embedded, while the plot images use relative links. If the standard run contains 03_results/plots/, the collector reads PNGs and PDFs there, then PNGs in png/ and PDFs in pdf/. It skips nested DE and enrichment figures even when these locations contain no usable file. If flat and split copies have the same basename, both input rows count. They can have the same relative_path. The later split copy supplies the bytes at the final path. Compare original_path and bytes in plot_files.tsv to the retained file.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/src/main.taf#L377-L410",
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/src/main.taf#L262-L303",
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/src/main.taf#L474-L531",
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/src/main.taf#L905-L914",
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/src/main.taf#L1352-L1356"
        ]
      },
      {
        "key": "deliverables",
        "label": "Find files in the delivered report",
        "doc": "Open the Deliverables and Output Structure section on the main page. It shows the output layout and previews up to 20 plot-gallery rows and 20 HTML-index rows. Open 04_reports/plot_gallery.tsv and 04_reports/html_reports.tsv for the full indexes. Preserve the 03_results and 04_reports directories together so linked documents and figures remain accessible.",
        "kind": "file",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/src/main.taf#L1365-L1369"
        ]
      },
      {
        "key": "qc-html",
        "label": "Open MultiQC, FastQC and Qualimap subreports",
        "doc": "Use relative_path in 04_reports/html_reports.tsv from the 04_reports directory. It points to ../03_results/collected_html/<module>.<role>/index.html. MultiQC copies its HTML and an adjacent multiqc_report_data directory if present. FastQC and Qualimap copy the containing directory. Multiple FastQC HTML files in the same sample directory share a role and target index.html; inspect the copied parent and the originals if indexing paired reads. Listed bytes describe the index page, excluding the supporting files.",
        "kind": "file",
        "quantity": "zero-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/src/main.taf#L306-L355",
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/src/main.taf#L421-L427",
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/src/main.taf#L446-L457"
        ]
      },
      {
        "key": "provenance",
        "label": "Review methods, versions and source links",
        "doc": "04_reports/versions.tsv retains upstream records, methods.txt appends module text and commands.sh appends the saved command history. The collector only reads that history. tool_links.tsv keeps the first row per tool and a known link or a dot. Nonempty common flow_summary.tsv, methods.txt and run.manifest.json count as collected tables. Versions and commands alone do not satisfy the minimum. The root manifest records counts and the original absolute output paths.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/src/main.taf#L215-L251",
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/src/main.taf#L358-L367",
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/src/main.taf#L533-L567",
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/src/main.taf#L1546-L1574"
        ]
      },
      {
        "key": "standard-files",
        "label": "Completed standard-flow run",
        "doc": "Review the parent flow summary, project summary, subflows.tsv, plot_files.tsv and optional enrichment_background_filter.tsv. Its flow_summary.tsv can contribute both standard.flow_summary and standard.summary rows. Auto-discovery adds only existing 03_results block directories that lack an explicit override. Compare the chosen module roots in 00_inputs/upstream_outputs.tsv. A representative copy is 03_results/collected_tables/standard.summary.flow_summary.tsv.",
        "kind": "file",
        "quantity": "zero-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/src/main.taf#L377-L410"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "standard_out"
          }
        }
      },
      {
        "key": "reference-files",
        "label": "Reference result files",
        "doc": "The module can contribute reference_summary.tsv, genome_index.tsv and 03_results/tx2gene.tsv. Use the upstream run for index shards and FASTA files. The reference section previews up to 20 rows of each summary. A representative copy is 03_results/collected_tables/reference.summary.reference_summary.tsv.",
        "kind": "file",
        "quantity": "zero-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/src/main.taf#L369-L375"
        ],
        "when": {
          "op": "any",
          "args": [
            {
              "op": "defined",
              "ref": {
                "input": "reference_out"
              }
            },
            {
              "op": "defined",
              "ref": {
                "input": "standard_out"
              }
            }
          ]
        }
      },
      {
        "key": "expression-files",
        "label": "Expression result files",
        "doc": "Look for expression_summary.tsv, quant_files.tsv, and the gene/transcript count and TPM matrices. Any MultiQC page and sample FastQC pages are indexed separately. The expression estimate reads the estimated_num_reads column. Per-sample quant.sf files stay upstream. A representative copy is 03_results/collected_tables/expression.summary.expression_summary.tsv.",
        "kind": "file",
        "quantity": "zero-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/src/main.taf#L412-L427"
        ],
        "when": {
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
                "input": "standard_out"
              }
            }
          ]
        }
      },
      {
        "key": "alignment-files",
        "label": "Alignment result files",
        "doc": "The module collects 03_results/alignment_summary.tsv, 04_reports/bam_files.tsv and an optional MultiQC page. The flow reads mapped_percent for the average mapped metric. The input BAMs remain at the upstream source. A representative copy is 03_results/collected_tables/alignment.summary.alignment_summary.tsv.",
        "kind": "file",
        "quantity": "zero-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/src/main.taf#L429-L435"
        ],
        "when": {
          "op": "any",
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
                "input": "standard_out"
              }
            }
          ]
        }
      },
      {
        "key": "count-files",
        "label": "Gene counting result files",
        "doc": "Look for 04_reports/count_summary.tsv, the gene count matrix, assignment_summary.tsv and an optional MultiQC page. The matrix may have the same basename as the expression matrix; use its module and role to choose the correct copy. A representative copy is 03_results/collected_tables/count.gene_counts.gene_counts.tsv.",
        "kind": "file",
        "quantity": "zero-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/src/main.taf#L437-L444"
        ],
        "when": {
          "op": "any",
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
                "input": "standard_out"
              }
            }
          ]
        }
      },
      {
        "key": "alignment-qc-files",
        "label": "Alignment quality-control result files",
        "doc": "03_results/rnaseq_qc_summary.tsv and 04_reports/rnaseq_qc_summary.tsv may be counted separately. Only the latter feeds the assigned_tags sum. For rnaseq-alignment-qc-flow 0.1.0-r1 and 0.2.0-r1, unique_mapq_ge_cut can contain the literal mapq_cut, and a missing label can yield zero. Read the number after the colon on the mapq >= mapq_cut (unique): line in the original <alignment-qc-out>/03_results/rseqc/<sample_id>.bam_stat.txt. The collector leaves that per-sample file upstream. MultiQC and per-sample Qualimap pages have separate links. A representative copy is 03_results/collected_tables/alignment_qc.report_summary.rnaseq_qc_summary.tsv.",
        "kind": "file",
        "quantity": "zero-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/src/main.taf#L446-L457",
          "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/8bfb188e83def0659d40e43712bce120f002f55c/src/main.taf#L123-L143",
          "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/8bfb188e83def0659d40e43712bce120f002f55c/src/main.taf#L524-L540",
          "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/src/main.taf#L133-L153",
          "https://github.com/taffish/rnaseq-alignment-qc-flow/blob/abde7eec0b2a0f66411dae2fb0cc6210a30206be/src/main.taf#L534-L550"
        ],
        "when": {
          "op": "any",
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
                "input": "standard_out"
              }
            }
          ]
        }
      },
      {
        "key": "de-files",
        "label": "Differential expression result files",
        "doc": "The collector recognizes contrast and DE summaries, results.tsv, results_shrunken.tsv, normalized_counts.tsv, vst_matrix.tsv, significant/up/down/ranked gene lists and plot_summary.tsv. Nine named figure roles can contribute PDF and PNG files when the standard-run plot directory is absent. The HTML preview is partial; inspect the full collected TSV. A representative copy is 03_results/collected_tables/de.results.results.tsv.",
        "kind": "file",
        "quantity": "zero-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/src/main.taf#L459-L484"
        ],
        "when": {
          "op": "any",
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
                "input": "standard_out"
              }
            }
          ]
        }
      },
      {
        "key": "enrichment-files",
        "label": "Enrichment result files",
        "doc": "The collector looks for enrichment_summary.tsv, ora_results.tsv, gsea_results.tsv, dotplot_source.tsv and plot_summary.tsv under 03_results/enrichment/. A plot_summary.tsv alone can be collected and leaves the figure index empty. The ORA section can show dotplot, dotplot.original (labelled Classic in this release) and ora_barplot. The GSEA section can show gsea_nes_plot and gsea_enrichment_curves. Each may supply PNG, PDF or both. Open plot_files.tsv for original filenames and plot_gallery.tsv for the displayed groups. Check the producing enrichment run for the provenance of a classic plot. A representative copy is 03_results/collected_tables/enrichment.plot_summary.plot_summary.tsv.",
        "kind": "file",
        "quantity": "zero-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/src/main.taf#L486-L507"
        ],
        "when": {
          "op": "any",
          "args": [
            {
              "op": "defined",
              "ref": {
                "input": "enrichment_out"
              }
            },
            {
              "op": "defined",
              "ref": {
                "input": "standard_out"
              }
            }
          ]
        }
      },
      {
        "key": "diagnostics",
        "label": "Read collection and rendering diagnostics",
        "doc": "Open 01_logs/flow.log and 01_logs/steps/01_collect_inputs.log. When no recognized nonempty file remains after source and plot selection, collection stops before producing the final HTML. The completed render lists both the project report and interpretation_guide, the summary and indexes in 01_logs/steps/02_render_report.log.",
        "kind": "stderr",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/src/main.taf#L1497-L1545",
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/src/main.taf#L44-L54",
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/src/main.taf#L1576-L1592"
        ]
      },
      {
        "key": "replacement",
        "label": "Check the scope of a forced rerun",
        "doc": "The supplied standard run root is checked before replacement. An existing dedicated destination with --force loses its four managed subdirectories and run.manifest.json before individual module directories are checked. Keep input paths outside the destination. A later source error can leave a partial replacement.",
        "kind": "side-effect",
        "quantity": "unknown",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/9c14c028c2fcfd57e9cb1320532c9592741fdbbe/src/main.taf#L1415-L1439"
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
      "basis": "Three uses cover a standard run with optional overrides, one explicit module and a combination of explicit modules. Directory types cannot prove the existence of recognized files, discover actual submodules, or check report portability and source compatibility."
    }
  }
}
