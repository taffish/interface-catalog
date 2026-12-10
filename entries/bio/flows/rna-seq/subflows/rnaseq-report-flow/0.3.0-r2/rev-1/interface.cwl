{
  "cwlVersion": "v1.2",
  "$namespaces": {
    "taffish": "https://taffish.com/ns/cwl#"
  },
  "taffish:profile": "help-v1-draft5",
  "taffish:app": {
    "name": "rnaseq-report-flow",
    "command": "taf-rnaseq-report-flow",
    "version": "0.3.0-r2",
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
  "doc": "Collect completed module outputs or re-render an archived report with --standard-out. Choose the corresponding input form. Open 04_reports/rnaseq_report.html for the bilingual report. Displayed PNG thumbnails, eligible child pages and collected text tables travel in the main file. Keep the complete output directory to open the original figure downloads, copied tables, fallback child pages and provenance.",
  "inputs": [
    {
      "id": "standard_out",
      "type": "Directory?",
      "label": "Completed standard-flow run",
      "doc": "Purpose: Collect modules from a completed parent project, or rebuild a report from tables and indexes retained in an earlier delivery.\nValue: One existing local standard-run root or archived report root. For an archive the collector detects a nonempty 04_reports/collected_files.tsv and a 03_results/collected_tables directory.\nIf omitted: Directly supply at least one of the ten upstream module directories.\nConditions: Explicit module directories take precedence over nested directories, then over reconstructed archived modules. A nonempty role-specific summary file activates a reconstructed module. The archive marker alone does not contribute a reportable file. Existing 03_results/plots and 03_results/collected_plots each select the parent plot collection, even when empty. The three nested de novo directory names are checked with underscores before hyphens.\nExample: Choose fixtures/standard-out for a parent run, or fixtures/archived-report for the archived-delivery example. Give each a fresh output directory.",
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
      "doc": "Purpose: Include the reference preparation summary, genome-index inventory and transcript-to-gene table.\nValue: One existing local rnaseq-index-flow run directory. The teaching example uses fixtures/reference-out with a nonempty 04_reports/reference_summary.tsv.\nIf omitted: The collector uses the standard run’s 03_results/reference directory if available. In archive mode it can also use this role’s reconstructed summary. An unavailable role is skipped.\nConditions: Use the root holding 04_reports/reference_summary.tsv, 04_reports/genome_index.tsv or 03_results/tx2gene.tsv. The collector does not copy the actual genome, transcriptome or index shards. At least one recognized nonempty file must be collected across all roles.\nExample: Use fixtures/reference-out as the reference result directory and choose a separate output directory.",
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
      "doc": "Purpose: Collect expression summaries, quantification-file paths, gene and transcript matrices, and available MultiQC and FastQC reports.\nValue: One existing local rnaseq-expression-flow run directory. The teaching example uses fixtures/expression-out with a nonempty 04_reports/expression_summary.tsv.\nIf omitted: The collector uses the standard run’s 03_results/expression directory if available. In archive mode it can also use this role’s reconstructed summary. An unavailable role is skipped.\nConditions: Use the root above 03_results and 04_reports. The estimated_num_reads column in its expression summary takes precedence even in denovo mode. The collector consults the de novo sample table only if the reference table gives no average and the resolved mode is denovo. Keep the original per-sample quantification upstream.\nExample: Use fixtures/expression-out as the expression result directory and choose a separate output directory.",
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
      "doc": "Purpose: Collect the alignment summary, BAM inventory and available MultiQC report.\nValue: One existing local rnaseq-alignment-flow run directory. The teaching example uses fixtures/align-out with a nonempty 03_results/alignment_summary.tsv.\nIf omitted: The collector uses the standard run’s 03_results/alignment directory if available. In archive mode it can also use this role’s reconstructed summary. An unavailable role is skipped.\nConditions: Use the directory holding 03_results/alignment_summary.tsv or 04_reports/bam_files.tsv. The mapped_percent column can populate the report average. Keep the original BAMs and their indexes available separately. At least one recognized nonempty file must be collected across all roles.\nExample: Use fixtures/align-out as the alignment result directory and choose a separate output directory.",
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
      "doc": "Purpose: Collect the count summary, gene count matrix, assignment summary and available MultiQC report.\nValue: One existing local rnaseq-count-flow run directory. The teaching example uses fixtures/count-out with a nonempty 03_results/matrices/gene_counts.tsv.\nIf omitted: The collector uses the standard run’s 03_results/count directory if available. In archive mode it can also use this role’s reconstructed summary. An unavailable role is skipped.\nConditions: Use the run root above 04_reports/count_summary.tsv and 03_results. The featureCounts assigned card reads the assigned_reads row of the count summary; a matrix alone cannot populate that metric. At least one recognized nonempty file must be collected across all roles.\nExample: Use fixtures/count-out as the gene counting result directory and choose a separate output directory.",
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
      "doc": "Purpose: Collect the upstream alignment-QC summaries and any MultiQC or per-sample Qualimap reports.\nValue: One existing local rnaseq-alignment-qc-flow run directory. The teaching example uses fixtures/alignment-qc-out with a nonempty 04_reports/rnaseq_qc_summary.tsv.\nIf omitted: The collector uses the standard run’s 03_results/alignment_qc directory if available. In archive mode it can also use this role’s reconstructed summary. An unavailable role is skipped.\nConditions: Supply the run root. The metric QC assigned tags sums assigned_tags from 04_reports/rnaseq_qc_summary.tsv. The two upstream summary files can be identical yet be collected under separate roles. Each original per-sample RSeQC bam_stat.txt stays upstream. At least one recognized nonempty file must be collected across all roles.\nExample: Use fixtures/alignment-qc-out as the alignment quality-control result directory and choose a separate output directory.",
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
      "doc": "Purpose: Collect differential expression tables, matrices, gene lists, summary tables and available plot files.\nValue: One existing local rnaseq-de-flow run directory. The teaching example uses fixtures/de-out with a nonempty 03_results/de/results.tsv.\nIf omitted: The collector uses the standard run’s 03_results/de directory if available. In archive mode it can also use this role’s reconstructed summary. An unavailable role is skipped.\nConditions: Use the upstream root containing 03_results/de and 04_reports. The HTML previews up to 20 DE result rows and seven columns. A standard-run 03_results/plots directory takes precedence over this module’s own figures. At least one recognized nonempty file must be collected across all roles.\nExample: Use fixtures/de-out as the differential expression result directory and choose a separate output directory.",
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
      "doc": "Purpose: Collect enrichment, ORA and GSEA tables, dotplot_source.tsv, plot_summary.tsv and available PDF/PNG figures. The figures may include a readable or classic dotplot, an ORA barplot, a GSEA NES plot and GSEA enrichment curves.\nValue: One existing local rnaseq-enrichment-flow run directory. The teaching example uses fixtures/enrichment-out with a nonempty 03_results/enrichment/plot_summary.tsv.\nIf omitted: The collector uses the standard run’s 03_results/enrichment directory if available. In archive mode it can also use this role’s reconstructed summary. An unavailable role is skipped.\nConditions: Use the directory above 03_results/enrichment. The ORA/GSEA metric cards follow ora_result_count and gsea_result_count from enrichment_summary.tsv. A standard-run 03_results/plots directory takes precedence over the module’s own figures. At least one recognized nonempty file must be collected across all roles.\nExample: Use fixtures/enrichment-out as the enrichment result directory and choose a separate output directory.",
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
      "id": "denovo_assembly_out",
      "type": "Directory?",
      "label": "De novo assembly report directory",
      "doc": "Purpose: Include existing assembly quality tables and an available MultiQC subreport.\nValue: One existing local rnaseq-denovo-assembly-flow run directory. The teaching example uses fixtures/denovo-assembly-out with a nonempty 04_reports/flow_summary.tsv.\nIf omitted: The collector uses the standard run’s 03_results/denovo_assembly directory if available. In archive mode it can also use this role’s reconstructed summary. An unavailable role is skipped.\nConditions: Use the completed result directory. The overview reads filtered_transcripts, filtered_n50 and busco_status from 04_reports/flow_summary.tsv. A separate assembly_summary.tsv can be collected without supplying the overview values. At least one recognized nonempty file must be collected across all roles.\nExample: Use fixtures/denovo-assembly-out as the de novo assembly report directory and choose a separate output directory.",
      "inputBinding": {
        "position": 9,
        "prefix": "--denovo-assembly-out"
      },
      "taffish:cli": {
        "long": "--denovo-assembly-out",
        "origin": "local"
      },
      "taffish:inputRole": "input-path"
    },
    {
      "id": "denovo_expression_out",
      "type": "Directory?",
      "label": "De novo expression report directory",
      "doc": "Purpose: Include existing transcript count and TPM tables, optional aggregated matrices, mapping summaries and available QC pages.\nValue: One existing local rnaseq-denovo-expression-flow run directory. The teaching example uses fixtures/denovo-expression-out with a nonempty 04_reports/mapping_summary.tsv.\nIf omitted: The collector uses the standard run’s 03_results/denovo_expression directory if available. In archive mode it can also use this role’s reconstructed summary. An unavailable role is skipped.\nConditions: The overview reads mapping_mode from 04_reports/mapping_summary.tsv. In denovo mode, when the reference expression table gives no average, Avg Salmon reads uses estimated_num_reads from 04_reports/expression_summary.tsv. The de novo chapter previews the first two columns of that sample table. The flow_summary.tsv in the same directory supplies the sample count fallback and usually supplies transcript_rows and gene_rows. See the de novo expression result card for first-column collisions.\nExample: Use fixtures/denovo-expression-out as the de novo expression report directory and choose a separate output directory.",
      "inputBinding": {
        "position": 10,
        "prefix": "--denovo-expression-out"
      },
      "taffish:cli": {
        "long": "--denovo-expression-out",
        "origin": "local"
      },
      "taffish:inputRole": "input-path"
    },
    {
      "id": "denovo_annotation_out",
      "type": "Directory?",
      "label": "De novo annotation report directory",
      "doc": "Purpose: Include existing annotation summaries, mapping and feature tables and any upstream gene-set inventories.\nValue: One existing local rnaseq-denovo-annotation-flow run directory. The teaching example uses fixtures/denovo-annotation-out with a nonempty 04_reports/annotation_summary.tsv.\nIf omitted: The collector uses the standard run’s 03_results/denovo_annotation directory if available. In archive mode it can also use this role’s reconstructed summary. An unavailable role is skipped.\nConditions: Supply the result directory above 03_results and 04_reports. The report can be generated from the summary alone. The readiness notice checks for two separate nonempty files in 03_results/gene_sets. At least one recognized nonempty file must be collected across all roles.\nExample: Use fixtures/denovo-annotation-out as the de novo annotation report directory and choose a separate output directory.",
      "inputBinding": {
        "position": 11,
        "prefix": "--denovo-annotation-out"
      },
      "taffish:cli": {
        "long": "--denovo-annotation-out",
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
        "position": 12,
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
      "doc": "Purpose: Place a project title in the main heading, the companion page title, the project summary and the run manifest.\nValue: One single-line text value such as Leaf time course. Spaces within the title belong to the same command argument.\nIf omitted: The native wrapper uses RNA-seq project.\nConditions: Use a single line. A legitimate title such as Fjäll class can trigger this version’s encoding check on the interpretation guide and stop the run before the main report exists. Inspect 01_logs/steps/02_render_report.log and run.manifest.json.\nExample: Set Leaf time course for the combined differential expression and enrichment report.",
      "inputBinding": {
        "position": 13,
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
      "id": "analysis_mode",
      "type": [
        "null",
        {
          "type": "enum",
          "symbols": [
            "auto",
            "reference",
            "denovo",
            "mixed"
          ]
        }
      ],
      "label": "Analysis mode shown in the report",
      "doc": "Purpose: Select the report mode used for metric sources, display labels and workflow navigation.\nValue: auto infers a label, reference denotes genome-guided evidence, denovo denotes no-reference evidence, and mixed denotes both.\nIf omitted: With auto the collector reads mode from the parent 04_reports/flow_summary.tsv. If it still has no mode, de novo evidence without a reference module gives denovo. Otherwise any reference, expression, alignment, counting, alignment-QC, DE or enrichment module gives reference. With no qualifying evidence it reports unspecified.\nConditions: A de novo directory or a detected archive recording analysis_mode=denovo can set denovo_present. A denovo mode plus this marker selects the de novo workflow and sidebar. The marker also controls the de novo section and its eight additional metrics. For an intentionally mixed label give mixed or use a parent summary with mode set to mixed.\nExample: Set mixed in the mixed-evidence example to label both sets of existing outputs.",
      "inputBinding": {
        "position": 14,
        "prefix": "--analysis-mode"
      },
      "taffish:cli": {
        "long": "--analysis-mode",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "auto"
      }
    },
    {
      "id": "analysis_route",
      "type": [
        "null",
        {
          "type": "enum",
          "symbols": [
            "auto",
            "salmon",
            "both",
            "none",
            "unknown"
          ]
        }
      ],
      "label": "Route shown in key metrics",
      "doc": "Purpose: Set the route text used in the overview and 04_reports/key_metrics.tsv.\nValue: auto consults the standard summary. salmon identifies the quantification route, both records quantification plus alignment/counting, none declares no route and unknown records an unknown route.\nIf omitted: With auto, read route from the standard flow summary. Outside denovo mode, try Route in the parent key_metrics.tsv next. If still missing in reference mode, alignment, count or alignment-QC implies both, otherwise expression implies the Salmon route. With neither, reference mode displays not recorded by upstream package. Denovo mode uses salmon when no route was recorded.\nConditions: In reference mode both, salmon and older stored route spellings are shown as human-readable descriptions. Resolved denovo mode wraps the route value as de novo <route> (assembled transcriptome). The selected directories determine what is actually collected.\nExample: Set both for the reference-evidence report whose inputs include alignment and counts.",
      "inputBinding": {
        "position": 15,
        "prefix": "--analysis-route"
      },
      "taffish:cli": {
        "long": "--analysis-route",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "auto"
      }
    },
    {
      "id": "de_source",
      "type": [
        "null",
        {
          "type": "enum",
          "symbols": [
            "auto",
            "salmon",
            "featurecounts",
            "none",
            "unknown"
          ]
        }
      ],
      "label": "Count source shown in key metrics",
      "doc": "Purpose: Identify the count source shown in the reference, mixed or unspecified report overview.\nValue: auto consults the standard summary. salmon denotes Salmon/tximport, featurecounts denotes featureCounts, none records no source and unknown records an unknown source.\nIf omitted: With auto read de_source from the parent flow summary. Outside denovo mode, a missing value falls back to DE source in the parent key_metrics.tsv. In reference mode a still-missing source displays not recorded by upstream package.\nConditions: In reference mode a recorded salmon, tximport or expression displays Salmon/tximport gene counts. A recorded featurecounts or featureCounts displays featureCounts gene counts. In denovo mode the display uses mapping_mode in the de novo expression mapping summary, even with an explicit --de-source. tx2gene, cluster and all other or absent values display tx2gene-derived, pseudo-gene and transcript counts respectively. Verify the data from the producing run.\nExample: Use featurecounts in the explicit reference-evidence example to record the stated count source.",
      "inputBinding": {
        "position": 16,
        "prefix": "--de-source"
      },
      "taffish:cli": {
        "long": "--de-source",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "auto"
      }
    },
    {
      "id": "force",
      "type": "boolean?",
      "label": "Replace an existing report",
      "doc": "Purpose: Permit replacement of managed report products under the selected output root.\nValue: A switch supplied without a value.\nIf omitted: An existing output path causes the run to stop.\nConditions: In an existing dedicated destination, this version deletes 00_inputs, 01_logs, 02_intermediate, 03_results, 04_reports and run.manifest.json. The standard-run root is checked first. Individual module paths are checked later, so an error can leave a partial replacement. Use a separate destination for every source or archive.\nExample: Enable force to regenerate a dedicated teaching report whose previous managed contents may be replaced.",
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
      "label": "Complete report directory",
      "doc": "The complete named --outdir child, including the standalone main page, companion page, embedded and copied resources, archived input reconstruction where applicable, logs and final manifest.",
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
    "basis": "All seventeen ordinary options are bound. Filesystem and upstream table content are checked separately from CWL directory types."
  },
  "taffish:verification": [
    {
      "kind": "documentation",
      "result": "pass",
      "scope": [
        "Checked the fixed release options, archive re-render, standalone PNG thumbnails, separate full-image download targets, table and child-page payloads."
      ],
      "evidence": "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf",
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
            },
            {
              "op": "defined",
              "ref": {
                "input": "denovo_assembly_out"
              }
            },
            {
              "op": "defined",
              "ref": {
                "input": "denovo_expression_out"
              }
            },
            {
              "op": "defined",
              "ref": {
                "input": "denovo_annotation_out"
              }
            }
          ]
        },
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2350-L2386"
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
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2315-L2335"
        ]
      }
    ],
    "scenarios": [
      {
        "key": "standard-run",
        "label": "Report a completed standard-flow project",
        "doc": "Choose this for a completed parent run with nested 03_results modules. Explicit module directories override discovered ones. For the three de novo roles an underscore name precedes a hyphen name. Parent plots or collected_plots directories take precedence over nested DE/enrichment figures. Check 00_inputs/upstream_outputs.tsv for the selected sources. For a previously delivered report containing collected tables and file indexes, choose the archived-delivery form.",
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
            "input": "denovo_assembly_out"
          },
          {
            "input": "denovo_expression_out"
          },
          {
            "input": "denovo_annotation_out"
          },
          {
            "input": "outdir"
          },
          {
            "input": "project_name"
          },
          {
            "input": "analysis_mode"
          },
          {
            "input": "analysis_route"
          },
          {
            "input": "de_source"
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
              "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2362-L2380"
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
          "mode-and-route",
          "denovo-overview",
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
          "denovo-assembly-files",
          "denovo-expression-files",
          "denovo-annotation-files",
          "diagnostics",
          "replacement",
          "embedded-files"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/docs/help.md#L31-L160",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/README.md",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/tests/smoke.sh",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2350-L2404",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2482-L2516"
        ]
      },
      {
        "key": "archived-delivery",
        "label": "Re-render an archived report package",
        "doc": "Choose this for a previous delivery whose module directories are no longer present. Supply its root with the original collected tables and file indexes. Both this form and the standard-run form bind the same native --standard-out. Recognition depends on directory contents. A separate output preserves the original archive.",
        "level": "basic",
        "kind": "analysis",
        "context": {
          "stdin": "unused",
          "doc": "Provide the archived delivery directory, its retained source files and a fresh output root. No stdin. To replace a missing or stale module, explicitly supply its current output directory."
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
            "input": "denovo_assembly_out"
          },
          {
            "input": "denovo_expression_out"
          },
          {
            "input": "denovo_annotation_out"
          },
          {
            "input": "outdir"
          },
          {
            "input": "project_name"
          },
          {
            "input": "analysis_mode"
          },
          {
            "input": "analysis_route"
          },
          {
            "input": "de_source"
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
            "key": "archive-root-required",
            "severity": "error",
            "doc": "Supply the archive root using --standard-out. The native collector checks its contents.",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "standard_out"
              }
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2362-L2380",
              "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2377-L2380"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "recover-archived-expression",
            "doc": "Use fixtures/archived-report as the root. Create the following tab-separated teaching files below it. The inventory has only its header.\n04_reports/collected_files.tsv\nmodule\trole\toriginal_path\tlocal_path\tkind\tbytes\n\n03_results/collected_tables/expression.summary.class.tsv\nsample_id\testimated_num_reads\nArchiveA\t55\n\n04_reports/key_metrics.tsv\nmetric\tvalue\tnote\nSamples\t4\tclass size\nRoute\texpression\tclass route\nDE source\ttximport\tclass source\n\nExpect standard_report_package=yes, Samples 4 and Avg Salmon reads 55.00. The expression root in 00_inputs/upstream_outputs.tsv points under the new 02_intermediate/standard_report_package. Open the recovered table under Deliverables, and keep the original archive.",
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
                  "location": "fixtures/archived-report"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "rerender-archive"
              }
            ]
          },
          {
            "key": "override-archived-expression",
            "doc": "Use fixtures/archived-report as the root. Create the following tab-separated teaching files below it. The inventory has only its header.\n04_reports/collected_files.tsv\nmodule\trole\toriginal_path\tlocal_path\tkind\tbytes\n\n03_results/collected_tables/expression.summary.class.tsv\nsample_id\testimated_num_reads\nArchiveA\t55\n\n04_reports/key_metrics.tsv\nmetric\tvalue\tnote\nSamples\t4\tclass size\nRoute\texpression\tclass route\nDE source\ttximport\tclass source\n\nAlso provide fixtures/expression-out with 04_reports/expression_summary.tsv:\nsample_id\testimated_num_reads\nLeafA\t110\nExpect the new Avg Salmon reads of 110.00 and an explicit expression root in 00_inputs/upstream_outputs.tsv. The archived sample count remains 4.",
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
                  "location": "fixtures/archived-report"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "rerender-overridden"
              },
              {
                "ref": {
                  "input": "expression_out"
                },
                "value": {
                  "class": "Directory",
                  "location": "fixtures/expression-out"
                }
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
          "mode-and-route",
          "denovo-overview",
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
          "denovo-assembly-files",
          "denovo-expression-files",
          "denovo-annotation-files",
          "diagnostics",
          "replacement",
          "embedded-files",
          "archived-delivery"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/docs/help.md#L31-L160",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/README.md",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/tests/smoke.sh",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2350-L2404",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2482-L2516",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L503-L534",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L601-L612",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2377-L2395"
        ]
      },
      {
        "key": "one-module",
        "label": "Report one individual module",
        "doc": "Choose this for one completed module. Source choices include reference, expression, alignment, count, alignment-QC, differential expression, enrichment and the three de novo report directories. Select its matching role and a dedicated destination.",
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
            "input": "denovo_assembly_out"
          },
          {
            "input": "denovo_expression_out"
          },
          {
            "input": "denovo_annotation_out"
          },
          {
            "input": "outdir"
          },
          {
            "input": "project_name"
          },
          {
            "input": "analysis_mode"
          },
          {
            "input": "analysis_route"
          },
          {
            "input": "de_source"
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
                              "input": "reference_out"
                            }
                          },
                          {
                            "op": "defined",
                            "ref": {
                              "input": "denovo_assembly_out"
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
                              "input": "denovo_expression_out"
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
                              "input": "denovo_annotation_out"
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
                              "input": "expression_out"
                            }
                          },
                          {
                            "op": "defined",
                            "ref": {
                              "input": "denovo_assembly_out"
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
                              "input": "denovo_expression_out"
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
                              "input": "denovo_annotation_out"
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
                              "input": "alignment_out"
                            }
                          },
                          {
                            "op": "defined",
                            "ref": {
                              "input": "denovo_assembly_out"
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
                              "input": "denovo_expression_out"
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
                              "input": "denovo_annotation_out"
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
                              "input": "count_out"
                            }
                          },
                          {
                            "op": "defined",
                            "ref": {
                              "input": "denovo_assembly_out"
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
                              "input": "denovo_expression_out"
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
                              "input": "denovo_annotation_out"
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
                              "input": "alignment_qc_out"
                            }
                          },
                          {
                            "op": "defined",
                            "ref": {
                              "input": "denovo_assembly_out"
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
                              "input": "denovo_expression_out"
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
                              "input": "denovo_annotation_out"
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
                              "input": "denovo_assembly_out"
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
                              "input": "denovo_expression_out"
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
                              "input": "denovo_annotation_out"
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
                              "input": "enrichment_out"
                            }
                          },
                          {
                            "op": "defined",
                            "ref": {
                              "input": "denovo_assembly_out"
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
                              "input": "enrichment_out"
                            }
                          },
                          {
                            "op": "defined",
                            "ref": {
                              "input": "denovo_expression_out"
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
                              "input": "enrichment_out"
                            }
                          },
                          {
                            "op": "defined",
                            "ref": {
                              "input": "denovo_annotation_out"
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
                              "input": "denovo_assembly_out"
                            }
                          },
                          {
                            "op": "defined",
                            "ref": {
                              "input": "denovo_expression_out"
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
                              "input": "denovo_assembly_out"
                            }
                          },
                          {
                            "op": "defined",
                            "ref": {
                              "input": "denovo_annotation_out"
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
                              "input": "denovo_expression_out"
                            }
                          },
                          {
                            "op": "defined",
                            "ref": {
                              "input": "denovo_annotation_out"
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
              "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2350-L2386"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "reference",
            "doc": "Use the rnaseq-index-flow run root fixtures/reference-out. For a teaching input, create 04_reports/reference_summary.tsv beneath it with these tab-separated lines:\nmetric\tvalue\ntranscript_count\t2\nLook for the reference entry in 04_reports/collected_files.tsv and open 04_reports/rnaseq_report.html. Reading guide can open the embedded page. The full bundle also contains the sibling report_interpretation.html and its return link.",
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
            "doc": "Use the rnaseq-expression-flow run root fixtures/expression-out. For a teaching input, create 04_reports/expression_summary.tsv beneath it with these tab-separated lines:\nsample_id\testimated_num_reads\nLeafA\t110\nLook for the expression entry in 04_reports/collected_files.tsv and open 04_reports/rnaseq_report.html. Reading guide can open the embedded page. The full bundle also contains the sibling report_interpretation.html and its return link.",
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
            "doc": "Use the rnaseq-alignment-flow run root fixtures/align-out. For a teaching input, create 03_results/alignment_summary.tsv beneath it with these tab-separated lines:\nsample_id\tmapped_percent\nLeafA\t80.0\nLook for the alignment entry in 04_reports/collected_files.tsv and open 04_reports/rnaseq_report.html. Reading guide can open the embedded page. The full bundle also contains the sibling report_interpretation.html and its return link.",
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
            "doc": "Use the rnaseq-count-flow run root fixtures/count-out. For a teaching input, create 03_results/matrices/gene_counts.tsv beneath it with these tab-separated lines:\ngene_id\tLeafA\nGeneA\t10\nLook for the count entry in 04_reports/collected_files.tsv and open 04_reports/rnaseq_report.html. Reading guide can open the embedded page. The full bundle also contains the sibling report_interpretation.html and its return link.",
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
            "doc": "Use the rnaseq-alignment-qc-flow run root fixtures/alignment-qc-out. For a teaching input, create 04_reports/rnaseq_qc_summary.tsv beneath it with these tab-separated lines:\nsample_id\tassigned_tags\nLeafA\t10\nLook for the alignment-qc entry in 04_reports/collected_files.tsv and open 04_reports/rnaseq_report.html. Reading guide can open the embedded page. The full bundle also contains the sibling report_interpretation.html and its return link.",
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
            "doc": "Use the rnaseq-de-flow run root fixtures/de-out. For a teaching input, create 03_results/de/results.tsv beneath it with these tab-separated lines:\ngene_id\tlog2FoldChange\tpadj\nGeneA\t1\t0.05\nLook for the de entry in 04_reports/collected_files.tsv and open 04_reports/rnaseq_report.html. Reading guide can open the embedded page. The full bundle also contains the sibling report_interpretation.html and its return link.",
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
            "doc": "Use the rnaseq-enrichment-flow run root fixtures/enrichment-out. For a teaching input, create 03_results/enrichment/plot_summary.tsv beneath it with these tab-separated lines:\nmetric\tvalue\nplot_style\tclassroom-summary\nLook for the enrichment entry in 04_reports/collected_files.tsv and open 04_reports/rnaseq_report.html. Reading guide can open the embedded page. The full bundle also contains the sibling report_interpretation.html and its return link.",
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
          },
          {
            "key": "denovo-assembly",
            "doc": "Use the rnaseq-denovo-assembly-flow run root fixtures/denovo-assembly-out. For a teaching input, create 04_reports/flow_summary.tsv beneath it with these tab-separated lines:\nmetric\tvalue\nfiltered_transcripts\t12\nfiltered_n50\t1200\nbusco_status\tskipped\nLook for the denovo-assembly entry in 04_reports/collected_files.tsv and open 04_reports/rnaseq_report.html. Reading guide can open the embedded page. The full bundle also contains the sibling report_interpretation.html and its return link.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "denovo_assembly_out"
                },
                "value": {
                  "class": "Directory",
                  "location": "fixtures/denovo-assembly-out"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "denovo-assembly-report"
              }
            ]
          },
          {
            "key": "denovo-expression",
            "doc": "Use the rnaseq-denovo-expression-flow run root fixtures/denovo-expression-out. For a teaching input, create 04_reports/mapping_summary.tsv beneath it with these tab-separated lines:\nmetric\tvalue\nmapping_mode\tnone\n\nIn the same de novo expression directory create 04_reports/flow_summary.tsv with these tab-separated lines:\nmetric\tvalue\nsample_count\t2\ntranscript_rows\t19\ngene_rows\t0\n\nIn the same de novo expression directory create 04_reports/expression_summary.tsv with these tab-separated lines:\nsample_id\tlayout\testimated_num_reads\nClassA\tsingle\t240\nClassB\tsingle\t360\nLook for the denovo-expression entry in 04_reports/collected_files.tsv and open 04_reports/rnaseq_report.html. Reading guide can open the embedded page. The full bundle also contains the sibling report_interpretation.html and its return link. In key_metrics.tsv expect Samples 2, Avg Salmon reads 300.00, De novo transcript rows 19 and Pseudo-gene rows 0. The sidebar skips from Workflow to De novo route. The reference-only alignment and count metrics read N/A (de novo).",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "denovo_expression_out"
                },
                "value": {
                  "class": "Directory",
                  "location": "fixtures/denovo-expression-out"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "denovo-expression-report"
              }
            ]
          },
          {
            "key": "denovo-annotation",
            "doc": "Use the rnaseq-denovo-annotation-flow run root fixtures/denovo-annotation-out. For a teaching input, create 04_reports/annotation_summary.tsv beneath it with these tab-separated lines:\nmetric\tvalue\nannotated_transcript_count\t3\ngene_set_count\t2\nLook for the denovo-annotation entry in 04_reports/collected_files.tsv and open 04_reports/rnaseq_report.html. Reading guide can open the embedded page. The full bundle also contains the sibling report_interpretation.html and its return link.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "denovo_annotation_out"
                },
                "value": {
                  "class": "Directory",
                  "location": "fixtures/denovo-annotation-out"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "denovo-annotation-report"
              }
            ]
          },
          {
            "key": "standalone-png",
            "doc": "Use a DE run root with a displayed PNG to verify single-file delivery. For a classroom fixture, create fixtures/de-figure-out/03_results/de/results.tsv with the following tab-separated data:\ngene_id\tlog2FoldChange\tpadj\nGeneA\t1\t0.05\nPlace a PNG at fixtures/de-figure-out/03_results/plots/pca_plot.png. A portable two-pixel classroom image can be obtained by base64-decoding these bytes:\niVBORw0KGgoAAAANSUhEUgAAAAIAAAABCAIAAAB7QOjdAAAAD0lEQVR4nGNQKLjw4YACAAqnAzHDGH0HAAAAAElFTkSuQmCC\nOpen 04_reports/rnaseq_report.html, then copy only that file to a new directory. The PCA thumbnail is embedded. To open the original image via its download link, keep 03_results/collected_plots in its original relative location. The plot_gallery.tsv row records both the PNG path and its data URI.",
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
                  "location": "fixtures/de-figure-out"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "single-page-figure"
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
          "mode-and-route",
          "denovo-overview",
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
          "denovo-assembly-files",
          "denovo-expression-files",
          "denovo-annotation-files",
          "diagnostics",
          "replacement",
          "embedded-files"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/docs/help.md#L31-L160",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/README.md",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/tests/smoke.sh",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2350-L2404",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2482-L2516"
        ]
      },
      {
        "key": "combined-report",
        "label": "Combine reference-route or shared outputs",
        "doc": "Choose this for two or more explicit reference-route or shared DE/enrichment directories from the same project. The collector indexes the reported sources and leaves verification of sample and reference compatibility to the reader.",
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
            "input": "denovo_assembly_out"
          },
          {
            "input": "denovo_expression_out"
          },
          {
            "input": "denovo_annotation_out"
          },
          {
            "input": "outdir"
          },
          {
            "input": "project_name"
          },
          {
            "input": "analysis_mode"
          },
          {
            "input": "analysis_route"
          },
          {
            "input": "de_source"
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
            "doc": "Select at least two explicit modules, without a standard root or de novo-specific input.",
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
                            "input": "reference_out"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "denovo_assembly_out"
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
                            "input": "denovo_expression_out"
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
                            "input": "denovo_annotation_out"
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
                            "input": "expression_out"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "denovo_assembly_out"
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
                            "input": "denovo_expression_out"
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
                            "input": "denovo_annotation_out"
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
                            "input": "alignment_out"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "denovo_assembly_out"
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
                            "input": "denovo_expression_out"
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
                            "input": "denovo_annotation_out"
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
                            "input": "count_out"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "denovo_assembly_out"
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
                            "input": "denovo_expression_out"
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
                            "input": "denovo_annotation_out"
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
                            "input": "alignment_qc_out"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "denovo_assembly_out"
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
                            "input": "denovo_expression_out"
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
                            "input": "denovo_annotation_out"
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
                            "input": "denovo_assembly_out"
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
                            "input": "denovo_expression_out"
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
                            "input": "denovo_annotation_out"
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
                            "input": "enrichment_out"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "denovo_assembly_out"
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
                            "input": "enrichment_out"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "denovo_expression_out"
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
                            "input": "enrichment_out"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "denovo_annotation_out"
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
                            "input": "denovo_assembly_out"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "denovo_expression_out"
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
                            "input": "denovo_assembly_out"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "denovo_annotation_out"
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
                            "input": "denovo_expression_out"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "denovo_annotation_out"
                          }
                        }
                      ]
                    }
                  ]
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "denovo_assembly_out"
                        }
                      },
                      {
                        "op": "defined",
                        "ref": {
                          "input": "denovo_expression_out"
                        }
                      },
                      {
                        "op": "defined",
                        "ref": {
                          "input": "denovo_annotation_out"
                        }
                      }
                    ]
                  }
                }
              ]
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2350-L2389"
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
              },
              {
                "ref": {
                  "input": "analysis_mode"
                },
                "value": "reference"
              },
              {
                "ref": {
                  "input": "analysis_route"
                },
                "value": "both"
              },
              {
                "ref": {
                  "input": "de_source"
                },
                "value": "featurecounts"
              }
            ]
          },
          {
            "key": "all-reference",
            "doc": "Use the rnaseq-index-flow run root fixtures/reference-out. For a teaching input, create 04_reports/reference_summary.tsv beneath it with these tab-separated lines:\nmetric\tvalue\ntranscript_count\t2\n\nUse the rnaseq-expression-flow run root fixtures/expression-out. For a teaching input, create 04_reports/expression_summary.tsv beneath it with these tab-separated lines:\nsample_id\testimated_num_reads\nLeafA\t110\n\nUse the rnaseq-alignment-flow run root fixtures/align-out. For a teaching input, create 03_results/alignment_summary.tsv beneath it with these tab-separated lines:\nsample_id\tmapped_percent\nLeafA\t80.0\n\nUse the rnaseq-count-flow run root fixtures/count-out. For a teaching input, create 03_results/matrices/gene_counts.tsv beneath it with these tab-separated lines:\ngene_id\tLeafA\nGeneA\t10\n\nUse the rnaseq-alignment-qc-flow run root fixtures/alignment-qc-out. For a teaching input, create 04_reports/rnaseq_qc_summary.tsv beneath it with these tab-separated lines:\nsample_id\tassigned_tags\nLeafA\t10\n\nUse the rnaseq-de-flow run root fixtures/de-out. For a teaching input, create 03_results/de/results.tsv beneath it with these tab-separated lines:\ngene_id\tlog2FoldChange\tpadj\nGeneA\t1\t0.05\n\nUse the rnaseq-enrichment-flow run root fixtures/enrichment-out. For a teaching input, create 03_results/enrichment/plot_summary.tsv beneath it with these tab-separated lines:\nmetric\tvalue\nplot_style\tclassroom-summary\nOpen the inventory for the seven reference and shared roles. Expect seven fixture tables and seven provided rows.",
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
                "value": "all-reference-report"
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
          "mode-and-route",
          "denovo-overview",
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
          "denovo-assembly-files",
          "denovo-expression-files",
          "denovo-annotation-files",
          "diagnostics",
          "replacement",
          "embedded-files"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/docs/help.md#L31-L160",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/README.md",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/tests/smoke.sh",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2350-L2404",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2482-L2516"
        ]
      },
      {
        "key": "denovo-report",
        "label": "Combine de novo report directories",
        "doc": "Choose this when at least two explicit sources include a de novo assembly, expression or annotation directory. Shared DE or enrichment reports from the same project may also be present. Check both inventories and the de novo project section. In resolved denovo mode, use the De novo route sidebar link for the sample-table preview and open key_metrics.tsv for the read average.",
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
            "input": "denovo_assembly_out"
          },
          {
            "input": "denovo_expression_out"
          },
          {
            "input": "denovo_annotation_out"
          },
          {
            "input": "outdir"
          },
          {
            "input": "project_name"
          },
          {
            "input": "analysis_mode"
          },
          {
            "input": "analysis_route"
          },
          {
            "input": "de_source"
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
            "key": "denovo-combined-only",
            "severity": "error",
            "doc": "Select a de novo module and at least one other explicit module. Shared DE or enrichment directories are available here. Use mixed for a reference-specific directory.",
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
                      "op": "defined",
                      "ref": {
                        "input": "denovo_assembly_out"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "denovo_expression_out"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "denovo_annotation_out"
                      }
                    }
                  ]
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
                            "input": "reference_out"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "denovo_assembly_out"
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
                            "input": "denovo_expression_out"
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
                            "input": "denovo_annotation_out"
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
                            "input": "expression_out"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "denovo_assembly_out"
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
                            "input": "denovo_expression_out"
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
                            "input": "denovo_annotation_out"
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
                            "input": "alignment_out"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "denovo_assembly_out"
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
                            "input": "denovo_expression_out"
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
                            "input": "denovo_annotation_out"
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
                            "input": "count_out"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "denovo_assembly_out"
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
                            "input": "denovo_expression_out"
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
                            "input": "denovo_annotation_out"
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
                            "input": "alignment_qc_out"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "denovo_assembly_out"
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
                            "input": "denovo_expression_out"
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
                            "input": "denovo_annotation_out"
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
                            "input": "denovo_assembly_out"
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
                            "input": "denovo_expression_out"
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
                            "input": "denovo_annotation_out"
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
                            "input": "enrichment_out"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "denovo_assembly_out"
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
                            "input": "enrichment_out"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "denovo_expression_out"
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
                            "input": "enrichment_out"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "denovo_annotation_out"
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
                            "input": "denovo_assembly_out"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "denovo_expression_out"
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
                            "input": "denovo_assembly_out"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "denovo_annotation_out"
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
                            "input": "denovo_expression_out"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "denovo_annotation_out"
                          }
                        }
                      ]
                    }
                  ]
                },
                {
                  "op": "not",
                  "arg": {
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
                      }
                    ]
                  }
                }
              ]
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2350-L2389"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "three-denovo",
            "doc": "Use the rnaseq-denovo-assembly-flow run root fixtures/denovo-assembly-out. For a teaching input, create 04_reports/flow_summary.tsv beneath it with these tab-separated lines:\nmetric\tvalue\nfiltered_transcripts\t12\nfiltered_n50\t1200\nbusco_status\tskipped\n\nUse the rnaseq-denovo-expression-flow run root fixtures/denovo-expression-out. For a teaching input, create 04_reports/mapping_summary.tsv beneath it with these tab-separated lines:\nmetric\tvalue\nmapping_mode\tnone\n\nIn the same de novo expression directory create 04_reports/flow_summary.tsv with these tab-separated lines:\nmetric\tvalue\nsample_count\t2\ntranscript_rows\t19\ngene_rows\t0\n\nIn the same de novo expression directory create 04_reports/expression_summary.tsv with these tab-separated lines:\nsample_id\tlayout\testimated_num_reads\nClassA\tsingle\t240\nClassB\tsingle\t360\n\nUse the rnaseq-denovo-annotation-flow run root fixtures/denovo-annotation-out. For a teaching input, create 04_reports/annotation_summary.tsv beneath it with these tab-separated lines:\nmetric\tvalue\nannotated_transcript_count\t3\ngene_set_count\t2\nInspect the de novo chapter and its eight overview metrics. The example reports 12 filtered transcripts, N50 1200, transcript-only mapping and 3 annotated transcripts. The summary records two gene sets while the teaching fixture has no GMT/background pair. Check the notice in the HTML. In key_metrics.tsv expect Samples 2, Avg Salmon reads 300.00, De novo transcript rows 19 and Pseudo-gene rows 0. The sidebar skips from Workflow to De novo route. The reference-only alignment and count metrics read N/A (de novo).",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "denovo_assembly_out"
                },
                "value": {
                  "class": "Directory",
                  "location": "fixtures/denovo-assembly-out"
                }
              },
              {
                "ref": {
                  "input": "denovo_expression_out"
                },
                "value": {
                  "class": "Directory",
                  "location": "fixtures/denovo-expression-out"
                }
              },
              {
                "ref": {
                  "input": "denovo_annotation_out"
                },
                "value": {
                  "class": "Directory",
                  "location": "fixtures/denovo-annotation-out"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "denovo-report"
              },
              {
                "ref": {
                  "input": "analysis_mode"
                },
                "value": "denovo"
              },
              {
                "ref": {
                  "input": "project_name"
                },
                "value": "Classroom de novo"
              }
            ]
          },
          {
            "key": "assembly-and-shared",
            "doc": "Use the rnaseq-denovo-assembly-flow run root fixtures/denovo-assembly-out. For a teaching input, create 04_reports/flow_summary.tsv beneath it with these tab-separated lines:\nmetric\tvalue\nfiltered_transcripts\t12\nfiltered_n50\t1200\nbusco_status\tskipped\n\nUse the rnaseq-enrichment-flow run root fixtures/enrichment-out. For a teaching input, create 03_results/enrichment/plot_summary.tsv beneath it with these tab-separated lines:\nmetric\tvalue\nplot_style\tclassroom-summary\nThe shared enrichment summary metadata and the existing assembly summary contribute one table each. Check both source paths in the inventory. Its inferred denovo mode displays Route as de novo unknown (assembled transcriptome) and DE source as de novo transcript counts.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "denovo_assembly_out"
                },
                "value": {
                  "class": "Directory",
                  "location": "fixtures/denovo-assembly-out"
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
                "value": "denovo-shared-report"
              },
              {
                "ref": {
                  "input": "analysis_route"
                },
                "value": "unknown"
              },
              {
                "ref": {
                  "input": "de_source"
                },
                "value": "none"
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
          "mode-and-route",
          "denovo-overview",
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
          "denovo-assembly-files",
          "denovo-expression-files",
          "denovo-annotation-files",
          "diagnostics",
          "replacement",
          "embedded-files"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/docs/help.md#L31-L160",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/README.md",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/tests/smoke.sh",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2350-L2404",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2482-L2516"
        ]
      },
      {
        "key": "mixed-report",
        "label": "Collect reference and de novo outputs together",
        "doc": "Choose this for individual directories from both sets of modules. Choose mixed explicitly if the overview should carry that label. Verify the meaning of each input table separately before comparing results.",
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
            "input": "denovo_assembly_out"
          },
          {
            "input": "denovo_expression_out"
          },
          {
            "input": "denovo_annotation_out"
          },
          {
            "input": "outdir"
          },
          {
            "input": "project_name"
          },
          {
            "input": "analysis_mode"
          },
          {
            "input": "analysis_route"
          },
          {
            "input": "de_source"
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
            "key": "mixed-sources",
            "severity": "error",
            "doc": "Select at least one explicit de novo directory and one reference, expression, alignment, count or alignment-QC directory.",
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
                      "op": "defined",
                      "ref": {
                        "input": "denovo_assembly_out"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "denovo_expression_out"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "denovo_annotation_out"
                      }
                    }
                  ]
                },
                {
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
                    }
                  ]
                }
              ]
            },
            "evidence": [
              "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2350-L2389"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "mixed-evidence",
            "doc": "Use the rnaseq-index-flow run root fixtures/reference-out. For a teaching input, create 04_reports/reference_summary.tsv beneath it with these tab-separated lines:\nmetric\tvalue\ntranscript_count\t2\n\nUse the rnaseq-denovo-expression-flow run root fixtures/denovo-expression-out. For a teaching input, create 04_reports/mapping_summary.tsv beneath it with these tab-separated lines:\nmetric\tvalue\nmapping_mode\tnone\n\nIn the same de novo expression directory create 04_reports/flow_summary.tsv with these tab-separated lines:\nmetric\tvalue\nsample_count\t2\ntranscript_rows\t19\ngene_rows\t0\n\nIn the same de novo expression directory create 04_reports/expression_summary.tsv with these tab-separated lines:\nsample_id\tlayout\testimated_num_reads\nClassA\tsingle\t240\nClassB\tsingle\t360\nCheck mixed reference + denovo in key_metrics.tsv. Both source families remain in the inventory, and the project page includes the de novo section. With mixed mode and only a de novo expression sample table, the read average is a dot. The de novo section still previews the samples.",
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
                  "input": "denovo_expression_out"
                },
                "value": {
                  "class": "Directory",
                  "location": "fixtures/denovo-expression-out"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "mixed-report"
              },
              {
                "ref": {
                  "input": "analysis_mode"
                },
                "value": "mixed"
              },
              {
                "ref": {
                  "input": "analysis_route"
                },
                "value": "none"
              },
              {
                "ref": {
                  "input": "de_source"
                },
                "value": "unknown"
              }
            ]
          },
          {
            "key": "auto-with-reference",
            "doc": "Use the rnaseq-index-flow run root fixtures/reference-out. For a teaching input, create 04_reports/reference_summary.tsv beneath it with these tab-separated lines:\nmetric\tvalue\ntranscript_count\t2\n\nUse the rnaseq-denovo-annotation-flow run root fixtures/denovo-annotation-out. For a teaching input, create 04_reports/annotation_summary.tsv beneath it with these tab-separated lines:\nmetric\tvalue\nannotated_transcript_count\t3\ngene_set_count\t2\nWithout a standard summary or mode override, the supplied reference directory makes the mode reference even with de novo annotation present. Check denovo_present=yes in project_summary.tsv.",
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
                  "input": "denovo_annotation_out"
                },
                "value": {
                  "class": "Directory",
                  "location": "fixtures/denovo-annotation-out"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "auto-mixed-report"
              }
            ]
          },
          {
            "key": "all-individual",
            "doc": "Use the rnaseq-index-flow run root fixtures/reference-out. For a teaching input, create 04_reports/reference_summary.tsv beneath it with these tab-separated lines:\nmetric\tvalue\ntranscript_count\t2\n\nUse the rnaseq-expression-flow run root fixtures/expression-out. For a teaching input, create 04_reports/expression_summary.tsv beneath it with these tab-separated lines:\nsample_id\testimated_num_reads\nLeafA\t110\n\nUse the rnaseq-alignment-flow run root fixtures/align-out. For a teaching input, create 03_results/alignment_summary.tsv beneath it with these tab-separated lines:\nsample_id\tmapped_percent\nLeafA\t80.0\n\nUse the rnaseq-count-flow run root fixtures/count-out. For a teaching input, create 03_results/matrices/gene_counts.tsv beneath it with these tab-separated lines:\ngene_id\tLeafA\nGeneA\t10\n\nUse the rnaseq-alignment-qc-flow run root fixtures/alignment-qc-out. For a teaching input, create 04_reports/rnaseq_qc_summary.tsv beneath it with these tab-separated lines:\nsample_id\tassigned_tags\nLeafA\t10\n\nUse the rnaseq-de-flow run root fixtures/de-out. For a teaching input, create 03_results/de/results.tsv beneath it with these tab-separated lines:\ngene_id\tlog2FoldChange\tpadj\nGeneA\t1\t0.05\n\nUse the rnaseq-enrichment-flow run root fixtures/enrichment-out. For a teaching input, create 03_results/enrichment/plot_summary.tsv beneath it with these tab-separated lines:\nmetric\tvalue\nplot_style\tclassroom-summary\n\nUse the rnaseq-denovo-assembly-flow run root fixtures/denovo-assembly-out. For a teaching input, create 04_reports/flow_summary.tsv beneath it with these tab-separated lines:\nmetric\tvalue\nfiltered_transcripts\t12\nfiltered_n50\t1200\nbusco_status\tskipped\n\nUse the rnaseq-denovo-expression-flow run root fixtures/denovo-expression-out. For a teaching input, create 04_reports/mapping_summary.tsv beneath it with these tab-separated lines:\nmetric\tvalue\nmapping_mode\tnone\n\nIn the same de novo expression directory create 04_reports/flow_summary.tsv with these tab-separated lines:\nmetric\tvalue\nsample_count\t2\ntranscript_rows\t19\ngene_rows\t0\n\nIn the same de novo expression directory create 04_reports/expression_summary.tsv with these tab-separated lines:\nsample_id\tlayout\testimated_num_reads\nClassA\tsingle\t240\nClassB\tsingle\t360\n\nUse the rnaseq-denovo-annotation-flow run root fixtures/denovo-annotation-out. For a teaching input, create 04_reports/annotation_summary.tsv beneath it with these tab-separated lines:\nmetric\tvalue\nannotated_transcript_count\t3\ngene_set_count\t2\nOpen the inventory for all ten explicit roles. The de novo expression role contributes three files and the other nine contribute one each. Expect ten provided module rows. The copied tables are identified by module and role.",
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
                  "input": "denovo_assembly_out"
                },
                "value": {
                  "class": "Directory",
                  "location": "fixtures/denovo-assembly-out"
                }
              },
              {
                "ref": {
                  "input": "denovo_expression_out"
                },
                "value": {
                  "class": "Directory",
                  "location": "fixtures/denovo-expression-out"
                }
              },
              {
                "ref": {
                  "input": "denovo_annotation_out"
                },
                "value": {
                  "class": "Directory",
                  "location": "fixtures/denovo-annotation-out"
                }
              },
              {
                "ref": {
                  "input": "outdir"
                },
                "value": "all-module-report"
              },
              {
                "ref": {
                  "input": "analysis_mode"
                },
                "value": "mixed"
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
          "mode-and-route",
          "denovo-overview",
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
          "denovo-assembly-files",
          "denovo-expression-files",
          "denovo-annotation-files",
          "diagnostics",
          "replacement",
          "embedded-files"
        ],
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/docs/help.md#L31-L160",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/README.md",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/tests/smoke.sh",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2350-L2404",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2482-L2516"
        ]
      }
    ],
    "results": [
      {
        "key": "bundle",
        "label": "Keep the whole output directory",
        "doc": "Open 04_reports/rnaseq_report.html. Its script can open embedded tables, QC pages and the interpretation guide. Displayed PNG thumbnails are embedded in the page. Keep the full output directory for the original PNG and PDF downloads, fallback bundles and audit files. The named directory contains 00_inputs, 01_logs, 02_intermediate, 03_results, 04_reports and the final run.manifest.json. The current template identifier is taffish-flow-report and 04_reports/report_template_version.txt records 0.1.0.",
        "kind": "directory",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2406-L2436",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L1660-L1688",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2510-L2569",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L169-L179",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L840-L868",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L1285-L1299"
        ],
        "output": "run_directory"
      },
      {
        "key": "html",
        "label": "Open the English/Chinese project report",
        "doc": "Open 04_reports/rnaseq_report.html. Use the grouped sidebar, English/中文 switch and detected module inventory. Scrolling or resizing updates the active section and opens its group. In resolved denovo mode with denovo_present=yes, the sidebar jumps from Workflow to De novo route and shows a single workflow diagram. Reference, QC and alignment sections remain in the body. Other modes show the reference and alignment diagrams plus a third diagram when de novo evidence is present. DE table previews are limited to 20 data rows and 7 columns, ORA/GSEA to 20 rows and 8 columns. The main page carries the report logo, child pages and text tables. Displayed gallery thumbnails use embedded PNG data URIs. Clicking the full PNG or a PDF follows a relative link into 03_results/collected_plots and requires the copied file.",
        "kind": "file",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L1920-L2308",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2121-L2131",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2166-L2177",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L1980-L2032",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2118-L2131",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2281-L2307",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L169-L179",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L840-L868",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L1285-L1299"
        ]
      },
      {
        "key": "reading-guide",
        "label": "Open the offline reading guide",
        "doc": "Open Reading guide in the project report or the sibling 04_reports/report_interpretation.html. The guide has 13 bilingual chapters, including two de novo chapters, and a relative return link to rnaseq_report.html. The generated guide is copied and embedded as report.interpretation. Even a table-only report has this one linked and embedded HTML item. The two source Markdown manuals belong to the fixed release.",
        "kind": "file",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L1690-L1918",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/docs/help.md#L210-L240",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/docs/report-interpretation.en.md",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/docs/report-interpretation.zh.md",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2121-L2163",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2556-L2577",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L1690-L1740",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2522-L2535"
        ]
      },
      {
        "key": "encoding-check",
        "label": "Check that both pages finished rendering",
        "doc": "Read 01_logs/steps/02_render_report.log and check for the final run.manifest.json. Legitimate letters including ä, å, æ or ç can trigger the release’s byte-pattern check. The guide is rendered and checked first. A triggering project title can leave the guide alone. Text shown only in a sampled table can reach the later check on the main report, leaving both HTML files without a final manifest.",
        "kind": "file",
        "quantity": "zero-or-one",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L963-L987",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2527-L2536",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2556-L2577",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L963-L988",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2522-L2542"
        ]
      },
      {
        "key": "inventory",
        "label": "Trace each copied file",
        "doc": "04_reports/collected_files.tsv lists module, role, original_path, local_path, kind and bytes. The generated report.interpretation guide adds an HTML row after the upstream collection step. Table rows can include a nonempty header-only table, methods text or a manifest. For moved outputs find the basename of local_path under 03_results/collected_tables. For plots or HTML bundles resolve relative_path in their separate indexes from 04_reports. Absolute paths record where the collector generated the files.",
        "kind": "file",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L376-L489",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L376-L418",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L420-L490",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2522-L2535"
        ]
      },
      {
        "key": "summary",
        "label": "Distinguish inputs, file copies and figure groups",
        "doc": "00_inputs/upstream_outputs.tsv lists actual roots, which may include 02_intermediate/standard_report_package/<module> in an archive re-render. 04_reports/project_summary.tsv records standard_report_package, denovo_present, provided_modules, collected files, plot groups, child reports, embedded tables and the template identity. 04_reports/flow_summary.tsv is a byte-for-byte copy. The final counts include the generated interpretation guide. Read 01_logs/steps/01_collect_inputs.log for counts before the guide was added.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L1660-L1688",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L492-L630",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2483-L2516",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L503-L534",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2506-L2536"
        ]
      },
      {
        "key": "metrics",
        "label": "Trace the overview cards to the upstream tables",
        "doc": "Read 04_reports/key_metrics.tsv for the values and notes. Samples tries the standard summary sample_count, then the DE summary samples, then Samples in the parent 04_reports/key_metrics.tsv. Only resolved denovo mode then tries sample_count in the de novo expression flow summary. Avg Salmon reads prefers the ordinary expression sample table, then in denovo mode tries the de novo sample table. A measured zero is kept. Missing mapping, counting and QC measurements display N/A (de novo) in that mode. QC assigned tags sums the 04_reports alignment-QC summary. ORA/GSEA counts come from the enrichment summary. Collected plots counts groups. Embedded tables counts table rows, and Embedded HTML reports counts rows in embedded_html_reports.tsv. Check each status and id when looking for distinct usable payloads.",
        "kind": "file",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L1425-L1658",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L239-L320",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L1469-L1510",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L1538-L1643",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L1425-L1538",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L1539-L1658"
        ]
      },
      {
        "key": "plots",
        "label": "Locate PNG/PDF copies and paired figure groups",
        "doc": "Open 04_reports/plot_files.tsv for each file and plot_gallery.tsv for module/role groups. Each plot_gallery.tsv row has five columns: module, plot, png, pdf and png_data_uri. A displayed named group embeds its PNG bytes in the thumbnail. Moving only rnaseq_report.html keeps that thumbnail visible. The full-size PNG and PDF links still point under ../03_results/collected_plots/. A PDF-only group stays in plot_gallery.tsv without a named card or a PDF link inside that card. Open the file named in its pdf column, relative to 04_reports/. For a displayed card the image uses png_data_uri when available and otherwise the PNG path. The gallery takes the first PNG and PDF inventory row per group and encodes the current copy at the first PNG path. A later copy with the same local name can change those bytes. A PDF-only or unrecognized group can remain in the index. In a parent run, 03_results/plots supplies flat PNG/PDF files, then png/ and pdf/ files. An existing 03_results/collected_plots also supplies flat PNG/PDFs. Either directory suppresses nested DE/enrichment plot collection, even if empty. Same-name copies can share their final path. Compare original_path and bytes with the retained file. On re-render, a first-pass DE copy named de.pca_plot.pca_plot.png is indexed as pca_plot.pca_plot. The named PCA thumbnail can disappear while the new plot_gallery.tsv row retains the encoded PNG and the paths to both original figure formats.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L622-L697",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L376-L417",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L761-L866",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L1285-L1297",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2269-L2273",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L622-L681",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L840-L865",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L1195-L1216",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L1285-L1298",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L656-L676",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2256-L2260",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L169-L179",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L840-L868",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L1285-L1299",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L1285-L1296"
        ]
      },
      {
        "key": "mode-and-route",
        "label": "Read the resolved mode and route",
        "doc": "Read the raw analysis_mode, denovo_present and standard_report_package in project_summary.tsv. An auto mode first considers mode in the parent flow summary. Without it, de novo evidence and no reference module gives denovo, otherwise any ordinary reference or shared module gives reference. Only a parent with no qualifying evidence yields unspecified. In reference mode the route can be inferred from available modules, while an unrecorded DE source displays not recorded by upstream package. The route and DE source can also come from archived key_metrics.tsv. In denovo mode the mapping summary determines the DE source display. Check 00_inputs/upstream_outputs.tsv for the actual roots.",
        "kind": "file",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L1447-L1498",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2315-L2332",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L1660-L1687",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L1538-L1626",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L1447-L1492",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L1539-L1617",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2377-L2395"
        ]
      },
      {
        "key": "denovo-overview",
        "label": "Trace the eight de novo overview metrics",
        "doc": "A supplied, discovered or reconstructed de novo module, or a detected archive whose stored analysis_mode is denovo, adds a project section and eight rows in key_metrics.tsv. Assembly metrics come from the assembly 04_reports/flow_summary.tsv. For expression feature rows and the no-reference read average, consult the de novo expression result card. The annotation summary provides annotated transcripts and GO set counts. The readiness notice separately checks that denovo_go.gmt and denovo_background.tsv are both nonempty. Verify their contents at the original run.",
        "kind": "file",
        "quantity": "zero-or-one",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L1512-L1657",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2228-L2255",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2382-L2390",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L1512-L1533",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2228-L2250"
        ],
        "when": {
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
                "input": "denovo_assembly_out"
              }
            },
            {
              "op": "defined",
              "ref": {
                "input": "denovo_expression_out"
              }
            },
            {
              "op": "defined",
              "ref": {
                "input": "denovo_annotation_out"
              }
            }
          ]
        }
      },
      {
        "key": "deliverables",
        "label": "Find files in the delivered report",
        "doc": "Open Deliverables and Output Structure for the indexes and links to collected payloads. For reusable files consult plot_files.tsv, plot_gallery.tsv, html_reports.tsv, embedded_html_reports.tsv and collected_files.tsv in 04_reports. The copied tables and child directories are under 03_results. The inline PNG thumbnails can travel in the main HTML. Keep the relative PNG/PDF download targets, original tables, fallback pages and audit files together in the complete delivery.",
        "kind": "file",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2282-L2290",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2281-L2291",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L169-L179",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L840-L868",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L1285-L1299"
        ]
      },
      {
        "key": "qc-html",
        "label": "Open MultiQC, FastQC and Qualimap subreports",
        "doc": "html_reports.tsv points to ../03_results/collected_html/<module>.<role>/index.html. MultiQC copies its page and adjacent multiqc_report_data if present. FastQC and Qualimap copy the containing directory. The collector also writes index.embedded.html and records its status and byte size in 04_reports/embedded_html_reports.tsv. Referenced files found directly in the copied page can be inlined. Check assets referenced by an external stylesheet, script or earlier report separately. The full bundle is the fallback. Multiple input pages can share an ID, so inspect the row, relative path and retained bytes.",
        "kind": "file",
        "quantity": "zero-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L420-L489",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L708-L714",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L733-L744",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L208-L237",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L420-L491",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L1075-L1136",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L1321-L1352"
        ]
      },
      {
        "key": "provenance",
        "label": "Review methods, versions and source links",
        "doc": "Read 04_reports/versions.tsv for the Flow and template versions and collected upstream version rows. methods.txt and commands.sh include the stored upstream records. The collector reads these as text. tool_links.tsv retains one row per tool. A nonempty common summary, methods file or manifest can count as a collected table. Versions and commands alone cannot start rendering. The final run.manifest.json records source roots indirectly through the inventory, output paths, counts, report package status and template version.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L322-L358",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L492-L612",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L868-L908",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2537-L2573",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2431-L2474",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2527-L2572"
        ]
      },
      {
        "key": "standard-files",
        "label": "Completed standard-flow run",
        "doc": "Review the parent flow summary, project summary, subflows.tsv, plot_files.tsv and optional enrichment_background_filter.tsv. Its flow_summary.tsv can contribute both standard.flow_summary and standard.summary rows. Auto-discovery adds only existing 03_results block directories that lack an explicit override. Compare the chosen module roots in 00_inputs/upstream_outputs.tsv. A representative copy is 03_results/collected_tables/standard.summary.flow_summary.tsv.",
        "kind": "file",
        "quantity": "zero-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L622-L697"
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
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L614-L620"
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
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L699-L714"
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
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L716-L722"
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
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L724-L731"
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
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L733-L744",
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
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L746-L771"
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
        "doc": "The collector looks for enrichment_summary.tsv, ora_results.tsv, gsea_results.tsv, dotplot_source.tsv and plot_summary.tsv under 03_results/enrichment/. A plot_summary.tsv alone can be collected and leaves the figure index empty. The ORA section recognizes the dotplot, dotplot_original and ora_barplot roles. The files dotplot.original.png and dotplot.original.pdf map to dotplot_original, labelled Classic enrichment dotplot. The GSEA section can show gsea_nes_plot and gsea_enrichment_curves. Each group may supply PNG, PDF or both. A PDF-only group has no named card or PDF link on the page. Open the pdf column in 04_reports/plot_gallery.tsv. Open plot_files.tsv for original filenames and plot_gallery.tsv for the displayed groups. Check the producing enrichment run for the provenance of a classic plot. A representative copy is 03_results/collected_tables/enrichment.plot_summary.plot_summary.tsv.",
        "kind": "file",
        "quantity": "zero-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L773-L794",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L783-L790",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L1227-L1232",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L1285-L1296",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2268-L2273"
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
        "key": "denovo-assembly-files",
        "label": "De novo assembly report files",
        "doc": "Check 04_reports/assembly_summary.tsv and 03_results/assembly_qc for assembly_stats.tsv, seqkit_stats.tsv, read_support.tsv and busco_summary.tsv. Any MultiQC report is indexed separately. The overview selects filtered_transcripts, filtered_n50 and busco_status from the common flow_summary.tsv. The assembly sequence file stays upstream. A representative copy is 03_results/collected_tables/denovo_assembly.flow_summary.flow_summary.tsv.",
        "kind": "file",
        "quantity": "zero-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L796-L805"
        ],
        "when": {
          "op": "any",
          "args": [
            {
              "op": "defined",
              "ref": {
                "input": "denovo_assembly_out"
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
        "key": "denovo-expression-files",
        "label": "De novo expression report files",
        "doc": "The de novo chapter previews up to 20 data rows and the first two columns of 04_reports/expression_summary.tsv. The Avg Salmon reads metric uses its estimated_num_reads column when denovo mode needs the fallback. For transcript_rows and gene_rows, the collector looks for those literal keys in column one of this sample table and reads column two, then tries 04_reports/flow_summary.tsv when the result is a dot. If a sample ID is transcript_rows or gene_rows, its layout text can therefore appear as a row count. Compare the sample rows with the flow summary. The mapping summary records none, tx2gene or cluster, and the matrix files retain their upstream feature identifiers. Representative copy: 03_results/collected_tables/denovo_expression.mapping_summary.mapping_summary.tsv.",
        "kind": "file",
        "quantity": "zero-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L807-L825",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L239-L256",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L1437-L1444",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L1523-L1530",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2238-L2242"
        ],
        "when": {
          "op": "any",
          "args": [
            {
              "op": "defined",
              "ref": {
                "input": "denovo_expression_out"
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
        "key": "denovo-annotation-files",
        "label": "De novo annotation report files",
        "doc": "Check annotation_summary.tsv, transcript_stats.tsv, the input inventory and recognized files under 03_results/annotation/ and 03_results/gene_sets/. The overview takes annotated_transcript_count and gene_set_count from the summary. Two separate nonempty files, denovo_go.gmt and denovo_background.tsv, enable the readiness notice. A summary count alone cannot establish that the pair was supplied. A representative copy is 03_results/collected_tables/denovo_annotation.summary.annotation_summary.tsv.",
        "kind": "file",
        "quantity": "zero-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L827-L838"
        ],
        "when": {
          "op": "any",
          "args": [
            {
              "op": "defined",
              "ref": {
                "input": "denovo_annotation_out"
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
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2480-L2536",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L62-L72",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2575-L2593"
        ]
      },
      {
        "key": "replacement",
        "label": "Check the scope of a forced rerun",
        "doc": "The standard root is checked first. A forced rerun in an existing dedicated directory removes 00_inputs, 01_logs, 02_intermediate, 03_results, 04_reports and run.manifest.json before the individual module roots are verified. Keep the original archive and all input runs outside the output. A failed run can leave partial replacement files.",
        "kind": "side-effect",
        "quantity": "unknown",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2362-L2404",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2360-L2380",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2397-L2416"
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
        "key": "archived-delivery",
        "label": "Check the reconstructed source directories",
        "doc": "An archived standard root needs nonempty 04_reports/collected_files.tsv and the 03_results/collected_tables directory to activate package recovery. For a supported module/role, the collector takes the first nonempty <module>.<role>.* match in that directory. Recovered files appear under 02_intermediate/standard_report_package. Only recognized nonempty module summaries activate missing module roots. Explicit or already discovered roots take priority. Archived plots come from 03_results/collected_plots and HTML pages from 04_reports/html_reports.tsv, preferring the relative path and then an available recorded local path. The old inventory marker is not a list of all files copied. Check the new inventory and the actual source table for each measurement. A complete archive can retain a figure that no longer appears in its named section. After a direct DE input supplies 03_results/plots/pca_plot.png and pca_plot.pdf, its delivery names the copies de.pca_plot.pca_plot.png and de.pca_plot.pca_plot.pdf. Re-rendering that delivery derives the role pca_plot.pca_plot. If the named PCA card is absent, find the PNG/PDF paths in the new 04_reports/plot_gallery.tsv. Its png_data_uri column also contains the collected PNG bytes when present.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L503-L532",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L570-L612",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L648-L697",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2362-L2395",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2439-L2445",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L377-L413",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L656-L676",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L760-L771",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L1196-L1207",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2256-L2260",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L169-L179",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L840-L868",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L1285-L1299"
        ]
      },
      {
        "key": "embedded-files",
        "label": "Open or recover an embedded item",
        "doc": "The main HTML stores table bytes and child HTML under taffish-embedded-tables and taffish-embedded-html-reports. With JavaScript and a permitted new tab, Open table displays the collected text and Open report displays the decoded child page. The table link defaults to about:blank if no child opens. Read its local copy via collected_files.tsv. The report link retains the ordinary copied-page href. Inspect embedded_html_reports.tsv for embedded versus linked_only and source versus embedded byte counts. Re-rendering an earlier delivery that already includes report.interpretation can list this ID twice as a fresh guide is generated. Check the current guide and its fallback copy. Table and guide contents can travel inside the main file. Displayed gallery thumbnails carry PNG data directly. Clicking through to a PNG or PDF still uses its relative file in the complete delivery.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L1321-L1423",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2035-L2093",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L2522-L2534",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L169-L179",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L840-L868",
          "https://github.com/taffish/rnaseq-report-flow/blob/3bbbb1b21ab5535c410d39521b587f536bb4d73e/src/main.taf#L1285-L1299"
        ]
      }
    ],
    "coverage": {
      "rules": "partial",
      "scenarios": "complete",
      "results": "partial",
      "bindings": "partial",
      "basis": "Six tasks cover direct inputs, a completed standard root and re-rendering an archived delivery. The two standard-root tasks share the same native argument. CWL Directory values cannot determine which files exist, how an archived summary was produced or whether every child asset can travel alone."
    }
  }
}
