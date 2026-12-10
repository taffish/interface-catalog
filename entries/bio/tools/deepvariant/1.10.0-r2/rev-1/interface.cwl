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
  "taffish:entryBasis": "The tagged CPU package lists fourteen DeepVariant executables. Its main driver accepts either the default option form or its explicit executable name. The published package also has its own help, version and compile queries. The inventory comes from the indexed linux/amd64 release. It includes only DeepVariant executables, including its specialist training, model conversion and shared-memory programs.",
  "taffish:app": {
    "repository": "https://github.com/taffish/deepvariant",
    "name": "deepvariant",
    "version": "1.10.0-r2",
    "command": "taf-deepvariant"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a DeepVariant task",
      "doc": "Read the package manual and choose a whole-run plan, a variant call, an individual stage, or an inspection task.",
      "baseCommand": [
        "taf-deepvariant",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the selected report on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Diagnostic log",
          "type": "File",
          "doc": "Inspect stderr for errors in the local launcher.",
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
          "role": "data",
          "doc": "Read the selected report on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr for errors in the local launcher."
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
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/host-03/help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The original tagged launcher printed this host-side query. No container ran."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/host-03/help/stdout"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#package-version",
            "#compile-preview",
            "#release-version",
            "#plan-call",
            "#call-vcf",
            "#call-gvcf",
            "#call-reports",
            "#make-examples",
            "#make-labeled-examples",
            "#candidate-sweep",
            "#somatic-tumor",
            "#somatic-paired",
            "#multisample-examples",
            "#score-examples",
            "#postprocess-vcf",
            "#postprocess-gvcf",
            "#vcf-statistics",
            "#runtime-report",
            "#labels-to-vcf",
            "#unlabeled-to-vcf",
            "#view-pileups",
            "#oracle-plan",
            "#oracle-vcf",
            "#train-model",
            "#export-model",
            "#streaming-help",
            "#streaming-call"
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
            "label": "Choose a DeepVariant task",
            "doc": "Read the package manual and choose a whole-run plan, a variant call, an individual stage, or an inspection task.",
            "kind": "navigation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the package manual and choose a whole-run plan, a variant call, an individual stage, or an inspection task.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/host-03/help/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the selected report on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/host-03/help/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr for errors in the local launcher.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/host-03/help/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/source/package/docs/help.md"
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
      "label": "Identify the TAFFISH package",
      "doc": "Read the full wrapping version, including the packaging revision.",
      "baseCommand": [
        "taf-deepvariant",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the selected report on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Diagnostic log",
          "type": "File",
          "doc": "Inspect stderr for errors in the local launcher.",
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
          "role": "data",
          "doc": "Read the selected report on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr for errors in the local launcher."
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
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/host-03/version/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The original tagged launcher printed this host-side query. No container ran."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/host-03/version/stdout"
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
            "label": "Identify the TAFFISH package",
            "doc": "Read the full wrapping version, including the packaging revision.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the full wrapping version, including the packaging revision.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/host-03/version/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the selected report on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/host-03/version/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr for errors in the local launcher.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/host-03/version/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/source/package/docs/help.md"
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
      "id": "#compile-preview",
      "class": "CommandLineTool",
      "label": "Inspect the generated launch command",
      "doc": "Preview the default executable and the requested linux/amd64 platform without invoking the variant caller.",
      "baseCommand": [
        "taf-deepvariant",
        "--compile"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the selected report on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Diagnostic log",
          "type": "File",
          "doc": "Inspect stderr for errors in the local launcher.",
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
          "role": "data",
          "doc": "Read the selected report on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr for errors in the local launcher."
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
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/host-03/compile/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The original tagged launcher printed this host-side query. No container ran."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/host-03/compile/stdout"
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
            "label": "Inspect the generated launch command",
            "doc": "Preview the default executable and the requested linux/amd64 platform without invoking the variant caller.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Preview the default executable and the requested linux/amd64 platform without invoking the variant caller.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/host-03/compile/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the selected report on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/host-03/compile/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr for errors in the local launcher.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/host-03/compile/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/source/package/docs/help.md"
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
      "id": "#release-version",
      "class": "CommandLineTool",
      "label": "Identify the upstream caller",
      "doc": "Ask the default container executable for its DeepVariant version.",
      "baseCommand": [
        "taf-deepvariant",
        "--",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the upstream DeepVariant version line.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Diagnostic log",
          "type": "File",
          "doc": "Inspect launcher diagnostics if the CPU image cannot start.",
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
          "doc": "Read the upstream DeepVariant version line."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect launcher diagnostics if the CPU image cannot start."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "Other release options outside this task: --call_variants_extra_args, --customized_model, --customized_model_json, --customized_small_model, --disable_small_model, --dry_run, --emit_vcf_by_small_model_gq_values, --haploid_contigs, --intermediate_results_dir, --logging_dir, --make_examples_extra_args, --model_type, --num_shards, --output_gvcf, --output_vcf, --par_regions_bed, --phase_vcf, --postprocess_cpus, --postprocess_variants_extra_args, --reads, --ref, --regions, --report_title, --runtime_report, --sample_name, --use_hp_information, --vcf_stats_report."
        ],
        "missingOutputs": [],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_deepvariant-full/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The recorded synthetic job or native query reached the fixed CPU executable. Read the receipt for its exact scope and native exit."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/jobs-03/release-version--read--minimal/result.json"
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
            "label": "Read the upstream version",
            "doc": "The default executable prints the DeepVariant release number.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The default executable prints the DeepVariant release number.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_deepvariant-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/run_deepvariant.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/default-version/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the upstream DeepVariant version line.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_deepvariant-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/run_deepvariant.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/default-version/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect launcher diagnostics if the CPU image cannot start.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_deepvariant-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/run_deepvariant.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/default-version/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#plan-call",
      "class": "CommandLineTool",
      "label": "Preview the stages of a germline call",
      "doc": "Read the planned commands for make_examples, call_variants and postprocess_variants. The driver selects or creates its intermediate directory before printing the plan. It does not execute the stages.",
      "baseCommand": [
        "taf-deepvariant",
        "run_deepvariant",
        "--dry_run=true"
      ],
      "inputs": [
        {
          "id": "model",
          "label": "Sequencing assay preset",
          "type": {
            "type": "enum",
            "symbols": [
              "WGS",
              "WES",
              "PACBIO",
              "ONT_R104",
              "HYBRID_PACBIO_ILLUMINA",
              "MASSEQ",
              "RNASEQ"
            ]
          },
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--model_type"
          },
          "doc": "Purpose: Choose the technology settings used to construct examples for this sample.\nValue: WGS and WES select short-read genome and exome presets. PACBIO and ONT_R104 select the corresponding long-read presets. HYBRID_PACBIO_ILLUMINA selects hybrid reads. MASSEQ selects the MAS-Seq preset. RNASEQ selects the RNA-seq preset.\nIf omitted: Supply one of the driver's presets.\nConditions: Select a preset matching the input assay. The end-to-end fixture exercises WGS on the packaged CPU runtime.\nExample: Use WGS for the example short-read data.",
          "taffish:cli": {
            "origin": "local",
            "long": "--model_type"
          }
        },
        {
          "id": "reference",
          "label": "Indexed reference FASTA",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--ref",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Set the reference sequence and coordinate system used to interpret sample records.\nValue: One uncompressed FASTA with an adjacent .fai index for this form.\nIf omitted: Supply the reference used to align the sample.\nConditions: Contig names, lengths and bases must agree with the alignment and any truth or interval inputs. CRAM decoding can require these same bases.\nExample: Use reference.fa with reference.fa.fai.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ref"
          },
          "secondaryFiles": [
            {
              "pattern": ".fai",
              "required": true
            }
          ]
        },
        {
          "id": "reads",
          "label": "Indexed aligned reads",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 15,
            "prefix": "--reads",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the coordinate-sorted alignment for this sample.\nValue: One BAM or CRAM with its matching BAI, CSI or CRAI index, as appropriate.\nIf omitted: Supply the alignment for this use.\nConditions: Provide the matching reference FASTA and recognizable sample read groups. The runner must stage the actual index alongside its primary file.\nExample: Use reads.bam with reads.bam.bai, or reads.cram with reads.cram.crai.",
          "taffish:cli": {
            "origin": "local",
            "long": "--reads"
          },
          "secondaryFiles": [
            {
              "pattern": ".bai",
              "required": false
            },
            {
              "pattern": "^.bai",
              "required": false
            },
            {
              "pattern": ".csi",
              "required": false
            },
            {
              "pattern": "^.csi",
              "required": false
            },
            {
              "pattern": ".crai",
              "required": false
            },
            {
              "pattern": "^.crai",
              "required": false
            }
          ]
        },
        {
          "id": "output",
          "label": "Planned variant VCF",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 20,
            "prefix": "--output_vcf",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Put this destination into the printed postprocessing command. The preview writes no variant records.\nValue: A VCF filename. Use the .vcf.gz suffix for BGZF compression and the associated index.\nIf omitted: Supply a destination for this task.\nConditions: Choose a writable relative path inside the job. Existing files at that destination may be replaced.\nExample: Use calls.vcf.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output_vcf"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "gvcf",
          "label": "Planned reference-confidence gVCF",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 25,
            "prefix": "--output_gvcf",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Put this destination into the printed postprocessing command. The preview writes no variant records.\nValue: A VCF filename. Use the .vcf.gz suffix for BGZF compression and the associated index.\nIf omitted: The optional product is omitted.\nConditions: Choose a writable relative path inside the job. Existing files at that destination may be replaced.\nExample: Use calls.g.vcf.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output_gvcf"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "region",
          "label": "Reference interval",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--regions",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Limit processing to specified parts of the reference.\nValue: A contig or a one-based inclusive interval. The native option also accepts space-separated intervals or accessible BED/BEDPE paths.\nIf omitted: The program uses its ordinary set of eligible contigs.\nConditions: Use contig names present in the FASTA and alignments. BED coordinates use a zero-based start and an exclusive end. Textual paths must already be visible to the wrapper.\nExample: Use chr20:1951-2200 for the 250-base test interval.",
          "taffish:cli": {
            "origin": "local",
            "long": "--regions"
          }
        },
        {
          "id": "shards",
          "label": "Parallel example shards",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 35,
            "prefix": "--num_shards"
          },
          "doc": "Purpose: Split example generation into this many numbered tasks.\nValue: A positive integer shard count.\nIf omitted: The driver uses one shard.\nConditions: Increasing the count creates more intermediate files and concurrent processes. Allocate the matching resources.\nExample: Use 1 for a single shard.",
          "taffish:cli": {
            "origin": "local",
            "long": "--num_shards"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the stage commands and their progress messages on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Diagnostic log",
          "type": "File",
          "doc": "Inspect launcher and driver diagnostics for input or model failures.",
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
          "doc": "Read the stage commands and their progress messages on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect launcher and driver diagnostics for input or model failures."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "This task uses the packaged assay preset and a single indexed alignment. Custom checkpoints, stage overrides and advanced phasing controls are available from the native driver.",
          "Other release options outside this task: --call_variants_extra_args, --customized_model, --customized_model_json, --customized_small_model, --disable_small_model, --emit_vcf_by_small_model_gq_values, --haploid_contigs, --intermediate_results_dir, --logging_dir, --make_examples_extra_args, --par_regions_bed, --phase_vcf, --postprocess_cpus, --postprocess_variants_extra_args, --report_title, --runtime_report, --sample_name, --use_hp_information, --vcf_stats_report, --version."
        ],
        "missingOutputs": [],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_deepvariant-full/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The recorded synthetic job or native query reached the fixed CPU executable. Read the receipt for its exact scope and native exit."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/jobs-03/plan-call--plan--minimal/result.json"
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
                "input": "model"
              },
              {
                "input": "reference"
              },
              {
                "input": "reads"
              },
              {
                "input": "output"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "region"
              },
              {
                "input": "shards"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "output-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "output"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_deepvariant-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/run_deepvariant.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_deepvariant.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/call-audit-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "gvcf-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "gvcf"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_deepvariant-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/run_deepvariant.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_deepvariant.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/call-audit-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/source/package/docs/help.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "gvcf"
              }
            }
          },
          {
            "key": "distinct-output-gvcf",
            "severity": "error",
            "assert": {
              "op": "different",
              "refs": [
                {
                  "input": "output"
                },
                {
                  "input": "gvcf"
                }
              ]
            },
            "doc": "Choose different paths for these two products.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_deepvariant-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/run_deepvariant.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_deepvariant.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/call-audit-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/source/package/docs/help.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "gvcf"
              }
            }
          },
          {
            "key": "positive-shards",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "shards"
              },
              "value": 1
            },
            "doc": "Use at least one shard.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_deepvariant-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/run_deepvariant.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_deepvariant.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/call-audit-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/source/package/docs/help.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "shards"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "plan",
            "label": "Preview the stages of a germline call",
            "doc": "Read the planned commands for make_examples, call_variants and postprocess_variants. The driver selects or creates its intermediate directory before printing the plan. It does not execute the stages.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "model"
              },
              {
                "input": "reference"
              },
              {
                "input": "reads"
              },
              {
                "input": "output"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "region"
              },
              {
                "input": "shards"
              }
            ],
            "common": [
              {
                "input": "model"
              },
              {
                "input": "reference"
              },
              {
                "input": "reads"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the planned commands for make_examples, call_variants and postprocess_variants. The driver selects or creates its intermediate directory before printing the plan. It does not execute the stages.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": "WGS"
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "calls.vcf.gz"
                  }
                ]
              },
              {
                "key": "with-gvcf",
                "doc": "Inspect the two destination names in a one-shard plan.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": "WGS"
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "calls.vcf.gz"
                  },
                  {
                    "ref": {
                      "input": "gvcf"
                    },
                    "value": "calls.g.vcf.gz"
                  },
                  {
                    "ref": {
                      "input": "shards"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "region"
                    },
                    "value": "chr20:1951-2200"
                  }
                ]
              },
              {
                "key": "cram",
                "doc": "Preview an indexed CRAM and its matching reference.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": "WGS"
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.cram"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "calls.vcf.gz"
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "working_directory"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_deepvariant-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/run_deepvariant.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_deepvariant.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/call-audit-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the stage commands and their progress messages on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_deepvariant-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/run_deepvariant.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_deepvariant.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/call-audit-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect launcher and driver diagnostics for input or model failures.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_deepvariant-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/run_deepvariant.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_deepvariant.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/call-audit-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "working_directory",
            "label": "Intermediate directory",
            "doc": "The driver selects or creates an intermediate directory before running or previewing the stages. The temporary default can disappear when the container exits.",
            "kind": "side-effect",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_deepvariant.py"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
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
      "id": "#call-vcf",
      "class": "CommandLineTool",
      "label": "Call single-sample germline variants",
      "doc": "Run candidate generation, model inference and postprocessing against one reference and one alignment. Inspect the variant-only VCF for called sites.",
      "baseCommand": [
        "taf-deepvariant",
        "run_deepvariant"
      ],
      "inputs": [
        {
          "id": "model",
          "label": "Sequencing assay preset",
          "type": {
            "type": "enum",
            "symbols": [
              "WGS",
              "WES",
              "PACBIO",
              "ONT_R104",
              "HYBRID_PACBIO_ILLUMINA",
              "MASSEQ",
              "RNASEQ"
            ]
          },
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--model_type"
          },
          "doc": "Purpose: Choose the technology settings used to construct examples for this sample.\nValue: WGS and WES select short-read genome and exome presets. PACBIO and ONT_R104 select the corresponding long-read presets. HYBRID_PACBIO_ILLUMINA selects hybrid reads. MASSEQ selects the MAS-Seq preset. RNASEQ selects the RNA-seq preset.\nIf omitted: Supply one of the driver's presets.\nConditions: Select a preset matching the input assay. The end-to-end fixture exercises WGS on the packaged CPU runtime.\nExample: Use WGS for the example short-read data.",
          "taffish:cli": {
            "origin": "local",
            "long": "--model_type"
          }
        },
        {
          "id": "reference",
          "label": "Indexed reference FASTA",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--ref",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Set the reference sequence and coordinate system used to interpret sample records.\nValue: One uncompressed FASTA with an adjacent .fai index for this form.\nIf omitted: Supply the reference used to align the sample.\nConditions: Contig names, lengths and bases must agree with the alignment and any truth or interval inputs. CRAM decoding can require these same bases.\nExample: Use reference.fa with reference.fa.fai.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ref"
          },
          "secondaryFiles": [
            {
              "pattern": ".fai",
              "required": true
            }
          ]
        },
        {
          "id": "reads",
          "label": "Indexed aligned reads",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 15,
            "prefix": "--reads",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the coordinate-sorted alignment for this sample.\nValue: One BAM or CRAM with its matching BAI, CSI or CRAI index, as appropriate.\nIf omitted: Supply the alignment for this use.\nConditions: Provide the matching reference FASTA and recognizable sample read groups. The runner must stage the actual index alongside its primary file.\nExample: Use reads.bam with reads.bam.bai, or reads.cram with reads.cram.crai.",
          "taffish:cli": {
            "origin": "local",
            "long": "--reads"
          },
          "secondaryFiles": [
            {
              "pattern": ".bai",
              "required": false
            },
            {
              "pattern": "^.bai",
              "required": false
            },
            {
              "pattern": ".csi",
              "required": false
            },
            {
              "pattern": "^.csi",
              "required": false
            },
            {
              "pattern": ".crai",
              "required": false
            },
            {
              "pattern": "^.crai",
              "required": false
            }
          ]
        },
        {
          "id": "output",
          "label": "variant VCF",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 20,
            "prefix": "--output_vcf",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write one row per reported variant site and a genotype column for the sample.\nValue: A VCF filename. Use the .vcf.gz suffix for BGZF compression and the associated index.\nIf omitted: Supply a destination for this task.\nConditions: Choose a writable relative path inside the job. Existing files at that destination may be replaced.\nExample: Use calls.vcf.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output_vcf"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "region",
          "label": "Reference interval",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--regions",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Limit processing to specified parts of the reference.\nValue: A contig or a one-based inclusive interval. The native option also accepts space-separated intervals or accessible BED/BEDPE paths.\nIf omitted: The program uses its ordinary set of eligible contigs.\nConditions: Use contig names present in the FASTA and alignments. BED coordinates use a zero-based start and an exclusive end. Textual paths must already be visible to the wrapper.\nExample: Use chr20:1951-2200 for the 250-base test interval.",
          "taffish:cli": {
            "origin": "local",
            "long": "--regions"
          }
        },
        {
          "id": "shards",
          "label": "Parallel example shards",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--num_shards"
          },
          "doc": "Purpose: Split example generation into this many numbered tasks.\nValue: A positive integer shard count.\nIf omitted: The driver uses one shard.\nConditions: Increasing the count creates more intermediate files and concurrent processes. Allocate the matching resources.\nExample: Use 1 for a single shard.",
          "taffish:cli": {
            "origin": "local",
            "long": "--num_shards"
          }
        },
        {
          "id": "sample",
          "label": "Sample name for output",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 35,
            "prefix": "--sample_name",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the sample identifier carried by the records or the resulting VCF.\nValue: A single sample name.\nIf omitted: DeepVariant infers the name from the read-group metadata when available.\nConditions: Use an identifier suitable for a VCF sample column and consistent with the sample being processed.\nExample: Use fixture for the synthetic read group.",
          "taffish:cli": {
            "origin": "local",
            "long": "--sample_name"
          }
        },
        {
          "id": "cpus",
          "label": "Postprocessing CPUs",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "--postprocess_cpus"
          },
          "doc": "Purpose: Control the parallelism of the final conversion to a VCF.\nValue: A nonnegative integer. Zero disables multiprocessing in postprocessing.\nIf omitted: The driver uses the shard count, except WES uses zero.\nConditions: This setting affects the final stage. Keep the requested CPUs within the job allocation.\nExample: Use 0 to process this interval without multiprocessing.",
          "taffish:cli": {
            "origin": "local",
            "long": "--postprocess_cpus"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the stage commands and their progress messages on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Diagnostic log",
          "type": "File",
          "doc": "Inspect launcher and driver diagnostics for input or model failures.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "variants",
          "type": "File",
          "label": "Variant VCF",
          "doc": "Read the sample column using each row's FORMAT keys. In the test fixture the heterozygous SNP has GT 0/1 and depth 48.",
          "outputBinding": {
            "glob": "$(inputs.output)"
          },
          "secondaryFiles": [
            {
              "pattern": ".tbi",
              "required": false
            },
            {
              "pattern": ".csi",
              "required": false
            }
          ]
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "All named tasks here take named files, directories or no data. Leave stdin unused."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Read the stage commands and their progress messages on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect launcher and driver diagnostics for input or model failures."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "This task uses the packaged assay preset and a single indexed alignment. Custom checkpoints, stage overrides and advanced phasing controls are available from the native driver.",
          "Other release options outside this task: --call_variants_extra_args, --customized_model, --customized_model_json, --customized_small_model, --disable_small_model, --dry_run, --emit_vcf_by_small_model_gq_values, --haploid_contigs, --intermediate_results_dir, --logging_dir, --make_examples_extra_args, --output_gvcf, --par_regions_bed, --phase_vcf, --postprocess_variants_extra_args, --report_title, --runtime_report, --use_hp_information, --vcf_stats_report, --version."
        ],
        "missingOutputs": [
          "By default the driver creates an intermediate directory in the container's temporary storage. Select the report-and-intermediates task to keep it in the job."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_deepvariant-full/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The recorded synthetic job or native query reached the fixed CPU executable. Read the receipt for its exact scope and native exit."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/jobs-03/call-vcf--call--minimal/result.json"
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
                "input": "model"
              },
              {
                "input": "reference"
              },
              {
                "input": "reads"
              },
              {
                "input": "output"
              },
              {
                "input": "region"
              },
              {
                "input": "shards"
              },
              {
                "input": "sample"
              },
              {
                "input": "cpus"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "output-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "output"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_deepvariant-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/run_deepvariant.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_deepvariant.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/call-audit-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "positive-shards",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "shards"
              },
              "value": 1
            },
            "doc": "Use at least one shard.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_deepvariant-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/run_deepvariant.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_deepvariant.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/call-audit-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/source/package/docs/help.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "shards"
              }
            }
          },
          {
            "key": "nonnegative-cpus",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "cpus"
              },
              "value": 0
            },
            "doc": "Use zero or a positive CPU count.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_deepvariant-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/run_deepvariant.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_deepvariant.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/call-audit-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/source/package/docs/help.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "cpus"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "call",
            "label": "Call single-sample germline variants",
            "doc": "Run candidate generation, model inference and postprocessing against one reference and one alignment. Inspect the variant-only VCF for called sites.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "model"
              },
              {
                "input": "reference"
              },
              {
                "input": "reads"
              },
              {
                "input": "output"
              },
              {
                "input": "region"
              },
              {
                "input": "shards"
              },
              {
                "input": "sample"
              },
              {
                "input": "cpus"
              }
            ],
            "common": [
              {
                "input": "model"
              },
              {
                "input": "reference"
              },
              {
                "input": "reads"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Run candidate generation, model inference and postprocessing against one reference and one alignment. Inspect the variant-only VCF for called sites.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": "WGS"
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "calls.vcf.gz"
                  }
                ]
              },
              {
                "key": "targeted-cram",
                "doc": "Use an indexed CRAM for the named interval and examine the sample column in the returned variant file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": "WGS"
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.cram"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "calls.vcf.gz"
                  },
                  {
                    "ref": {
                      "input": "region"
                    },
                    "value": "chr20:1951-2200"
                  },
                  {
                    "ref": {
                      "input": "shards"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "sample"
                    },
                    "value": "fixture"
                  },
                  {
                    "ref": {
                      "input": "cpus"
                    },
                    "value": 0
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "variants",
              "working_directory"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_deepvariant-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/run_deepvariant.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_deepvariant.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/call-audit-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the stage commands and their progress messages on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_deepvariant-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/run_deepvariant.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_deepvariant.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/call-audit-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect launcher and driver diagnostics for input or model failures.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_deepvariant-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/run_deepvariant.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_deepvariant.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/call-audit-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "variants",
            "label": "Variant VCF",
            "doc": "Read the sample column using each row's FORMAT keys. In the test fixture the heterozygous SNP has GT 0/1 and depth 48.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_deepvariant-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/run_deepvariant.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_deepvariant.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/call-audit-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "working_directory",
            "label": "Intermediate directory",
            "doc": "The driver selects or creates an intermediate directory before running or previewing the stages. The temporary default can disappear when the container exits.",
            "kind": "side-effect",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_deepvariant.py"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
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
      "id": "#call-gvcf",
      "class": "CommandLineTool",
      "label": "Call variants and report reference confidence",
      "doc": "Run the germline caller with its nonvariant intermediate and collect both the variant-only VCF and a gVCF covering the selected region.",
      "baseCommand": [
        "taf-deepvariant",
        "run_deepvariant"
      ],
      "inputs": [
        {
          "id": "model",
          "label": "Sequencing assay preset",
          "type": {
            "type": "enum",
            "symbols": [
              "WGS",
              "WES",
              "PACBIO",
              "ONT_R104",
              "HYBRID_PACBIO_ILLUMINA",
              "MASSEQ",
              "RNASEQ"
            ]
          },
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--model_type"
          },
          "doc": "Purpose: Choose the technology settings used to construct examples for this sample.\nValue: WGS and WES select short-read genome and exome presets. PACBIO and ONT_R104 select the corresponding long-read presets. HYBRID_PACBIO_ILLUMINA selects hybrid reads. MASSEQ selects the MAS-Seq preset. RNASEQ selects the RNA-seq preset.\nIf omitted: Supply one of the driver's presets.\nConditions: Select a preset matching the input assay. The end-to-end fixture exercises WGS on the packaged CPU runtime.\nExample: Use WGS for the example short-read data.",
          "taffish:cli": {
            "origin": "local",
            "long": "--model_type"
          }
        },
        {
          "id": "reference",
          "label": "Indexed reference FASTA",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--ref",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Set the reference sequence and coordinate system used to interpret sample records.\nValue: One uncompressed FASTA with an adjacent .fai index for this form.\nIf omitted: Supply the reference used to align the sample.\nConditions: Contig names, lengths and bases must agree with the alignment and any truth or interval inputs. CRAM decoding can require these same bases.\nExample: Use reference.fa with reference.fa.fai.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ref"
          },
          "secondaryFiles": [
            {
              "pattern": ".fai",
              "required": true
            }
          ]
        },
        {
          "id": "reads",
          "label": "Indexed aligned reads",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 15,
            "prefix": "--reads",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the coordinate-sorted alignment for this sample.\nValue: One BAM or CRAM with its matching BAI, CSI or CRAI index, as appropriate.\nIf omitted: Supply the alignment for this use.\nConditions: Provide the matching reference FASTA and recognizable sample read groups. The runner must stage the actual index alongside its primary file.\nExample: Use reads.bam with reads.bam.bai, or reads.cram with reads.cram.crai.",
          "taffish:cli": {
            "origin": "local",
            "long": "--reads"
          },
          "secondaryFiles": [
            {
              "pattern": ".bai",
              "required": false
            },
            {
              "pattern": "^.bai",
              "required": false
            },
            {
              "pattern": ".csi",
              "required": false
            },
            {
              "pattern": "^.csi",
              "required": false
            },
            {
              "pattern": ".crai",
              "required": false
            },
            {
              "pattern": "^.crai",
              "required": false
            }
          ]
        },
        {
          "id": "output",
          "label": "variant VCF",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 20,
            "prefix": "--output_vcf",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write one row per reported variant site and a genotype column for the sample.\nValue: A VCF filename. Use the .vcf.gz suffix for BGZF compression and the associated index.\nIf omitted: Supply a destination for this task.\nConditions: Choose a writable relative path inside the job. Existing files at that destination may be replaced.\nExample: Use calls.vcf.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output_vcf"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "gvcf",
          "label": "reference-confidence gVCF",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 25,
            "prefix": "--output_gvcf",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Include nonvariant reference blocks alongside variant sites.\nValue: A VCF filename. Use the .vcf.gz suffix for BGZF compression and the associated index.\nIf omitted: Supply a destination for this task.\nConditions: Choose a writable relative path inside the job. Existing files at that destination may be replaced.\nExample: Use calls.g.vcf.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output_gvcf"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "region",
          "label": "Reference interval",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--regions",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Limit processing to specified parts of the reference.\nValue: A contig or a one-based inclusive interval. The native option also accepts space-separated intervals or accessible BED/BEDPE paths.\nIf omitted: The program uses its ordinary set of eligible contigs.\nConditions: Use contig names present in the FASTA and alignments. BED coordinates use a zero-based start and an exclusive end. Textual paths must already be visible to the wrapper.\nExample: Use chr20:1951-2200 for the 250-base test interval.",
          "taffish:cli": {
            "origin": "local",
            "long": "--regions"
          }
        },
        {
          "id": "shards",
          "label": "Parallel example shards",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 35,
            "prefix": "--num_shards"
          },
          "doc": "Purpose: Split example generation into this many numbered tasks.\nValue: A positive integer shard count.\nIf omitted: The driver uses one shard.\nConditions: Increasing the count creates more intermediate files and concurrent processes. Allocate the matching resources.\nExample: Use 1 for a single shard.",
          "taffish:cli": {
            "origin": "local",
            "long": "--num_shards"
          }
        },
        {
          "id": "sample",
          "label": "Sample name for output",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "--sample_name",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the sample identifier carried by the records or the resulting VCF.\nValue: A single sample name.\nIf omitted: DeepVariant infers the name from the read-group metadata when available.\nConditions: Use an identifier suitable for a VCF sample column and consistent with the sample being processed.\nExample: Use fixture for the synthetic read group.",
          "taffish:cli": {
            "origin": "local",
            "long": "--sample_name"
          }
        },
        {
          "id": "cpus",
          "label": "Postprocessing CPUs",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 45,
            "prefix": "--postprocess_cpus"
          },
          "doc": "Purpose: Control the parallelism of the final conversion to a VCF.\nValue: A nonnegative integer. Zero disables multiprocessing in postprocessing.\nIf omitted: The driver uses the shard count, except WES uses zero.\nConditions: This setting affects the final stage. Keep the requested CPUs within the job allocation.\nExample: Use 0 to process this interval without multiprocessing.",
          "taffish:cli": {
            "origin": "local",
            "long": "--postprocess_cpus"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the stage commands and their progress messages on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Diagnostic log",
          "type": "File",
          "doc": "Inspect launcher and driver diagnostics for input or model failures.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "variants",
          "type": "File",
          "label": "Variant VCF",
          "doc": "Read the sample column using each row's FORMAT keys. In the test fixture the heterozygous SNP has GT 0/1 and depth 48.",
          "outputBinding": {
            "glob": "$(inputs.output)"
          },
          "secondaryFiles": [
            {
              "pattern": ".tbi",
              "required": false
            },
            {
              "pattern": ".csi",
              "required": false
            }
          ]
        },
        {
          "id": "reference_confidence",
          "type": "File",
          "label": "Reference-confidence gVCF",
          "doc": "Read alleles and genotypes at variant sites and INFO/END on reference blocks.",
          "outputBinding": {
            "glob": "$(inputs.gvcf)"
          },
          "secondaryFiles": [
            {
              "pattern": ".tbi",
              "required": false
            },
            {
              "pattern": ".csi",
              "required": false
            }
          ]
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "All named tasks here take named files, directories or no data. Leave stdin unused."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Read the stage commands and their progress messages on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect launcher and driver diagnostics for input or model failures."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "This task uses the packaged assay preset and a single indexed alignment. Custom checkpoints, stage overrides and advanced phasing controls are available from the native driver.",
          "Other release options outside this task: --call_variants_extra_args, --customized_model, --customized_model_json, --customized_small_model, --disable_small_model, --dry_run, --emit_vcf_by_small_model_gq_values, --haploid_contigs, --intermediate_results_dir, --logging_dir, --make_examples_extra_args, --par_regions_bed, --phase_vcf, --postprocess_variants_extra_args, --report_title, --runtime_report, --use_hp_information, --vcf_stats_report, --version."
        ],
        "missingOutputs": [
          "By default the driver creates an intermediate directory in the container's temporary storage. Select the report-and-intermediates task to keep it in the job."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_deepvariant-full/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The recorded synthetic job or native query reached the fixed CPU executable. Read the receipt for its exact scope and native exit."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/jobs-03/call-gvcf--call--minimal/result.json"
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
                "input": "model"
              },
              {
                "input": "reference"
              },
              {
                "input": "reads"
              },
              {
                "input": "output"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "region"
              },
              {
                "input": "shards"
              },
              {
                "input": "sample"
              },
              {
                "input": "cpus"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "output-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "output"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_deepvariant-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/run_deepvariant.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_deepvariant.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/call-audit-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "gvcf-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "gvcf"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_deepvariant-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/run_deepvariant.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_deepvariant.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/call-audit-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "distinct-output-gvcf",
            "severity": "error",
            "assert": {
              "op": "different",
              "refs": [
                {
                  "input": "output"
                },
                {
                  "input": "gvcf"
                }
              ]
            },
            "doc": "Choose different paths for these two products.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_deepvariant-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/run_deepvariant.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_deepvariant.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/call-audit-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "positive-shards",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "shards"
              },
              "value": 1
            },
            "doc": "Use at least one shard.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_deepvariant-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/run_deepvariant.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_deepvariant.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/call-audit-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/source/package/docs/help.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "shards"
              }
            }
          },
          {
            "key": "nonnegative-cpus",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "cpus"
              },
              "value": 0
            },
            "doc": "Use zero or a positive CPU count.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_deepvariant-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/run_deepvariant.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_deepvariant.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/call-audit-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/source/package/docs/help.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "cpus"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "call",
            "label": "Call variants and report reference confidence",
            "doc": "Run the germline caller with its nonvariant intermediate and collect both the variant-only VCF and a gVCF covering the selected region.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "model"
              },
              {
                "input": "reference"
              },
              {
                "input": "reads"
              },
              {
                "input": "output"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "region"
              },
              {
                "input": "shards"
              },
              {
                "input": "sample"
              },
              {
                "input": "cpus"
              }
            ],
            "common": [
              {
                "input": "model"
              },
              {
                "input": "reference"
              },
              {
                "input": "reads"
              },
              {
                "input": "output"
              },
              {
                "input": "gvcf"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Run the germline caller with its nonvariant intermediate and collect both the variant-only VCF and a gVCF covering the selected region.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": "WGS"
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "calls.vcf.gz"
                  },
                  {
                    "ref": {
                      "input": "gvcf"
                    },
                    "value": "calls.g.vcf.gz"
                  }
                ]
              },
              {
                "key": "targeted-cram",
                "doc": "Use an indexed CRAM for the named interval and examine the sample column in the returned variant file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": "WGS"
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.cram"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "calls.vcf.gz"
                  },
                  {
                    "ref": {
                      "input": "gvcf"
                    },
                    "value": "calls.g.vcf.gz"
                  },
                  {
                    "ref": {
                      "input": "region"
                    },
                    "value": "chr20:1951-2200"
                  },
                  {
                    "ref": {
                      "input": "shards"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "sample"
                    },
                    "value": "fixture"
                  },
                  {
                    "ref": {
                      "input": "cpus"
                    },
                    "value": 0
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "variants",
              "reference_confidence",
              "working_directory"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_deepvariant-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/run_deepvariant.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_deepvariant.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/call-audit-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the stage commands and their progress messages on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_deepvariant-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/run_deepvariant.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_deepvariant.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/call-audit-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect launcher and driver diagnostics for input or model failures.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_deepvariant-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/run_deepvariant.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_deepvariant.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/call-audit-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "variants",
            "label": "Variant VCF",
            "doc": "Read the sample column using each row's FORMAT keys. In the test fixture the heterozygous SNP has GT 0/1 and depth 48.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_deepvariant-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/run_deepvariant.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_deepvariant.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/call-audit-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "reference_confidence",
            "label": "Reference-confidence gVCF",
            "doc": "Read alleles and genotypes at variant sites and INFO/END on reference blocks.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_deepvariant-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/run_deepvariant.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_deepvariant.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/call-audit-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "working_directory",
            "label": "Intermediate directory",
            "doc": "The driver selects or creates an intermediate directory before running or previewing the stages. The temporary default can disappear when the container exits.",
            "kind": "side-effect",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_deepvariant.py"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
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
      "id": "#call-reports",
      "class": "CommandLineTool",
      "label": "Call variants with a gVCF, intermediate files and two reports",
      "doc": "Run a germline call, preserve the stage files under intermediate and stage-logs, and generate reports about variant records and regional processing time. Use a fresh job directory.",
      "baseCommand": [
        "taf-deepvariant",
        "run_deepvariant",
        "--vcf_stats_report=true",
        "--runtime_report=true",
        "--logging_dir=stage-logs",
        "--intermediate_results_dir=intermediate"
      ],
      "inputs": [
        {
          "id": "model",
          "label": "Sequencing assay preset",
          "type": {
            "type": "enum",
            "symbols": [
              "WGS",
              "WES",
              "PACBIO",
              "ONT_R104",
              "HYBRID_PACBIO_ILLUMINA",
              "MASSEQ",
              "RNASEQ"
            ]
          },
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--model_type"
          },
          "doc": "Purpose: Choose the technology settings used to construct examples for this sample.\nValue: WGS and WES select short-read genome and exome presets. PACBIO and ONT_R104 select the corresponding long-read presets. HYBRID_PACBIO_ILLUMINA selects hybrid reads. MASSEQ selects the MAS-Seq preset. RNASEQ selects the RNA-seq preset.\nIf omitted: Supply one of the driver's presets.\nConditions: Select a preset matching the input assay. The end-to-end fixture exercises WGS on the packaged CPU runtime.\nExample: Use WGS for the example short-read data.",
          "taffish:cli": {
            "origin": "local",
            "long": "--model_type"
          }
        },
        {
          "id": "reference",
          "label": "Indexed reference FASTA",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--ref",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Set the reference sequence and coordinate system used to interpret sample records.\nValue: One uncompressed FASTA with an adjacent .fai index for this form.\nIf omitted: Supply the reference used to align the sample.\nConditions: Contig names, lengths and bases must agree with the alignment and any truth or interval inputs. CRAM decoding can require these same bases.\nExample: Use reference.fa with reference.fa.fai.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ref"
          },
          "secondaryFiles": [
            {
              "pattern": ".fai",
              "required": true
            }
          ]
        },
        {
          "id": "reads",
          "label": "Indexed aligned reads",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 15,
            "prefix": "--reads",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the coordinate-sorted alignment for this sample.\nValue: One BAM or CRAM with its matching BAI, CSI or CRAI index, as appropriate.\nIf omitted: Supply the alignment for this use.\nConditions: Provide the matching reference FASTA and recognizable sample read groups. The runner must stage the actual index alongside its primary file.\nExample: Use reads.bam with reads.bam.bai, or reads.cram with reads.cram.crai.",
          "taffish:cli": {
            "origin": "local",
            "long": "--reads"
          },
          "secondaryFiles": [
            {
              "pattern": ".bai",
              "required": false
            },
            {
              "pattern": "^.bai",
              "required": false
            },
            {
              "pattern": ".csi",
              "required": false
            },
            {
              "pattern": "^.csi",
              "required": false
            },
            {
              "pattern": ".crai",
              "required": false
            },
            {
              "pattern": "^.crai",
              "required": false
            }
          ]
        },
        {
          "id": "output",
          "label": "variant VCF",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 20,
            "prefix": "--output_vcf",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write one row per reported variant site and a genotype column for the sample.\nValue: A VCF filename. Use the .vcf.gz suffix for BGZF compression and the associated index.\nIf omitted: Supply a destination for this task.\nConditions: Choose a writable relative path inside the job. Existing files at that destination may be replaced.\nExample: Use calls.vcf.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output_vcf"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "gvcf",
          "label": "reference-confidence gVCF",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 25,
            "prefix": "--output_gvcf",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Include nonvariant reference blocks alongside variant sites.\nValue: A VCF filename. Use the .vcf.gz suffix for BGZF compression and the associated index.\nIf omitted: Supply a destination for this task.\nConditions: Choose a writable relative path inside the job. Existing files at that destination may be replaced.\nExample: Use calls.g.vcf.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output_gvcf"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "region",
          "label": "Reference interval",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--regions",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Limit processing to specified parts of the reference.\nValue: A contig or a one-based inclusive interval. The native option also accepts space-separated intervals or accessible BED/BEDPE paths.\nIf omitted: The program uses its ordinary set of eligible contigs.\nConditions: Use contig names present in the FASTA and alignments. BED coordinates use a zero-based start and an exclusive end. Textual paths must already be visible to the wrapper.\nExample: Use chr20:1951-2200 for the 250-base test interval.",
          "taffish:cli": {
            "origin": "local",
            "long": "--regions"
          }
        },
        {
          "id": "shards",
          "label": "Parallel example shards",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 35,
            "prefix": "--num_shards"
          },
          "doc": "Purpose: Split example generation into this many numbered tasks.\nValue: A positive integer shard count.\nIf omitted: The driver uses one shard.\nConditions: Increasing the count creates more intermediate files and concurrent processes. Allocate the matching resources.\nExample: Use 1 for a single shard.",
          "taffish:cli": {
            "origin": "local",
            "long": "--num_shards"
          }
        },
        {
          "id": "sample",
          "label": "Sample name for output",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "--sample_name",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the sample identifier carried by the records or the resulting VCF.\nValue: A single sample name.\nIf omitted: DeepVariant infers the name from the read-group metadata when available.\nConditions: Use an identifier suitable for a VCF sample column and consistent with the sample being processed.\nExample: Use fixture for the synthetic read group.",
          "taffish:cli": {
            "origin": "local",
            "long": "--sample_name"
          }
        },
        {
          "id": "cpus",
          "label": "Postprocessing CPUs",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 45,
            "prefix": "--postprocess_cpus"
          },
          "doc": "Purpose: Control the parallelism of the final conversion to a VCF.\nValue: A nonnegative integer. Zero disables multiprocessing in postprocessing.\nIf omitted: The driver uses the shard count, except WES uses zero.\nConditions: This setting affects the final stage. Keep the requested CPUs within the job allocation.\nExample: Use 0 to process this interval without multiprocessing.",
          "taffish:cli": {
            "origin": "local",
            "long": "--postprocess_cpus"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the stage commands and their progress messages on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Diagnostic log",
          "type": "File",
          "doc": "Inspect launcher and driver diagnostics for input or model failures.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "variants",
          "type": "File",
          "label": "Variant VCF",
          "doc": "Read the sample column using each row's FORMAT keys. In the test fixture the heterozygous SNP has GT 0/1 and depth 48.",
          "outputBinding": {
            "glob": "$(inputs.output)"
          },
          "secondaryFiles": [
            {
              "pattern": ".tbi",
              "required": false
            },
            {
              "pattern": ".csi",
              "required": false
            }
          ]
        },
        {
          "id": "reference_confidence",
          "type": "File",
          "label": "Reference-confidence gVCF",
          "doc": "Read alleles and genotypes at variant sites and INFO/END on reference blocks.",
          "outputBinding": {
            "glob": "$(inputs.gvcf)"
          },
          "secondaryFiles": [
            {
              "pattern": ".tbi",
              "required": false
            },
            {
              "pattern": ".csi",
              "required": false
            }
          ]
        },
        {
          "id": "intermediates",
          "type": "Directory",
          "label": "Intermediate records",
          "doc": "The intermediate directory contains TFRecord shards, channel metadata and any small-model calls. A valid run can have zero full-model examples.",
          "outputBinding": {
            "glob": "intermediate"
          }
        },
        {
          "id": "stage_logs",
          "type": "Directory",
          "label": "Stage logs and runtime report",
          "doc": "Read stage-logs/make_examples.log, make_examples_runtime_by_region/*.tsv and make_examples_runtime_by_region_report.html for regional counts and timing.",
          "outputBinding": {
            "glob": "stage-logs"
          }
        },
        {
          "id": "statistics",
          "type": [
            "null",
            "File"
          ],
          "label": "Variant statistics report",
          "doc": "HTML with tabulated and plotted variant counts. It is written beside the variant VCF with the .visual_report.html suffix. The port collects a report in the job directory or one level below it.",
          "outputBinding": {
            "glob": [
              "*.visual_report.html",
              "*/*.visual_report.html"
            ]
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
          "doc": "Read the stage commands and their progress messages on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect launcher and driver diagnostics for input or model failures."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "This task uses the packaged assay preset and a single indexed alignment. Custom checkpoints, stage overrides and advanced phasing controls are available from the native driver.",
          "Other release options outside this task: --call_variants_extra_args, --customized_model, --customized_model_json, --customized_small_model, --disable_small_model, --dry_run, --emit_vcf_by_small_model_gq_values, --haploid_contigs, --make_examples_extra_args, --par_regions_bed, --phase_vcf, --postprocess_variants_extra_args, --report_title, --use_hp_information, --version."
        ],
        "missingOutputs": [
          "For deeper VCF destinations, the native report is written beside the VCF and is outside the two-level HTML collection pattern."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_deepvariant-full/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The recorded synthetic job or native query reached the fixed CPU executable. Read the receipt for its exact scope and native exit."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/jobs-03/call-reports--call--minimal/result.json"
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
                "input": "model"
              },
              {
                "input": "reference"
              },
              {
                "input": "reads"
              },
              {
                "input": "output"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "region"
              },
              {
                "input": "shards"
              },
              {
                "input": "sample"
              },
              {
                "input": "cpus"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "output-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "output"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_deepvariant-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/run_deepvariant.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_deepvariant.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/call-audit-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "gvcf-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "gvcf"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_deepvariant-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/run_deepvariant.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_deepvariant.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/call-audit-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "distinct-output-gvcf",
            "severity": "error",
            "assert": {
              "op": "different",
              "refs": [
                {
                  "input": "output"
                },
                {
                  "input": "gvcf"
                }
              ]
            },
            "doc": "Choose different paths for these two products.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_deepvariant-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/run_deepvariant.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_deepvariant.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/call-audit-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "positive-shards",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "shards"
              },
              "value": 1
            },
            "doc": "Use at least one shard.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_deepvariant-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/run_deepvariant.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_deepvariant.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/call-audit-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/source/package/docs/help.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "shards"
              }
            }
          },
          {
            "key": "nonnegative-cpus",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "cpus"
              },
              "value": 0
            },
            "doc": "Use zero or a positive CPU count.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_deepvariant-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/run_deepvariant.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_deepvariant.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/call-audit-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/source/package/docs/help.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "cpus"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "call",
            "label": "Call variants with a gVCF, intermediate files and two reports",
            "doc": "Run a germline call, preserve the stage files under intermediate and stage-logs, and generate reports about variant records and regional processing time. Use a fresh job directory.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "model"
              },
              {
                "input": "reference"
              },
              {
                "input": "reads"
              },
              {
                "input": "output"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "region"
              },
              {
                "input": "shards"
              },
              {
                "input": "sample"
              },
              {
                "input": "cpus"
              }
            ],
            "common": [
              {
                "input": "model"
              },
              {
                "input": "reference"
              },
              {
                "input": "reads"
              },
              {
                "input": "output"
              },
              {
                "input": "gvcf"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Run a germline call, preserve the stage files under intermediate and stage-logs, and generate reports about variant records and regional processing time. Use a fresh job directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": "WGS"
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "calls.vcf.gz"
                  },
                  {
                    "ref": {
                      "input": "gvcf"
                    },
                    "value": "calls.g.vcf.gz"
                  }
                ]
              },
              {
                "key": "targeted-cram",
                "doc": "Use an indexed CRAM for the named interval and examine the sample column in the returned variant file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": "WGS"
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.cram"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "calls.vcf.gz"
                  },
                  {
                    "ref": {
                      "input": "gvcf"
                    },
                    "value": "calls.g.vcf.gz"
                  },
                  {
                    "ref": {
                      "input": "region"
                    },
                    "value": "chr20:1951-2200"
                  },
                  {
                    "ref": {
                      "input": "shards"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "sample"
                    },
                    "value": "fixture"
                  },
                  {
                    "ref": {
                      "input": "cpus"
                    },
                    "value": 0
                  }
                ]
              },
              {
                "key": "nested",
                "doc": "Write the variant file and its statistics report inside the stage-logs directory created by this task.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": "WGS"
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "stage-logs/region.vcf.gz"
                  },
                  {
                    "ref": {
                      "input": "gvcf"
                    },
                    "value": "calls.g.vcf.gz"
                  },
                  {
                    "ref": {
                      "input": "region"
                    },
                    "value": "chr20:1951-2200"
                  },
                  {
                    "ref": {
                      "input": "cpus"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "variants",
              "reference_confidence",
              "intermediates",
              "stage_logs",
              "statistics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_deepvariant-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/run_deepvariant.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_deepvariant.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/call-audit-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the stage commands and their progress messages on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_deepvariant-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/run_deepvariant.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_deepvariant.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/call-audit-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect launcher and driver diagnostics for input or model failures.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_deepvariant-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/run_deepvariant.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_deepvariant.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/call-audit-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "variants",
            "label": "Variant VCF",
            "doc": "Read the sample column using each row's FORMAT keys. In the test fixture the heterozygous SNP has GT 0/1 and depth 48.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_deepvariant-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/run_deepvariant.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_deepvariant.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/call-audit-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "reference_confidence",
            "label": "Reference-confidence gVCF",
            "doc": "Read alleles and genotypes at variant sites and INFO/END on reference blocks.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_deepvariant-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/run_deepvariant.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_deepvariant.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/call-audit-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "intermediates",
            "label": "Intermediate records",
            "doc": "The intermediate directory contains TFRecord shards, channel metadata and any small-model calls. A valid run can have zero full-model examples.",
            "kind": "directory",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_deepvariant-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/run_deepvariant.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_deepvariant.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/call-audit-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "stage_logs",
            "label": "Stage logs and runtime report",
            "doc": "Read stage-logs/make_examples.log, make_examples_runtime_by_region/*.tsv and make_examples_runtime_by_region_report.html for regional counts and timing.",
            "kind": "directory",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_deepvariant-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/run_deepvariant.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_deepvariant.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/call-audit-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "statistics",
            "label": "Variant statistics report",
            "doc": "HTML with tabulated and plotted variant counts. It is written beside the variant VCF with the .visual_report.html suffix. The port collects a report in the job directory or one level below it.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_deepvariant-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/run_deepvariant.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_deepvariant.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/call-audit-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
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
      "id": "#make-examples",
      "class": "CommandLineTool",
      "label": "Create candidate pileup examples",
      "doc": "Build the unsharded image records for inference from aligned reads. This task lets the individual stage write model inputs and channel metadata.",
      "baseCommand": [
        "taf-deepvariant",
        "make_examples",
        "--mode=calling"
      ],
      "inputs": [
        {
          "id": "reference",
          "label": "Indexed reference FASTA",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--ref",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Set the reference sequence and coordinate system used to interpret sample records.\nValue: One uncompressed FASTA with an adjacent .fai index for this form.\nIf omitted: Supply the reference used to align the sample.\nConditions: Contig names, lengths and bases must agree with the alignment and any truth or interval inputs. CRAM decoding can require these same bases.\nExample: Use reference.fa with reference.fa.fai.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ref"
          },
          "secondaryFiles": [
            {
              "pattern": ".fai",
              "required": true
            }
          ]
        },
        {
          "id": "reads",
          "label": "Indexed aligned reads",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--reads",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the coordinate-sorted alignment for this sample.\nValue: One BAM or CRAM with its matching BAI, CSI or CRAI index, as appropriate.\nIf omitted: Supply the alignment for this use.\nConditions: Provide the matching reference FASTA and recognizable sample read groups. The runner must stage the actual index alongside its primary file.\nExample: Use reads.bam with reads.bam.bai, or reads.cram with reads.cram.crai.",
          "taffish:cli": {
            "origin": "local",
            "long": "--reads"
          },
          "secondaryFiles": [
            {
              "pattern": ".bai",
              "required": false
            },
            {
              "pattern": "^.bai",
              "required": false
            },
            {
              "pattern": ".csi",
              "required": false
            },
            {
              "pattern": "^.csi",
              "required": false
            },
            {
              "pattern": ".crai",
              "required": false
            },
            {
              "pattern": "^.crai",
              "required": false
            }
          ]
        },
        {
          "id": "channels",
          "label": "Ordered image channels",
          "type": "string",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--channel_list",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the information encoded in each pileup image and the order of its channels.\nValue: One comma- or space-delimited string. BASE_CHANNELS expands to read base, base quality, mapping quality, strand, read support and base difference in that order.\nIf omitted: These standalone forms require an explicit channel list.\nConditions: Channel order and the resulting height and width must match the downstream model. Read the adjacent example_info.json to verify the layout.\nExample: Use BASE_CHANNELS,insert_size for seven-channel short-read examples, or BASE_CHANNELS for the six-channel multi-sample demonstration.",
          "taffish:cli": {
            "origin": "local",
            "long": "--channel_list"
          }
        },
        {
          "id": "output",
          "label": "Example TFRecord destination",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 20,
            "prefix": "--examples",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Name the file used by the stage and its adjacent metadata.\nValue: An unsharded .tfrecord.gz filename.\nIf omitted: Supply a destination for this task.\nConditions: Choose a writable relative path inside the job. Existing files at that destination may be replaced.\nExample: Use examples.tfrecord.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--examples"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "region",
          "label": "Reference interval",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--regions",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Limit processing to specified parts of the reference.\nValue: A contig or a one-based inclusive interval. The native option also accepts space-separated intervals or accessible BED/BEDPE paths.\nIf omitted: The program uses its ordinary set of eligible contigs.\nConditions: Use contig names present in the FASTA and alignments. BED coordinates use a zero-based start and an exclusive end. Textual paths must already be visible to the wrapper.\nExample: Use chr20:1951-2200 for the 250-base test interval.",
          "taffish:cli": {
            "origin": "local",
            "long": "--regions"
          }
        },
        {
          "id": "sample",
          "label": "Sample name for output",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--sample_name",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the sample identifier carried by the records or the resulting VCF.\nValue: A single sample name.\nIf omitted: The release obtains a sample name from the read-group metadata.\nConditions: Use an identifier suitable for a VCF sample column and consistent with the sample being processed.\nExample: Use fixture for the synthetic read group.",
          "taffish:cli": {
            "origin": "local",
            "long": "--sample_name"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The native program reports progress through its diagnostic stream.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Diagnostic log",
          "type": "File",
          "doc": "Read example and candidate counts and inspect input and channel errors.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "records",
          "type": "File",
          "label": "Example TFRecord",
          "doc": "Read the file requested by --examples. The compressed file may contain zero records. Its .example_info.json describes the tensor layout.",
          "outputBinding": {
            "glob": "$(inputs.output)"
          },
          "secondaryFiles": [
            {
              "pattern": ".example_info.json",
              "required": false
            }
          ]
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "All named tasks here take named files, directories or no data. Leave stdin unused."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The native program reports progress through its diagnostic stream."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read example and candidate counts and inspect input and channel errors."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "These examples use one unsharded alignment. Advanced partitioning, read filtering and model overrides are outside this form.",
          "Other release options outside this task: --add_hp_channel, --add_supporting_other_alt_color, --aln_error_rate, --aln_gap_extend, --aln_gap_open, --aln_k, --aln_match, --aln_mismatch, --alt_aligned_pileup, --assign_phase_from_normal, --aux_fields_to_keep, --call_small_model_examples, --candidate_positions, --candidates, --channels, --checkpoint, --checkpoint_json, --confident_regions, --create_complex_alleles, --customized_classes_labeler_classes_list, --customized_classes_labeler_info_field_name, --dbg_disable_graph_pruning, --dbg_max_k, --dbg_max_num_paths, --dbg_min_base_quality, --dbg_min_edge_weight, --dbg_min_k, --dbg_min_mapq, --dbg_step_k, --denovo_regions, --deterministic_serialization, --discard_non_dna_regions, --downsample_classes, --downsample_fraction, --emit_realigned_reads, --enable_joint_realignment, --enable_methylation_aware_phasing, --enable_methylation_calling, --enable_strict_insertion_filter, --exclude_contigs_for_methylation_phasing, --exclude_regions, --exclude_variants_af_threshold, --exclude_variants_vcf_filename, --filter_low_vaf_candidates, --gvcf, --gvcf_gq_binsize, --haploid_contigs, --hp_tag_for_assembly_polishing, --hts_block_size, --include_med_dp, --keep_duplicates, --keep_legacy_allele_counter_behavior, --keep_secondary_alignments, --keep_supplementary_alignments, --kmer_size, --labeler_algorithm, --logging_every_n_candidates, --logging_level, --low_vaf_max_base_quality, --low_vaf_max_mapping_quality, --low_vaf_threshold, --max_num_mismatches, --max_read_length_to_realign, --max_reads_for_dynamic_bases_per_region, --max_reads_per_partition, --mean_coverage_per_sample, --methylation_calling_threshold, --min_alleles_to_phase, --min_base_quality, --min_mapping_quality, --multi_allelic_mode, --non_uniform_downsampling_threshold, --normalize_reads, --output_debug_info, --output_local_read_phasing, --output_phase_info, --output_phasing_error_stats, --output_sitelist, --p_error, --par_regions_bed, --parse_sam_aux_fields, --partition_size, --phase_max_candidates, --phase_reads, --pileup_image_height, --pileup_image_width, --population_vcfs, --proposed_variants, --realign_all, --realign_reads, --realigner_diagnostics, --realignment_similarity_threshold, --reverse_haplotypes, --runtime_by_region, --sample_mean_coverage_on_calling_regions, --select_variant_types, --sequencing_type, --shm_buffer_size, --shm_prefix, --skip_pileup_image_generation, --small_model_call_multiallelics, --small_model_emit_all_candidates, --small_model_indel_gq_threshold, --small_model_inference_batch_size, --small_model_snp_gq_threshold, --small_model_vaf_context_window_size, --sort_by_alt_allele_support, --sort_by_haplotypes, --split_skip_reads, --stream_examples, --task, --track_ref_reads, --trained_small_model_path, --training_random_emit_ref_sites, --trim_reads_for_pileup, --truth_variants, --types_to_alt_align, --use_allele_frequency, --use_fast_pass_aligner, --use_non_uniform_downsampling, --use_original_quality_scores, --use_ref_for_cram, --use_rejected_alleles, --variant_caller, --vsc_max_fraction_indels_for_non_target_sample, --vsc_max_fraction_snps_for_non_target_sample, --vsc_min_count_indels, --vsc_min_count_snps, --vsc_min_fraction_indels, --vsc_min_fraction_multiplier, --vsc_min_fraction_snps, --vsc_min_indel_fraction_for_large_indels, --vsc_min_indel_fraction_for_small_indels, --vsc_small_indel_threshold, --write_run_info, --write_small_model_examples, --ws_max_num_supporting_reads, --ws_max_window_size, --ws_min_base_quality, --ws_min_mapq, --ws_min_num_supporting_reads, --ws_min_windows_distance, --ws_region_expansion_in_bp, --ws_use_window_selector_model, --ws_window_selector_model."
        ],
        "missingOutputs": [],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/make_examples-full/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The recorded synthetic job or native query reached the fixed CPU executable. Read the receipt for its exact scope and native exit."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/jobs-03/make-examples--prepare--minimal/result.json"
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
                "input": "reference"
              },
              {
                "input": "reads"
              },
              {
                "input": "channels"
              },
              {
                "input": "output"
              },
              {
                "input": "region"
              },
              {
                "input": "sample"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "output-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "output"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/make_examples-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/make_examples.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/make_examples_options.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-02/examples/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "prepare",
            "label": "Create candidate pileup examples",
            "doc": "Inspect the records and the accompanying metadata after the run.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "reference"
              },
              {
                "input": "reads"
              },
              {
                "input": "channels"
              },
              {
                "input": "output"
              },
              {
                "input": "region"
              },
              {
                "input": "sample"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "reads"
              },
              {
                "input": "channels"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Inspect the records and the accompanying metadata after the run.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "channels"
                    },
                    "value": "BASE_CHANNELS,insert_size"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "examples.tfrecord.gz"
                  }
                ]
              },
              {
                "key": "interval",
                "doc": "Restrict processing to the short interval with its explicit sample name.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "channels"
                    },
                    "value": "BASE_CHANNELS,insert_size"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "examples.tfrecord.gz"
                  },
                  {
                    "ref": {
                      "input": "region"
                    },
                    "value": "chr20:1951-2200"
                  },
                  {
                    "ref": {
                      "input": "sample"
                    },
                    "value": "fixture"
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "records"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/make_examples-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/make_examples.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/make_examples_options.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-02/examples/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The native program reports progress through its diagnostic stream.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/make_examples-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/make_examples.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/make_examples_options.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-02/examples/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read example and candidate counts and inspect input and channel errors.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/make_examples-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/make_examples.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/make_examples_options.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-02/examples/result.json"
            ]
          },
          {
            "key": "records",
            "label": "Example TFRecord",
            "doc": "Read the file requested by --examples. The compressed file may contain zero records. Its .example_info.json describes the tensor layout.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/make_examples-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/make_examples.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/make_examples_options.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-02/examples/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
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
      "id": "#make-labeled-examples",
      "class": "CommandLineTool",
      "label": "Create truth-labeled examples",
      "doc": "Generate labeled pileups using the sample's truth VCF and confident regions. The labels provide supervision for training or a check of candidate representation.",
      "baseCommand": [
        "taf-deepvariant",
        "make_examples",
        "--mode=training"
      ],
      "inputs": [
        {
          "id": "reference",
          "label": "Indexed reference FASTA",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--ref",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Set the reference sequence and coordinate system used to interpret sample records.\nValue: One uncompressed FASTA with an adjacent .fai index for this form.\nIf omitted: Supply the reference used to align the sample.\nConditions: Contig names, lengths and bases must agree with the alignment and any truth or interval inputs. CRAM decoding can require these same bases.\nExample: Use reference.fa with reference.fa.fai.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ref"
          },
          "secondaryFiles": [
            {
              "pattern": ".fai",
              "required": true
            }
          ]
        },
        {
          "id": "reads",
          "label": "Indexed aligned reads",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--reads",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the coordinate-sorted alignment for this sample.\nValue: One BAM or CRAM with its matching BAI, CSI or CRAI index, as appropriate.\nIf omitted: Supply the alignment for this use.\nConditions: Provide the matching reference FASTA and recognizable sample read groups. The runner must stage the actual index alongside its primary file.\nExample: Use reads.bam with reads.bam.bai, or reads.cram with reads.cram.crai.",
          "taffish:cli": {
            "origin": "local",
            "long": "--reads"
          },
          "secondaryFiles": [
            {
              "pattern": ".bai",
              "required": false
            },
            {
              "pattern": "^.bai",
              "required": false
            },
            {
              "pattern": ".csi",
              "required": false
            },
            {
              "pattern": "^.csi",
              "required": false
            },
            {
              "pattern": ".crai",
              "required": false
            },
            {
              "pattern": "^.crai",
              "required": false
            }
          ]
        },
        {
          "id": "truth",
          "label": "Indexed truth variants",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 15,
            "prefix": "--truth_variants",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Assign labels to candidates by comparing them with truth genotypes.\nValue: A BGZF-compressed VCF with the truth sample and its index.\nIf omitted: Supply truth variants for this task.\nConditions: Use the same reference, sample and contig naming convention as the reads. Keep the corresponding tabix or CSI index adjacent.\nExample: Use truth.vcf.gz with truth.vcf.gz.tbi.",
          "taffish:cli": {
            "origin": "local",
            "long": "--truth_variants"
          },
          "secondaryFiles": [
            {
              "pattern": ".tbi",
              "required": false
            },
            {
              "pattern": ".csi",
              "required": false
            }
          ]
        },
        {
          "id": "confident",
          "label": "Confident labeling regions",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 20,
            "prefix": "--confident_regions",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Restrict label assignment to regions with reliable truth information.\nValue: A BED file with reference contig, zero-based start and exclusive end.\nIf omitted: Supply the confident-region file for this task.\nConditions: Choose regions for the truth sample on the same coordinate assembly.\nExample: Use region.bed covering the synthetic variant.",
          "taffish:cli": {
            "origin": "local",
            "long": "--confident_regions"
          }
        },
        {
          "id": "channels",
          "label": "Ordered image channels",
          "type": "string",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--channel_list",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the information encoded in each pileup image and the order of its channels.\nValue: One comma- or space-delimited string. BASE_CHANNELS expands to read base, base quality, mapping quality, strand, read support and base difference in that order.\nIf omitted: These standalone forms require an explicit channel list.\nConditions: Channel order and the resulting height and width must match the downstream model. Read the adjacent example_info.json to verify the layout.\nExample: Use BASE_CHANNELS,insert_size for seven-channel short-read examples, or BASE_CHANNELS for the six-channel multi-sample demonstration.",
          "taffish:cli": {
            "origin": "local",
            "long": "--channel_list"
          }
        },
        {
          "id": "output",
          "label": "Example TFRecord destination",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 30,
            "prefix": "--examples",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Name the file used by the stage and its adjacent metadata.\nValue: An unsharded .tfrecord.gz filename.\nIf omitted: Supply a destination for this task.\nConditions: Choose a writable relative path inside the job. Existing files at that destination may be replaced.\nExample: Use labeled.tfrecord.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--examples"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "region",
          "label": "Reference interval",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 35,
            "prefix": "--regions",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Limit processing to specified parts of the reference.\nValue: A contig or a one-based inclusive interval. The native option also accepts space-separated intervals or accessible BED/BEDPE paths.\nIf omitted: The program uses its ordinary set of eligible contigs.\nConditions: Use contig names present in the FASTA and alignments. BED coordinates use a zero-based start and an exclusive end. Textual paths must already be visible to the wrapper.\nExample: Use chr20:1951-2200 for the 250-base test interval.",
          "taffish:cli": {
            "origin": "local",
            "long": "--regions"
          }
        },
        {
          "id": "sample",
          "label": "Sample name for output",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "--sample_name",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the sample identifier carried by the records or the resulting VCF.\nValue: A single sample name.\nIf omitted: The release obtains a sample name from the read-group metadata.\nConditions: Use an identifier suitable for a VCF sample column and consistent with the sample being processed.\nExample: Use fixture for the synthetic read group.",
          "taffish:cli": {
            "origin": "local",
            "long": "--sample_name"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The native program reports progress through its diagnostic stream.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Diagnostic log",
          "type": "File",
          "doc": "Read example and candidate counts and inspect input and channel errors.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "records",
          "type": "File",
          "label": "Example TFRecord",
          "doc": "Read the file requested by --examples. The compressed file may contain zero records. Its .example_info.json describes the tensor layout.",
          "outputBinding": {
            "glob": "$(inputs.output)"
          },
          "secondaryFiles": [
            {
              "pattern": ".example_info.json",
              "required": false
            }
          ]
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "All named tasks here take named files, directories or no data. Leave stdin unused."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The native program reports progress through its diagnostic stream."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read example and candidate counts and inspect input and channel errors."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "These examples use one unsharded alignment. Advanced partitioning, read filtering and model overrides are outside this form.",
          "Other release options outside this task: --add_hp_channel, --add_supporting_other_alt_color, --aln_error_rate, --aln_gap_extend, --aln_gap_open, --aln_k, --aln_match, --aln_mismatch, --alt_aligned_pileup, --assign_phase_from_normal, --aux_fields_to_keep, --call_small_model_examples, --candidate_positions, --candidates, --channels, --checkpoint, --checkpoint_json, --create_complex_alleles, --customized_classes_labeler_classes_list, --customized_classes_labeler_info_field_name, --dbg_disable_graph_pruning, --dbg_max_k, --dbg_max_num_paths, --dbg_min_base_quality, --dbg_min_edge_weight, --dbg_min_k, --dbg_min_mapq, --dbg_step_k, --denovo_regions, --deterministic_serialization, --discard_non_dna_regions, --downsample_classes, --downsample_fraction, --emit_realigned_reads, --enable_joint_realignment, --enable_methylation_aware_phasing, --enable_methylation_calling, --enable_strict_insertion_filter, --exclude_contigs_for_methylation_phasing, --exclude_regions, --exclude_variants_af_threshold, --exclude_variants_vcf_filename, --filter_low_vaf_candidates, --gvcf, --gvcf_gq_binsize, --haploid_contigs, --hp_tag_for_assembly_polishing, --hts_block_size, --include_med_dp, --keep_duplicates, --keep_legacy_allele_counter_behavior, --keep_secondary_alignments, --keep_supplementary_alignments, --kmer_size, --labeler_algorithm, --logging_every_n_candidates, --logging_level, --low_vaf_max_base_quality, --low_vaf_max_mapping_quality, --low_vaf_threshold, --max_num_mismatches, --max_read_length_to_realign, --max_reads_for_dynamic_bases_per_region, --max_reads_per_partition, --mean_coverage_per_sample, --methylation_calling_threshold, --min_alleles_to_phase, --min_base_quality, --min_mapping_quality, --multi_allelic_mode, --non_uniform_downsampling_threshold, --normalize_reads, --output_debug_info, --output_local_read_phasing, --output_phase_info, --output_phasing_error_stats, --output_sitelist, --p_error, --par_regions_bed, --parse_sam_aux_fields, --partition_size, --phase_max_candidates, --phase_reads, --pileup_image_height, --pileup_image_width, --population_vcfs, --proposed_variants, --realign_all, --realign_reads, --realigner_diagnostics, --realignment_similarity_threshold, --reverse_haplotypes, --runtime_by_region, --sample_mean_coverage_on_calling_regions, --select_variant_types, --sequencing_type, --shm_buffer_size, --shm_prefix, --skip_pileup_image_generation, --small_model_call_multiallelics, --small_model_emit_all_candidates, --small_model_indel_gq_threshold, --small_model_inference_batch_size, --small_model_snp_gq_threshold, --small_model_vaf_context_window_size, --sort_by_alt_allele_support, --sort_by_haplotypes, --split_skip_reads, --stream_examples, --task, --track_ref_reads, --trained_small_model_path, --training_random_emit_ref_sites, --trim_reads_for_pileup, --types_to_alt_align, --use_allele_frequency, --use_fast_pass_aligner, --use_non_uniform_downsampling, --use_original_quality_scores, --use_ref_for_cram, --use_rejected_alleles, --variant_caller, --vsc_max_fraction_indels_for_non_target_sample, --vsc_max_fraction_snps_for_non_target_sample, --vsc_min_count_indels, --vsc_min_count_snps, --vsc_min_fraction_indels, --vsc_min_fraction_multiplier, --vsc_min_fraction_snps, --vsc_min_indel_fraction_for_large_indels, --vsc_min_indel_fraction_for_small_indels, --vsc_small_indel_threshold, --write_run_info, --write_small_model_examples, --ws_max_num_supporting_reads, --ws_max_window_size, --ws_min_base_quality, --ws_min_mapq, --ws_min_num_supporting_reads, --ws_min_windows_distance, --ws_region_expansion_in_bp, --ws_use_window_selector_model, --ws_window_selector_model."
        ],
        "missingOutputs": [],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/make_examples-full/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The recorded synthetic job or native query reached the fixed CPU executable. Read the receipt for its exact scope and native exit."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/jobs-03/make-labeled-examples--prepare--minimal/result.json"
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
                "input": "reference"
              },
              {
                "input": "reads"
              },
              {
                "input": "truth"
              },
              {
                "input": "confident"
              },
              {
                "input": "channels"
              },
              {
                "input": "output"
              },
              {
                "input": "region"
              },
              {
                "input": "sample"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "output-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "output"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/make_examples-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/make_examples.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/make_examples_options.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-02/labels/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "prepare",
            "label": "Create truth-labeled examples",
            "doc": "Inspect the records and the accompanying metadata after the run.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "reference"
              },
              {
                "input": "reads"
              },
              {
                "input": "channels"
              },
              {
                "input": "output"
              },
              {
                "input": "truth"
              },
              {
                "input": "confident"
              },
              {
                "input": "region"
              },
              {
                "input": "sample"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "reads"
              },
              {
                "input": "channels"
              },
              {
                "input": "output"
              },
              {
                "input": "truth"
              },
              {
                "input": "confident"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Inspect the records and the accompanying metadata after the run.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "channels"
                    },
                    "value": "BASE_CHANNELS,insert_size"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "labeled.tfrecord.gz"
                  },
                  {
                    "ref": {
                      "input": "truth"
                    },
                    "value": {
                      "class": "File",
                      "location": "truth.vcf.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "confident"
                    },
                    "value": {
                      "class": "File",
                      "location": "region.bed"
                    }
                  }
                ]
              },
              {
                "key": "interval",
                "doc": "Restrict processing to the short interval with its explicit sample name.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "channels"
                    },
                    "value": "BASE_CHANNELS,insert_size"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "labeled.tfrecord.gz"
                  },
                  {
                    "ref": {
                      "input": "truth"
                    },
                    "value": {
                      "class": "File",
                      "location": "truth.vcf.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "confident"
                    },
                    "value": {
                      "class": "File",
                      "location": "region.bed"
                    }
                  },
                  {
                    "ref": {
                      "input": "region"
                    },
                    "value": "chr20:1951-2200"
                  },
                  {
                    "ref": {
                      "input": "sample"
                    },
                    "value": "fixture"
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "records"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/make_examples-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/make_examples.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/make_examples_options.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-02/labels/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The native program reports progress through its diagnostic stream.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/make_examples-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/make_examples.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/make_examples_options.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-02/labels/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read example and candidate counts and inspect input and channel errors.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/make_examples-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/make_examples.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/make_examples_options.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-02/labels/result.json"
            ]
          },
          {
            "key": "records",
            "label": "Example TFRecord",
            "doc": "Read the file requested by --examples. The compressed file may contain zero records. Its .example_info.json describes the tensor layout.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/make_examples-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/make_examples.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/make_examples_options.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-02/labels/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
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
      "id": "#candidate-sweep",
      "class": "CommandLineTool",
      "label": "Collect candidate positions before partitioning",
      "doc": "Scan an alignment and write binary candidate positions for a later partitioned run. The program also requires an examples destination in sweep mode.",
      "baseCommand": [
        "taf-deepvariant",
        "make_examples",
        "--mode=candidate_sweep"
      ],
      "inputs": [
        {
          "id": "reference",
          "label": "Indexed reference FASTA",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--ref",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Set the reference sequence and coordinate system used to interpret sample records.\nValue: One uncompressed FASTA with an adjacent .fai index for this form.\nIf omitted: Supply the reference used to align the sample.\nConditions: Contig names, lengths and bases must agree with the alignment and any truth or interval inputs. CRAM decoding can require these same bases.\nExample: Use reference.fa with reference.fa.fai.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ref"
          },
          "secondaryFiles": [
            {
              "pattern": ".fai",
              "required": true
            }
          ]
        },
        {
          "id": "reads",
          "label": "Indexed aligned reads",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--reads",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the coordinate-sorted alignment for this sample.\nValue: One BAM or CRAM with its matching BAI, CSI or CRAI index, as appropriate.\nIf omitted: Supply the alignment for this use.\nConditions: Provide the matching reference FASTA and recognizable sample read groups. The runner must stage the actual index alongside its primary file.\nExample: Use reads.bam with reads.bam.bai, or reads.cram with reads.cram.crai.",
          "taffish:cli": {
            "origin": "local",
            "long": "--reads"
          },
          "secondaryFiles": [
            {
              "pattern": ".bai",
              "required": false
            },
            {
              "pattern": "^.bai",
              "required": false
            },
            {
              "pattern": ".csi",
              "required": false
            },
            {
              "pattern": "^.csi",
              "required": false
            },
            {
              "pattern": ".crai",
              "required": false
            },
            {
              "pattern": "^.crai",
              "required": false
            }
          ]
        },
        {
          "id": "channels",
          "label": "Ordered image channels",
          "type": "string",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--channel_list",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the information encoded in each pileup image and the order of its channels.\nValue: One comma- or space-delimited string. BASE_CHANNELS expands to read base, base quality, mapping quality, strand, read support and base difference in that order.\nIf omitted: These standalone forms require an explicit channel list.\nConditions: Channel order and the resulting height and width must match the downstream model. Read the adjacent example_info.json to verify the layout.\nExample: Use BASE_CHANNELS,insert_size for seven-channel short-read examples, or BASE_CHANNELS for the six-channel multi-sample demonstration.",
          "taffish:cli": {
            "origin": "local",
            "long": "--channel_list"
          }
        },
        {
          "id": "output",
          "label": "Example TFRecord destination",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 20,
            "prefix": "--examples",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Name the file used by the stage and its adjacent metadata.\nValue: An unsharded .tfrecord.gz filename.\nIf omitted: Supply a destination for this task.\nConditions: Choose a writable relative path inside the job. Existing files at that destination may be replaced.\nExample: Use examples.tfrecord.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--examples"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "positions",
          "label": "Binary candidate positions",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 25,
            "prefix": "--candidate_positions",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the candidate position stream for later partitioning.\nValue: A binary output filename, separate from the TFRecord.\nIf omitted: Supply a destination for this task.\nConditions: Choose a writable relative path inside the job. Existing files at that destination may be replaced.\nExample: Use positions.bin.",
          "taffish:cli": {
            "origin": "local",
            "long": "--candidate_positions"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "region",
          "label": "Reference interval",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--regions",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Limit processing to specified parts of the reference.\nValue: A contig or a one-based inclusive interval. The native option also accepts space-separated intervals or accessible BED/BEDPE paths.\nIf omitted: The program uses its ordinary set of eligible contigs.\nConditions: Use contig names present in the FASTA and alignments. BED coordinates use a zero-based start and an exclusive end. Textual paths must already be visible to the wrapper.\nExample: Use chr20:1951-2200 for the 250-base test interval.",
          "taffish:cli": {
            "origin": "local",
            "long": "--regions"
          }
        },
        {
          "id": "sample",
          "label": "Sample name for output",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 35,
            "prefix": "--sample_name",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the sample identifier carried by the records or the resulting VCF.\nValue: A single sample name.\nIf omitted: The release obtains a sample name from the read-group metadata.\nConditions: Use an identifier suitable for a VCF sample column and consistent with the sample being processed.\nExample: Use fixture for the synthetic read group.",
          "taffish:cli": {
            "origin": "local",
            "long": "--sample_name"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The native program reports progress through its diagnostic stream.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Diagnostic log",
          "type": "File",
          "doc": "Read example and candidate counts and inspect input and channel errors.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "candidate_positions",
          "type": "File",
          "label": "Candidate positions",
          "doc": "Binary positions and partition markers generated by candidate_sweep for this coordinate system.",
          "outputBinding": {
            "glob": "$(inputs.positions)"
          }
        },
        {
          "id": "records",
          "type": "File",
          "label": "Example TFRecord",
          "doc": "Read the file requested by --examples. The compressed file may contain zero records. Its .example_info.json describes the tensor layout.",
          "outputBinding": {
            "glob": "$(inputs.output)"
          },
          "secondaryFiles": [
            {
              "pattern": ".example_info.json",
              "required": false
            }
          ]
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "All named tasks here take named files, directories or no data. Leave stdin unused."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The native program reports progress through its diagnostic stream."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read example and candidate counts and inspect input and channel errors."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "These examples use one unsharded alignment. Advanced partitioning, read filtering and model overrides are outside this form.",
          "Other release options outside this task: --add_hp_channel, --add_supporting_other_alt_color, --aln_error_rate, --aln_gap_extend, --aln_gap_open, --aln_k, --aln_match, --aln_mismatch, --alt_aligned_pileup, --assign_phase_from_normal, --aux_fields_to_keep, --call_small_model_examples, --candidates, --channels, --checkpoint, --checkpoint_json, --confident_regions, --create_complex_alleles, --customized_classes_labeler_classes_list, --customized_classes_labeler_info_field_name, --dbg_disable_graph_pruning, --dbg_max_k, --dbg_max_num_paths, --dbg_min_base_quality, --dbg_min_edge_weight, --dbg_min_k, --dbg_min_mapq, --dbg_step_k, --denovo_regions, --deterministic_serialization, --discard_non_dna_regions, --downsample_classes, --downsample_fraction, --emit_realigned_reads, --enable_joint_realignment, --enable_methylation_aware_phasing, --enable_methylation_calling, --enable_strict_insertion_filter, --exclude_contigs_for_methylation_phasing, --exclude_regions, --exclude_variants_af_threshold, --exclude_variants_vcf_filename, --filter_low_vaf_candidates, --gvcf, --gvcf_gq_binsize, --haploid_contigs, --hp_tag_for_assembly_polishing, --hts_block_size, --include_med_dp, --keep_duplicates, --keep_legacy_allele_counter_behavior, --keep_secondary_alignments, --keep_supplementary_alignments, --kmer_size, --labeler_algorithm, --logging_every_n_candidates, --logging_level, --low_vaf_max_base_quality, --low_vaf_max_mapping_quality, --low_vaf_threshold, --max_num_mismatches, --max_read_length_to_realign, --max_reads_for_dynamic_bases_per_region, --max_reads_per_partition, --mean_coverage_per_sample, --methylation_calling_threshold, --min_alleles_to_phase, --min_base_quality, --min_mapping_quality, --multi_allelic_mode, --non_uniform_downsampling_threshold, --normalize_reads, --output_debug_info, --output_local_read_phasing, --output_phase_info, --output_phasing_error_stats, --output_sitelist, --p_error, --par_regions_bed, --parse_sam_aux_fields, --partition_size, --phase_max_candidates, --phase_reads, --pileup_image_height, --pileup_image_width, --population_vcfs, --proposed_variants, --realign_all, --realign_reads, --realigner_diagnostics, --realignment_similarity_threshold, --reverse_haplotypes, --runtime_by_region, --sample_mean_coverage_on_calling_regions, --select_variant_types, --sequencing_type, --shm_buffer_size, --shm_prefix, --skip_pileup_image_generation, --small_model_call_multiallelics, --small_model_emit_all_candidates, --small_model_indel_gq_threshold, --small_model_inference_batch_size, --small_model_snp_gq_threshold, --small_model_vaf_context_window_size, --sort_by_alt_allele_support, --sort_by_haplotypes, --split_skip_reads, --stream_examples, --task, --track_ref_reads, --trained_small_model_path, --training_random_emit_ref_sites, --trim_reads_for_pileup, --truth_variants, --types_to_alt_align, --use_allele_frequency, --use_fast_pass_aligner, --use_non_uniform_downsampling, --use_original_quality_scores, --use_ref_for_cram, --use_rejected_alleles, --variant_caller, --vsc_max_fraction_indels_for_non_target_sample, --vsc_max_fraction_snps_for_non_target_sample, --vsc_min_count_indels, --vsc_min_count_snps, --vsc_min_fraction_indels, --vsc_min_fraction_multiplier, --vsc_min_fraction_snps, --vsc_min_indel_fraction_for_large_indels, --vsc_min_indel_fraction_for_small_indels, --vsc_small_indel_threshold, --write_run_info, --write_small_model_examples, --ws_max_num_supporting_reads, --ws_max_window_size, --ws_min_base_quality, --ws_min_mapq, --ws_min_num_supporting_reads, --ws_min_windows_distance, --ws_region_expansion_in_bp, --ws_use_window_selector_model, --ws_window_selector_model."
        ],
        "missingOutputs": [],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/make_examples-full/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The recorded synthetic job or native query reached the fixed CPU executable. Read the receipt for its exact scope and native exit."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/jobs-03/candidate-sweep--prepare--minimal/result.json"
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
                "input": "reference"
              },
              {
                "input": "reads"
              },
              {
                "input": "channels"
              },
              {
                "input": "output"
              },
              {
                "input": "positions"
              },
              {
                "input": "region"
              },
              {
                "input": "sample"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "output-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "output"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/make_examples-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/make_examples.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/make_examples_options.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-01/sweep/result.json"
            ]
          },
          {
            "key": "positions-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "positions"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/make_examples-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/make_examples.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/make_examples_options.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-01/sweep/result.json"
            ]
          },
          {
            "key": "distinct-output-positions",
            "severity": "error",
            "assert": {
              "op": "different",
              "refs": [
                {
                  "input": "output"
                },
                {
                  "input": "positions"
                }
              ]
            },
            "doc": "Choose different paths for these two products.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/make_examples-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/make_examples.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/make_examples_options.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-01/sweep/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "prepare",
            "label": "Collect candidate positions before partitioning",
            "doc": "Inspect the records and the accompanying metadata after the run.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "reference"
              },
              {
                "input": "reads"
              },
              {
                "input": "channels"
              },
              {
                "input": "output"
              },
              {
                "input": "positions"
              },
              {
                "input": "region"
              },
              {
                "input": "sample"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "reads"
              },
              {
                "input": "channels"
              },
              {
                "input": "output"
              },
              {
                "input": "positions"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Inspect the records and the accompanying metadata after the run.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "channels"
                    },
                    "value": "BASE_CHANNELS,insert_size"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "examples.tfrecord.gz"
                  },
                  {
                    "ref": {
                      "input": "positions"
                    },
                    "value": "positions.bin"
                  }
                ]
              },
              {
                "key": "interval",
                "doc": "Restrict processing to the short interval with its explicit sample name.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "channels"
                    },
                    "value": "BASE_CHANNELS,insert_size"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "examples.tfrecord.gz"
                  },
                  {
                    "ref": {
                      "input": "positions"
                    },
                    "value": "positions.bin"
                  },
                  {
                    "ref": {
                      "input": "region"
                    },
                    "value": "chr20:1951-2200"
                  },
                  {
                    "ref": {
                      "input": "sample"
                    },
                    "value": "fixture"
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "candidate_positions",
              "records"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/make_examples-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/make_examples.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/make_examples_options.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-01/sweep/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The native program reports progress through its diagnostic stream.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/make_examples-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/make_examples.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/make_examples_options.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-01/sweep/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read example and candidate counts and inspect input and channel errors.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/make_examples-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/make_examples.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/make_examples_options.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-01/sweep/result.json"
            ]
          },
          {
            "key": "candidate_positions",
            "label": "Candidate positions",
            "doc": "Binary positions and partition markers generated by candidate_sweep for this coordinate system.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/make_examples-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/make_examples.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/make_examples_options.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-01/sweep/result.json"
            ]
          },
          {
            "key": "records",
            "label": "Example TFRecord",
            "doc": "Read the file requested by --examples. The compressed file may contain zero records. Its .example_info.json describes the tensor layout.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/make_examples-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/make_examples.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/make_examples_options.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-01/sweep/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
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
      "id": "#somatic-tumor",
      "class": "CommandLineTool",
      "label": "Build tumor-only candidate pileups",
      "doc": "Prepare example records for downstream somatic analysis. The tumor input is required. A matched normal, when present, contributes a separate read pileup.",
      "baseCommand": [
        "taf-deepvariant",
        "make_examples_somatic",
        "--mode=calling"
      ],
      "inputs": [
        {
          "id": "reference",
          "label": "Indexed reference FASTA",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--ref",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Set the reference sequence and coordinate system used to interpret sample records.\nValue: One uncompressed FASTA with an adjacent .fai index for this form.\nIf omitted: Supply the reference used to align the sample.\nConditions: Contig names, lengths and bases must agree with the alignment and any truth or interval inputs. CRAM decoding can require these same bases.\nExample: Use reference.fa with reference.fa.fai.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ref"
          },
          "secondaryFiles": [
            {
              "pattern": ".fai",
              "required": true
            }
          ]
        },
        {
          "id": "tumor",
          "label": "Indexed tumor alignment",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--reads_tumor",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the coordinate-sorted alignment for this sample.\nValue: One BAM or CRAM with its matching BAI, CSI or CRAI index, as appropriate.\nIf omitted: Supply the alignment for this use.\nConditions: Provide the matching reference FASTA and recognizable sample read groups. The runner must stage the actual index alongside its primary file.\nExample: Use reads.bam with reads.bam.bai, or reads.cram with reads.cram.crai.",
          "taffish:cli": {
            "origin": "local",
            "long": "--reads_tumor"
          },
          "secondaryFiles": [
            {
              "pattern": ".bai",
              "required": false
            },
            {
              "pattern": "^.bai",
              "required": false
            },
            {
              "pattern": ".csi",
              "required": false
            },
            {
              "pattern": "^.csi",
              "required": false
            },
            {
              "pattern": ".crai",
              "required": false
            },
            {
              "pattern": "^.crai",
              "required": false
            }
          ]
        },
        {
          "id": "channels",
          "label": "Ordered image channels",
          "type": "string",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--channel_list",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the information encoded in each pileup image and the order of its channels.\nValue: One comma- or space-delimited string. BASE_CHANNELS expands to read base, base quality, mapping quality, strand, read support and base difference in that order.\nIf omitted: These standalone forms require an explicit channel list.\nConditions: Channel order and the resulting height and width must match the downstream model. Read the adjacent example_info.json to verify the layout.\nExample: Use BASE_CHANNELS,insert_size for seven-channel short-read examples, or BASE_CHANNELS for the six-channel multi-sample demonstration.",
          "taffish:cli": {
            "origin": "local",
            "long": "--channel_list"
          }
        },
        {
          "id": "output",
          "label": "Pileup records",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 20,
            "prefix": "--examples",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the per-candidate image tensors for these inputs.\nValue: One .tfrecord.gz output with adjacent channel metadata.\nIf omitted: Supply a destination for this task.\nConditions: Choose a writable relative path inside the job. Existing files at that destination may be replaced.\nExample: Use somatic.tfrecord.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--examples"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "region",
          "label": "Reference interval",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--regions",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Limit processing to specified parts of the reference.\nValue: A contig or a one-based inclusive interval. The native option also accepts space-separated intervals or accessible BED/BEDPE paths.\nIf omitted: The program uses its ordinary set of eligible contigs.\nConditions: Use contig names present in the FASTA and alignments. BED coordinates use a zero-based start and an exclusive end. Textual paths must already be visible to the wrapper.\nExample: Use chr20:1951-2200 for the 250-base test interval.",
          "taffish:cli": {
            "origin": "local",
            "long": "--regions"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the run messages on the captured streams.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Diagnostic log",
          "type": "File",
          "doc": "Inspect sample-name errors and the reported number of records.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "records",
          "type": "File",
          "label": "Example TFRecord",
          "doc": "Read the file requested by --examples. The compressed file may contain zero records. Its .example_info.json describes the tensor layout.",
          "outputBinding": {
            "glob": "$(inputs.output)"
          },
          "secondaryFiles": [
            {
              "pattern": ".example_info.json",
              "required": false
            }
          ]
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "All named tasks here take named files, directories or no data. Leave stdin unused."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Read the run messages on the captured streams."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect sample-name errors and the reported number of records."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "These forms cover preparing calling-mode records. Training inputs and candidate-importer settings require the native options.",
          "Other release options outside this task: --add_hp_channel, --add_supporting_other_alt_color, --aln_error_rate, --aln_gap_extend, --aln_gap_open, --aln_k, --aln_match, --aln_mismatch, --alt_aligned_pileup, --assign_phase_from_normal, --aux_fields_to_keep, --call_small_model_examples, --candidate_positions, --candidates, --channels, --checkpoint, --checkpoint_json, --confident_regions, --create_complex_alleles, --customized_classes_labeler_classes_list, --customized_classes_labeler_info_field_name, --dbg_disable_graph_pruning, --dbg_max_k, --dbg_max_num_paths, --dbg_min_base_quality, --dbg_min_edge_weight, --dbg_min_k, --dbg_min_mapq, --dbg_step_k, --denovo_regions, --deterministic_serialization, --discard_non_dna_regions, --downsample_classes, --downsample_fraction_normal, --downsample_fraction_tumor, --emit_realigned_reads, --enable_joint_realignment, --enable_methylation_aware_phasing, --enable_methylation_calling, --enable_strict_insertion_filter, --exclude_contigs_for_methylation_phasing, --exclude_regions, --exclude_variants_af_threshold, --exclude_variants_vcf_filename, --filter_low_vaf_candidates, --gvcf, --gvcf_gq_binsize, --haploid_contigs, --hp_tag_for_assembly_polishing, --hts_block_size, --include_med_dp, --keep_duplicates, --keep_legacy_allele_counter_behavior, --keep_secondary_alignments, --keep_supplementary_alignments, --kmer_size, --labeler_algorithm, --logging_every_n_candidates, --logging_level, --low_vaf_max_base_quality, --low_vaf_max_mapping_quality, --low_vaf_threshold, --max_num_mismatches, --max_read_length_to_realign, --max_reads_for_dynamic_bases_per_region, --max_reads_per_partition, --mean_coverage_per_sample, --methylation_calling_threshold, --min_alleles_to_phase, --min_base_quality, --min_mapping_quality, --multi_allelic_mode, --non_uniform_downsampling_threshold, --normalize_reads, --output_debug_info, --output_local_read_phasing, --output_phase_info, --output_phasing_error_stats, --output_sitelist, --p_error, --par_regions_bed, --parse_sam_aux_fields, --partition_size, --phase_max_candidates, --phase_reads, --pileup_image_height_normal, --pileup_image_height_tumor, --pileup_image_width, --population_vcfs, --reads_normal, --realign_all, --realign_reads, --realigner_diagnostics, --realignment_similarity_threshold, --reverse_haplotypes, --runtime_by_region, --sample_mean_coverage_on_calling_regions, --sample_name_normal, --sample_name_tumor, --select_variant_types, --sequencing_type, --shm_buffer_size, --shm_prefix, --skip_pileup_image_generation, --small_model_call_multiallelics, --small_model_emit_all_candidates, --small_model_indel_gq_threshold, --small_model_inference_batch_size, --small_model_snp_gq_threshold, --small_model_vaf_context_window_size, --sort_by_alt_allele_support, --sort_by_haplotypes, --split_skip_reads, --stream_examples, --task, --track_ref_reads, --trained_small_model_path, --training_random_emit_ref_sites, --trim_reads_for_pileup, --truth_variants, --types_to_alt_align, --use_allele_frequency, --use_fast_pass_aligner, --use_non_uniform_downsampling, --use_original_quality_scores, --use_ref_for_cram, --use_rejected_alleles, --variant_caller, --vsc_max_fraction_indels_for_non_target_sample, --vsc_max_fraction_snps_for_non_target_sample, --vsc_min_count_indels, --vsc_min_count_snps, --vsc_min_fraction_indels, --vsc_min_fraction_multiplier, --vsc_min_fraction_snps, --vsc_min_indel_fraction_for_large_indels, --vsc_min_indel_fraction_for_small_indels, --vsc_small_indel_threshold, --write_run_info, --write_small_model_examples, --ws_max_num_supporting_reads, --ws_max_window_size, --ws_min_base_quality, --ws_min_mapq, --ws_min_num_supporting_reads, --ws_min_windows_distance, --ws_region_expansion_in_bp, --ws_use_window_selector_model, --ws_window_selector_model."
        ],
        "missingOutputs": [],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/make_examples_somatic-full/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The recorded synthetic job or native query reached the fixed CPU executable. Read the receipt for its exact scope and native exit."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/jobs-03/somatic-tumor--prepare--minimal/result.json"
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
                "input": "reference"
              },
              {
                "input": "tumor"
              },
              {
                "input": "channels"
              },
              {
                "input": "output"
              },
              {
                "input": "region"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "output-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "output"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/make_examples_somatic-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/make_examples_somatic.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/make_examples_somatic.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-01/tumor/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "prepare",
            "label": "Build tumor-only candidate pileups",
            "doc": "Use distinct sample identities in the matched inputs. The result is a file of examples for the next stage.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "reference"
              },
              {
                "input": "tumor"
              },
              {
                "input": "channels"
              },
              {
                "input": "output"
              },
              {
                "input": "region"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "tumor"
              },
              {
                "input": "channels"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use distinct sample identities in the matched inputs. The result is a file of examples for the next stage.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "tumor"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "channels"
                    },
                    "value": "BASE_CHANNELS"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "somatic.tfrecord.gz"
                  }
                ]
              },
              {
                "key": "interval",
                "doc": "Limit the input to the tested interval.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "tumor"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "channels"
                    },
                    "value": "BASE_CHANNELS"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "somatic.tfrecord.gz"
                  },
                  {
                    "ref": {
                      "input": "region"
                    },
                    "value": "chr20:1951-2200"
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "records"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/make_examples_somatic-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/make_examples_somatic.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/make_examples_somatic.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-01/tumor/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the run messages on the captured streams.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/make_examples_somatic-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/make_examples_somatic.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/make_examples_somatic.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-01/tumor/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect sample-name errors and the reported number of records.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/make_examples_somatic-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/make_examples_somatic.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/make_examples_somatic.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-01/tumor/result.json"
            ]
          },
          {
            "key": "records",
            "label": "Example TFRecord",
            "doc": "Read the file requested by --examples. The compressed file may contain zero records. Its .example_info.json describes the tensor layout.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/make_examples_somatic-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/make_examples_somatic.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/make_examples_somatic.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-01/tumor/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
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
      "id": "#somatic-paired",
      "class": "CommandLineTool",
      "label": "Build tumor and normal pileups",
      "doc": "Prepare example records for downstream somatic analysis. The tumor input is required. A matched normal, when present, contributes a separate read pileup.",
      "baseCommand": [
        "taf-deepvariant",
        "make_examples_somatic",
        "--mode=calling"
      ],
      "inputs": [
        {
          "id": "reference",
          "label": "Indexed reference FASTA",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--ref",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Set the reference sequence and coordinate system used to interpret sample records.\nValue: One uncompressed FASTA with an adjacent .fai index for this form.\nIf omitted: Supply the reference used to align the sample.\nConditions: Contig names, lengths and bases must agree with the alignment and any truth or interval inputs. CRAM decoding can require these same bases.\nExample: Use reference.fa with reference.fa.fai.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ref"
          },
          "secondaryFiles": [
            {
              "pattern": ".fai",
              "required": true
            }
          ]
        },
        {
          "id": "tumor",
          "label": "Indexed tumor alignment",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--reads_tumor",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the coordinate-sorted alignment for this sample.\nValue: One BAM or CRAM with its matching BAI, CSI or CRAI index, as appropriate.\nIf omitted: Supply the alignment for this use.\nConditions: Provide the matching reference FASTA and recognizable sample read groups. The runner must stage the actual index alongside its primary file.\nExample: Use reads.bam with reads.bam.bai, or reads.cram with reads.cram.crai.",
          "taffish:cli": {
            "origin": "local",
            "long": "--reads_tumor"
          },
          "secondaryFiles": [
            {
              "pattern": ".bai",
              "required": false
            },
            {
              "pattern": "^.bai",
              "required": false
            },
            {
              "pattern": ".csi",
              "required": false
            },
            {
              "pattern": "^.csi",
              "required": false
            },
            {
              "pattern": ".crai",
              "required": false
            },
            {
              "pattern": "^.crai",
              "required": false
            }
          ]
        },
        {
          "id": "normal",
          "label": "Indexed matched-normal alignment",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 15,
            "prefix": "--reads_normal",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the coordinate-sorted alignment for this sample.\nValue: One BAM or CRAM with its matching BAI, CSI or CRAI index, as appropriate.\nIf omitted: Supply the alignment for this use.\nConditions: Provide the matching reference FASTA and recognizable sample read groups. The runner must stage the actual index alongside its primary file.\nExample: Use reads.bam with reads.bam.bai, or reads.cram with reads.cram.crai.",
          "taffish:cli": {
            "origin": "local",
            "long": "--reads_normal"
          },
          "secondaryFiles": [
            {
              "pattern": ".bai",
              "required": false
            },
            {
              "pattern": "^.bai",
              "required": false
            },
            {
              "pattern": ".csi",
              "required": false
            },
            {
              "pattern": "^.csi",
              "required": false
            },
            {
              "pattern": ".crai",
              "required": false
            },
            {
              "pattern": "^.crai",
              "required": false
            }
          ]
        },
        {
          "id": "channels",
          "label": "Ordered image channels",
          "type": "string",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--channel_list",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the information encoded in each pileup image and the order of its channels.\nValue: One comma- or space-delimited string. BASE_CHANNELS expands to read base, base quality, mapping quality, strand, read support and base difference in that order.\nIf omitted: These standalone forms require an explicit channel list.\nConditions: Channel order and the resulting height and width must match the downstream model. Read the adjacent example_info.json to verify the layout.\nExample: Use BASE_CHANNELS,insert_size for seven-channel short-read examples, or BASE_CHANNELS for the six-channel multi-sample demonstration.",
          "taffish:cli": {
            "origin": "local",
            "long": "--channel_list"
          }
        },
        {
          "id": "output",
          "label": "Pileup records",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 25,
            "prefix": "--examples",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the per-candidate image tensors for these inputs.\nValue: One .tfrecord.gz output with adjacent channel metadata.\nIf omitted: Supply a destination for this task.\nConditions: Choose a writable relative path inside the job. Existing files at that destination may be replaced.\nExample: Use somatic.tfrecord.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--examples"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "region",
          "label": "Reference interval",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--regions",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Limit processing to specified parts of the reference.\nValue: A contig or a one-based inclusive interval. The native option also accepts space-separated intervals or accessible BED/BEDPE paths.\nIf omitted: The program uses its ordinary set of eligible contigs.\nConditions: Use contig names present in the FASTA and alignments. BED coordinates use a zero-based start and an exclusive end. Textual paths must already be visible to the wrapper.\nExample: Use chr20:1951-2200 for the 250-base test interval.",
          "taffish:cli": {
            "origin": "local",
            "long": "--regions"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the run messages on the captured streams.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Diagnostic log",
          "type": "File",
          "doc": "Inspect sample-name errors and the reported number of records.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "records",
          "type": "File",
          "label": "Example TFRecord",
          "doc": "Read the file requested by --examples. The compressed file may contain zero records. Its .example_info.json describes the tensor layout.",
          "outputBinding": {
            "glob": "$(inputs.output)"
          },
          "secondaryFiles": [
            {
              "pattern": ".example_info.json",
              "required": false
            }
          ]
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "All named tasks here take named files, directories or no data. Leave stdin unused."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Read the run messages on the captured streams."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect sample-name errors and the reported number of records."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "These forms cover preparing calling-mode records. Training inputs and candidate-importer settings require the native options.",
          "Other release options outside this task: --add_hp_channel, --add_supporting_other_alt_color, --aln_error_rate, --aln_gap_extend, --aln_gap_open, --aln_k, --aln_match, --aln_mismatch, --alt_aligned_pileup, --assign_phase_from_normal, --aux_fields_to_keep, --call_small_model_examples, --candidate_positions, --candidates, --channels, --checkpoint, --checkpoint_json, --confident_regions, --create_complex_alleles, --customized_classes_labeler_classes_list, --customized_classes_labeler_info_field_name, --dbg_disable_graph_pruning, --dbg_max_k, --dbg_max_num_paths, --dbg_min_base_quality, --dbg_min_edge_weight, --dbg_min_k, --dbg_min_mapq, --dbg_step_k, --denovo_regions, --deterministic_serialization, --discard_non_dna_regions, --downsample_classes, --downsample_fraction_normal, --downsample_fraction_tumor, --emit_realigned_reads, --enable_joint_realignment, --enable_methylation_aware_phasing, --enable_methylation_calling, --enable_strict_insertion_filter, --exclude_contigs_for_methylation_phasing, --exclude_regions, --exclude_variants_af_threshold, --exclude_variants_vcf_filename, --filter_low_vaf_candidates, --gvcf, --gvcf_gq_binsize, --haploid_contigs, --hp_tag_for_assembly_polishing, --hts_block_size, --include_med_dp, --keep_duplicates, --keep_legacy_allele_counter_behavior, --keep_secondary_alignments, --keep_supplementary_alignments, --kmer_size, --labeler_algorithm, --logging_every_n_candidates, --logging_level, --low_vaf_max_base_quality, --low_vaf_max_mapping_quality, --low_vaf_threshold, --max_num_mismatches, --max_read_length_to_realign, --max_reads_for_dynamic_bases_per_region, --max_reads_per_partition, --mean_coverage_per_sample, --methylation_calling_threshold, --min_alleles_to_phase, --min_base_quality, --min_mapping_quality, --multi_allelic_mode, --non_uniform_downsampling_threshold, --normalize_reads, --output_debug_info, --output_local_read_phasing, --output_phase_info, --output_phasing_error_stats, --output_sitelist, --p_error, --par_regions_bed, --parse_sam_aux_fields, --partition_size, --phase_max_candidates, --phase_reads, --pileup_image_height_normal, --pileup_image_height_tumor, --pileup_image_width, --population_vcfs, --realign_all, --realign_reads, --realigner_diagnostics, --realignment_similarity_threshold, --reverse_haplotypes, --runtime_by_region, --sample_mean_coverage_on_calling_regions, --sample_name_normal, --sample_name_tumor, --select_variant_types, --sequencing_type, --shm_buffer_size, --shm_prefix, --skip_pileup_image_generation, --small_model_call_multiallelics, --small_model_emit_all_candidates, --small_model_indel_gq_threshold, --small_model_inference_batch_size, --small_model_snp_gq_threshold, --small_model_vaf_context_window_size, --sort_by_alt_allele_support, --sort_by_haplotypes, --split_skip_reads, --stream_examples, --task, --track_ref_reads, --trained_small_model_path, --training_random_emit_ref_sites, --trim_reads_for_pileup, --truth_variants, --types_to_alt_align, --use_allele_frequency, --use_fast_pass_aligner, --use_non_uniform_downsampling, --use_original_quality_scores, --use_ref_for_cram, --use_rejected_alleles, --variant_caller, --vsc_max_fraction_indels_for_non_target_sample, --vsc_max_fraction_snps_for_non_target_sample, --vsc_min_count_indels, --vsc_min_count_snps, --vsc_min_fraction_indels, --vsc_min_fraction_multiplier, --vsc_min_fraction_snps, --vsc_min_indel_fraction_for_large_indels, --vsc_min_indel_fraction_for_small_indels, --vsc_small_indel_threshold, --write_run_info, --write_small_model_examples, --ws_max_num_supporting_reads, --ws_max_window_size, --ws_min_base_quality, --ws_min_mapq, --ws_min_num_supporting_reads, --ws_min_windows_distance, --ws_region_expansion_in_bp, --ws_use_window_selector_model, --ws_window_selector_model."
        ],
        "missingOutputs": [],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/make_examples_somatic-full/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The recorded synthetic job or native query reached the fixed CPU executable. Read the receipt for its exact scope and native exit."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/jobs-03/somatic-paired--prepare--minimal/result.json"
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
                "input": "reference"
              },
              {
                "input": "tumor"
              },
              {
                "input": "normal"
              },
              {
                "input": "channels"
              },
              {
                "input": "output"
              },
              {
                "input": "region"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "output-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "output"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/make_examples_somatic-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/make_examples_somatic.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/make_examples_somatic.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-01/pair/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "prepare",
            "label": "Build tumor and normal pileups",
            "doc": "Use distinct sample identities in the matched inputs. The result is a file of examples for the next stage.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "reference"
              },
              {
                "input": "tumor"
              },
              {
                "input": "channels"
              },
              {
                "input": "output"
              },
              {
                "input": "normal"
              },
              {
                "input": "region"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "tumor"
              },
              {
                "input": "channels"
              },
              {
                "input": "output"
              },
              {
                "input": "normal"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use distinct sample identities in the matched inputs. The result is a file of examples for the next stage.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "tumor"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "channels"
                    },
                    "value": "BASE_CHANNELS"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "somatic.tfrecord.gz"
                  },
                  {
                    "ref": {
                      "input": "normal"
                    },
                    "value": {
                      "class": "File",
                      "location": "control.bam"
                    }
                  }
                ]
              },
              {
                "key": "interval",
                "doc": "Limit the input to the tested interval.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "tumor"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "channels"
                    },
                    "value": "BASE_CHANNELS"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "somatic.tfrecord.gz"
                  },
                  {
                    "ref": {
                      "input": "normal"
                    },
                    "value": {
                      "class": "File",
                      "location": "control.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "region"
                    },
                    "value": "chr20:1951-2200"
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "records"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/make_examples_somatic-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/make_examples_somatic.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/make_examples_somatic.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-01/pair/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the run messages on the captured streams.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/make_examples_somatic-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/make_examples_somatic.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/make_examples_somatic.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-01/pair/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect sample-name errors and the reported number of records.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/make_examples_somatic-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/make_examples_somatic.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/make_examples_somatic.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-01/pair/result.json"
            ]
          },
          {
            "key": "records",
            "label": "Example TFRecord",
            "doc": "Read the file requested by --examples. The compressed file may contain zero records. Its .example_info.json describes the tensor layout.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/make_examples_somatic-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/make_examples_somatic.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/make_examples_somatic.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-01/pair/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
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
      "id": "#multisample-examples",
      "class": "CommandLineTool",
      "label": "Prepare examples from multiple samples",
      "doc": "Pass an ordered list of samples through a native Abseil flagfile. The first sample is primary. The program writes separate role-numbered TFRecords under the requested stem.",
      "baseCommand": [
        "taf-deepvariant",
        "multisample_make_examples",
        "--mode=calling"
      ],
      "inputs": [
        {
          "id": "reference",
          "label": "Indexed reference FASTA",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--ref",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Set the reference sequence and coordinate system used to interpret sample records.\nValue: One uncompressed FASTA with an adjacent .fai index for this form.\nIf omitted: Supply the reference used to align the sample.\nConditions: Contig names, lengths and bases must agree with the alignment and any truth or interval inputs. CRAM decoding can require these same bases.\nExample: Use reference.fa with reference.fa.fai.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ref"
          },
          "secondaryFiles": [
            {
              "pattern": ".fai",
              "required": true
            }
          ]
        },
        {
          "id": "samples",
          "label": "Sample grouping flagfile",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--flagfile",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Provide the ordered multi-sample read groups with their native delimiter preserved.\nValue: A local UTF-8 Abseil flagfile. Use one flag per line, for example --reads=/data/case.bam;/data/control.bam. Commas group several alignments of the same sample within one entry.\nIf omitted: Supply the sample groups for this task.\nConditions: Each absolute data path and index named in the file must already be visible under a directory mounted by the TAFFISH wrapper. Use distinct sample identities. Any semicolon-separated companion list must have the same number of entries as --reads.\nExample: Use samples.flags with a --reads line for the two indexed BAMs and optional --sample_names=fixture;control.",
          "taffish:cli": {
            "origin": "local",
            "long": "--flagfile"
          }
        },
        {
          "id": "channels",
          "label": "Ordered image channels",
          "type": "string",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--channel_list",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the information encoded in each pileup image and the order of its channels.\nValue: One comma- or space-delimited string. BASE_CHANNELS expands to read base, base quality, mapping quality, strand, read support and base difference in that order.\nIf omitted: These standalone forms require an explicit channel list.\nConditions: Channel order and the resulting height and width must match the downstream model. Read the adjacent example_info.json to verify the layout.\nExample: Use BASE_CHANNELS,insert_size for seven-channel short-read examples, or BASE_CHANNELS for the six-channel multi-sample demonstration.",
          "taffish:cli": {
            "origin": "local",
            "long": "--channel_list"
          }
        },
        {
          "id": "output",
          "label": "Output filename stem",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 20,
            "prefix": "--examples",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Name the base used for role-specific TFRecord outputs.\nValue: An unsharded .tfrecord.gz name. For joint.tfrecord.gz the first and second sample outputs are joint_0.tfrecord.gz and joint_1.tfrecord.gz.\nIf omitted: Supply a destination for this task.\nConditions: Choose a writable relative path inside the job. Existing files at that destination may be replaced.\nExample: Use joint.tfrecord.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--examples"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "region",
          "label": "Reference interval",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--regions",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Limit processing to specified parts of the reference.\nValue: A contig or a one-based inclusive interval. The native option also accepts space-separated intervals or accessible BED/BEDPE paths.\nIf omitted: The program uses its ordinary set of eligible contigs.\nConditions: Use contig names present in the FASTA and alignments. BED coordinates use a zero-based start and an exclusive end. Textual paths must already be visible to the wrapper.\nExample: Use chr20:1951-2200 for the 250-base test interval.",
          "taffish:cli": {
            "origin": "local",
            "long": "--regions"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The data records are written to the job directory.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Diagnostic log",
          "type": "File",
          "doc": "Inspect per-sample setup and record counts. Duplicate sample names and mismatched list lengths are rejected.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "roles",
          "label": "Role-numbered records",
          "doc": "One record file per sample role in the tested single-shard mode. A member can be empty.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": "*_*.tfrecord.gz"
          }
        },
        {
          "id": "metadata",
          "type": "File",
          "label": "Image layout",
          "doc": "The common .example_info.json records the image shape and channel order.",
          "outputBinding": {
            "glob": "*.example_info.json"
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
          "doc": "The data records are written to the job directory."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect per-sample setup and record counts. Duplicate sample names and mismatched list lengths are rejected."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The native flagfile supplies the ordered --reads group and any matched --sample_names or --pileup_image_heights. Automatic staging of paths written inside a flagfile is unavailable.",
          "Other release options outside this task: --add_hp_channel, --add_supporting_other_alt_color, --aln_error_rate, --aln_gap_extend, --aln_gap_open, --aln_k, --aln_match, --aln_mismatch, --alt_aligned_pileup, --assign_phase_from_normal, --aux_fields_to_keep, --call_small_model_examples, --candidates, --channels, --checkpoint, --checkpoint_json, --confident_regions, --create_complex_alleles, --customized_classes_labeler_classes_list, --customized_classes_labeler_info_field_name, --dbg_disable_graph_pruning, --dbg_max_k, --dbg_max_num_paths, --dbg_min_base_quality, --dbg_min_edge_weight, --dbg_min_k, --dbg_min_mapq, --dbg_step_k, --denovo_regions, --deterministic_serialization, --discard_non_dna_regions, --downsample_classes, --downsample_fractions, --emit_realigned_reads, --enable_joint_realignment, --enable_methylation_aware_phasing, --enable_methylation_calling, --enable_strict_insertion_filter, --exclude_contigs_for_methylation_phasing, --exclude_regions, --exclude_variants_af_threshold, --exclude_variants_vcf_filename, --filter_low_vaf_candidates, --gvcf, --gvcf_gq_binsize, --haploid_contigs, --hp_tag_for_assembly_polishing, --hts_block_size, --include_med_dp, --keep_duplicates, --keep_legacy_allele_counter_behavior, --keep_secondary_alignments, --keep_supplementary_alignments, --kmer_size, --labeler_algorithm, --logging_every_n_candidates, --logging_level, --low_vaf_max_base_quality, --low_vaf_max_mapping_quality, --low_vaf_threshold, --max_num_mismatches, --max_read_length_to_realign, --max_reads_for_dynamic_bases_per_region, --max_reads_per_partition, --mean_coverage_per_sample, --methylation_calling_threshold, --min_alleles_to_phase, --min_base_quality, --min_mapping_quality, --multi_allelic_mode, --non_uniform_downsampling_threshold, --normalize_reads, --output_debug_info, --output_local_read_phasing, --output_phase_info, --output_phasing_error_stats, --output_sitelist, --p_error, --par_regions_bed, --parse_sam_aux_fields, --partition_size, --phase_max_candidates, --phase_reads, --pileup_image_width, --population_vcfs, --realign_all, --realign_reads, --realigner_diagnostics, --realignment_similarity_threshold, --reverse_haplotypes, --runtime_by_region, --sample_mean_coverage_on_calling_regions, --select_variant_types, --sequencing_type, --shm_buffer_size, --shm_prefix, --skip_pileup_image_generation, --small_model_call_multiallelics, --small_model_emit_all_candidates, --small_model_indel_gq_threshold, --small_model_inference_batch_size, --small_model_snp_gq_threshold, --small_model_vaf_context_window_size, --sort_by_alt_allele_support, --sort_by_haplotypes, --split_skip_reads, --stream_examples, --task, --track_ref_reads, --training_random_emit_ref_sites, --trim_reads_for_pileup, --truth_variants, --types_to_alt_align, --use_allele_frequency, --use_fast_pass_aligner, --use_non_uniform_downsampling, --use_original_quality_scores, --use_ref_for_cram, --use_rejected_alleles, --variant_caller, --vsc_max_fraction_indels_for_non_target_sample, --vsc_max_fraction_snps_for_non_target_sample, --vsc_min_count_indels, --vsc_min_count_snps, --vsc_min_fraction_indels, --vsc_min_fraction_multiplier, --vsc_min_fraction_snps, --vsc_min_indel_fraction_for_large_indels, --vsc_min_indel_fraction_for_small_indels, --vsc_small_indel_threshold, --write_run_info, --write_small_model_examples, --ws_max_num_supporting_reads, --ws_max_window_size, --ws_min_base_quality, --ws_min_mapq, --ws_min_num_supporting_reads, --ws_min_windows_distance, --ws_region_expansion_in_bp, --ws_use_window_selector_model, --ws_window_selector_model."
        ],
        "missingOutputs": [
          "The form collects top-level unsharded results. Changed naming or nested destinations need separate retrieval."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/multisample_make_examples-full/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The recorded synthetic job or native query reached the fixed CPU executable. Read the receipt for its exact scope and native exit."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/jobs-03/multisample-examples--joint--minimal/result.json"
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
                "input": "reference"
              },
              {
                "input": "samples"
              },
              {
                "input": "channels"
              },
              {
                "input": "output"
              },
              {
                "input": "region"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "output-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "output"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/multisample_make_examples-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/multisample_make_examples.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/multisample_make_examples.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-01/multi/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "joint",
            "label": "Prepare examples from multiple samples",
            "doc": "Prepare a native flagfile with two aligned, indexed samples visible to the same job. Inspect both numbered outputs.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "reference"
              },
              {
                "input": "samples"
              },
              {
                "input": "channels"
              },
              {
                "input": "output"
              },
              {
                "input": "region"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "samples"
              },
              {
                "input": "channels"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare a native flagfile with two aligned, indexed samples visible to the same job. Inspect both numbered outputs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "samples"
                    },
                    "value": {
                      "class": "File",
                      "location": "samples.flags"
                    }
                  },
                  {
                    "ref": {
                      "input": "channels"
                    },
                    "value": "BASE_CHANNELS"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "joint.tfrecord.gz"
                  }
                ]
              },
              {
                "key": "interval",
                "doc": "Build joint examples at the test interval.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "samples"
                    },
                    "value": {
                      "class": "File",
                      "location": "samples.flags"
                    }
                  },
                  {
                    "ref": {
                      "input": "channels"
                    },
                    "value": "BASE_CHANNELS"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "joint.tfrecord.gz"
                  },
                  {
                    "ref": {
                      "input": "region"
                    },
                    "value": "chr20:1951-2200"
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "roles",
              "metadata"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/multisample_make_examples-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/multisample_make_examples.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/multisample_make_examples.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-01/multi/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The data records are written to the job directory.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/multisample_make_examples-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/multisample_make_examples.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/multisample_make_examples.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-01/multi/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect per-sample setup and record counts. Duplicate sample names and mismatched list lengths are rejected.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/multisample_make_examples-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/multisample_make_examples.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/multisample_make_examples.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-01/multi/result.json"
            ]
          },
          {
            "key": "roles",
            "label": "Role-numbered records",
            "doc": "One record file per sample role in the tested single-shard mode. A member can be empty.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/multisample_make_examples-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/multisample_make_examples.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/multisample_make_examples.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-01/multi/result.json"
            ]
          },
          {
            "key": "metadata",
            "label": "Image layout",
            "doc": "The common .example_info.json records the image shape and channel order.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/multisample_make_examples-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/multisample_make_examples.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/multisample_make_examples.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-01/multi/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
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
      "id": "#score-examples",
      "class": "CommandLineTool",
      "label": "Score short-read WGS pileup examples",
      "doc": "Use the release's packaged WGS model to score prepared candidate tensors. The output is a serialized stream of CallVariantsOutput messages for postprocessing.",
      "baseCommand": [
        "taf-deepvariant",
        "call_variants",
        "--checkpoint=/opt/models/wgs"
      ],
      "inputs": [
        {
          "id": "examples",
          "label": "Candidate image records",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--examples",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read serialized TensorFlow Example records produced by make_examples.\nValue: One unsharded gzip-compressed TFRecord file for this form.\nIf omitted: Supply the record file.\nConditions: Use examples from the corresponding reference and channel layout. Keep the matching .example_info.json alongside it when available.\nExample: Use examples.tfrecord.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--examples"
          },
          "secondaryFiles": [
            {
              "pattern": ".example_info.json",
              "required": false
            }
          ]
        },
        {
          "id": "output",
          "label": "Prediction shard basename",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--outfile",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the base name for the dynamically numbered writer shards.\nValue: A name ending in .tfrecord.gz. With one writer, scores.tfrecord.gz becomes scores-00000-of-00001.tfrecord.gz.\nIf omitted: Supply a destination for this task.\nConditions: Choose a writable relative path inside the job. Existing files at that destination may be replaced.\nExample: Use scores.tfrecord.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outfile"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "batch",
          "label": "Inference batch size",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--batch_size"
          },
          "doc": "Purpose: Control how many pileups are passed to the model together.\nValue: An integer count.\nIf omitted: The native default is 1024.\nConditions: Match the available memory and CPU allocation.\nExample: Use 1 for the tiny fixture.",
          "taffish:cli": {
            "origin": "local",
            "long": "--batch_size"
          }
        },
        {
          "id": "readers",
          "label": "Input readers",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--num_readers"
          },
          "doc": "Purpose: Control how many readers load TFRecord examples.\nValue: An integer count.\nIf omitted: The native default is eight.\nConditions: Match the available memory and CPU allocation.\nExample: Use 1 for the tiny fixture.",
          "taffish:cli": {
            "origin": "local",
            "long": "--num_readers"
          }
        },
        {
          "id": "writers",
          "label": "Prediction writers",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--writer_threads"
          },
          "doc": "Purpose: Choose how many writers produce the output shards.\nValue: An integer count. Zero requests automatic selection.\nIf omitted: Zero is the native default and chooses the number automatically. CPU inference uses one writer in automatic mode.\nConditions: Each writer produces its own shard.\nExample: Use 1 for the tiny fixture.",
          "taffish:cli": {
            "origin": "local",
            "long": "--writer_threads"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Model progress and diagnostics are captured.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Diagnostic log",
          "type": "File",
          "doc": "Read how many examples were predicted. An empty input can successfully produce an empty shard.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "predictions",
          "label": "Prediction shards",
          "doc": "Collect top-level numbered TFRecord shards, including an empty shard when no full-model examples reach inference.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": "*-of-*.tfrecord.gz"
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
          "doc": "Model progress and diagnostics are captured."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read how many examples were predicted. An empty input can successfully produce an empty shard."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "This form selects the packaged WGS model. Use the native executable for a different checkpoint, accelerator or streaming mode.",
          "Other release options outside this task: --activation_layers, --allow_empty_examples, --config_string, --debugging_true_label_mode, --execution_hardware, --include_debug_info, --kmp_blocktime, --limit, --logging_level, --max_batches, --num_input_shards, --shm_prefix, --stream_examples."
        ],
        "missingOutputs": [
          "The collection pattern covers top-level conventional .tfrecord.gz shards."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/call_variants-full/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The recorded synthetic job or native query reached the fixed CPU executable. Read the receipt for its exact scope and native exit."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/jobs-03/score-examples--score--minimal/result.json"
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
                "input": "examples"
              },
              {
                "input": "output"
              },
              {
                "input": "batch"
              },
              {
                "input": "readers"
              },
              {
                "input": "writers"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "output-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "output"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/call_variants-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/call_variants.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/call_variants.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-02/inference/result.json"
            ]
          },
          {
            "key": "range-batch",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "batch"
              },
              "value": 1
            },
            "doc": "Use a supported count for inference batch size.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/call_variants-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/call_variants.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/call_variants.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-02/inference/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "batch"
              }
            }
          },
          {
            "key": "range-readers",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "readers"
              },
              "value": 1
            },
            "doc": "Use a supported count for input readers.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/call_variants-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/call_variants.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/call_variants.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-02/inference/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "readers"
              }
            }
          },
          {
            "key": "range-writers",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "writers"
              },
              "value": 0
            },
            "doc": "Use a supported count for prediction writers.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/call_variants-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/call_variants.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/call_variants.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-02/inference/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "writers"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "score",
            "label": "Score WGS candidate examples",
            "doc": "The input uses the packaged WGS shape and channels. Read the numbered prediction files after the run.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "examples"
              },
              {
                "input": "output"
              },
              {
                "input": "batch"
              },
              {
                "input": "readers"
              },
              {
                "input": "writers"
              }
            ],
            "common": [
              {
                "input": "examples"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The input uses the packaged WGS shape and channels. Read the numbered prediction files after the run.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "examples"
                    },
                    "value": {
                      "class": "File",
                      "location": "examples.tfrecord.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "scores.tfrecord.gz"
                  }
                ]
              },
              {
                "key": "small-batch",
                "doc": "Score a single record per batch with one input reader and one output writer.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "examples"
                    },
                    "value": {
                      "class": "File",
                      "location": "examples.tfrecord.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "scores.tfrecord.gz"
                  },
                  {
                    "ref": {
                      "input": "batch"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "readers"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "writers"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "predictions"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/call_variants-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/call_variants.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/call_variants.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-02/inference/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Model progress and diagnostics are captured.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/call_variants-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/call_variants.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/call_variants.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-02/inference/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read how many examples were predicted. An empty input can successfully produce an empty shard.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/call_variants-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/call_variants.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/call_variants.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-02/inference/result.json"
            ]
          },
          {
            "key": "predictions",
            "label": "Prediction shards",
            "doc": "Collect top-level numbered TFRecord shards, including an empty shard when no full-model examples reach inference.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/call_variants-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/call_variants.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/call_variants.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-02/inference/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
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
      "id": "#postprocess-vcf",
      "class": "CommandLineTool",
      "label": "Convert prediction shards to a VCF",
      "doc": "Collect the entire set of CallVariantsOutput shards, reconcile candidate alleles and write final per-sample records. An explicit native shard specification identifies all members.",
      "baseCommand": [
        "taf-deepvariant",
        "postprocess_variants"
      ],
      "inputs": [
        {
          "id": "reference",
          "label": "Indexed reference FASTA",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--ref",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Set the reference sequence and coordinate system used to interpret sample records.\nValue: One uncompressed FASTA with an adjacent .fai index for this form.\nIf omitted: Supply the reference used to align the sample.\nConditions: Contig names, lengths and bases must agree with the alignment and any truth or interval inputs. CRAM decoding can require these same bases.\nExample: Use reference.fa with reference.fa.fai.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ref"
          },
          "secondaryFiles": [
            {
              "pattern": ".fai",
              "required": true
            }
          ]
        },
        {
          "id": "scores",
          "label": "Prediction shard specification",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--flagfile",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Point the native reader to the full set of inference shards.\nValue: One UTF-8 Abseil flagfile containing an --infile line. Use the native @ count, for example --infile=/data/scores@1.tfrecord.gz for scores-00000-of-00001.tfrecord.gz.\nIf omitted: Supply a flagfile naming the prediction series.\nConditions: The shard files must already be visible at those paths in the wrapper. The name of an individual numbered shard in place of the series can trigger a multiple-pattern error.\nExample: Use scores.flags with the absolute native shard specification.",
          "taffish:cli": {
            "origin": "local",
            "long": "--flagfile"
          }
        },
        {
          "id": "output",
          "label": "variant VCF",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 15,
            "prefix": "--outfile",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write one row per reported variant site and a genotype column for the sample.\nValue: A VCF filename. Use the .vcf.gz suffix for BGZF compression and the associated index.\nIf omitted: Supply a destination for this task.\nConditions: Choose a writable relative path inside the job. Existing files at that destination may be replaced.\nExample: Use calls.vcf.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outfile"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "cpus",
          "label": "Postprocessing workers",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--cpus"
          },
          "doc": "Purpose: Set the CPU worker count for postprocessing.\nValue: A nonnegative integer. Values below two disable parallel processing.\nIf omitted: The standalone executable defaults to eight.\nConditions: The top-level driver can pass a different value from its shard settings.\nExample: Use 1 for the tiny prediction series.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cpus"
          }
        },
        {
          "id": "sample",
          "label": "Sample name for output",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--sample_name",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the sample identifier carried by the records or the resulting VCF.\nValue: A single sample name.\nIf omitted: The program first tries the prediction records and then the nonvariant records for the sample name.\nConditions: Use an identifier suitable for a VCF sample column and consistent with the sample being processed.\nExample: Use fixture for the synthetic read group.",
          "taffish:cli": {
            "origin": "local",
            "long": "--sample_name"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the native run summary.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Diagnostic log",
          "type": "File",
          "doc": "Inspect stderr for filename-pattern, model and index errors.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "variants",
          "type": "File",
          "label": "Variant VCF",
          "doc": "Read the sample column using each row's FORMAT keys. In the test fixture the heterozygous SNP has GT 0/1 and depth 48.",
          "outputBinding": {
            "glob": "$(inputs.output)"
          },
          "secondaryFiles": [
            {
              "pattern": ".tbi",
              "required": false
            },
            {
              "pattern": ".csi",
              "required": false
            }
          ]
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "All named tasks here take named files, directories or no data. Leave stdin unused."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Read the native run summary."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr for filename-pattern, model and index errors."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "The native flagfile supplies the sharded --infile specification. If a small model also made calls, provide the matching --small_model_cvo_records in that file.",
          "Other release options outside this task: --checkpoint_json, --cnn_homref_call_min_gq, --debug_output_all_candidates, --disable_haplotype_resolution, --group_variants, --gvcf_outfile, --haploid_contigs, --logging_level, --multi_allelic_qual_filter, --multiallelic_mode, --nonvariant_site_tfrecord_path, --num_partitions, --only_keep_pass, --par_regions_bed, --phased_reads_corrected_output_path, --phased_reads_input_path, --phased_reads_switches_output_path, --pon_filtering, --process_somatic, --qual_filter, --regions, --resolve_call_variants_outputs_by_model, --small_model_gq_threshold, --use_multiallelic_model, --vcf_stats_report."
        ],
        "missingOutputs": [],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/postprocess_variants-full/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The recorded synthetic job or native query reached the fixed CPU executable. Read the receipt for its exact scope and native exit."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/jobs-03/postprocess-vcf--convert--minimal/result.json"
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
                "input": "reference"
              },
              {
                "input": "scores"
              },
              {
                "input": "output"
              },
              {
                "input": "cpus"
              },
              {
                "input": "sample"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "output-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "output"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/postprocess_variants-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/postprocess_variants.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/postprocess_variants.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-02/final-vcf/container/stderr"
            ]
          },
          {
            "key": "nonnegative-cpus",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "cpus"
              },
              "value": 0
            },
            "doc": "Use a nonnegative worker count.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/postprocess_variants-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/postprocess_variants.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/postprocess_variants.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-02/final-vcf/container/stderr"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "cpus"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "convert",
            "label": "Convert prediction shards to a VCF",
            "doc": "Supply all scored shards from the same run. Inspect the output VCF header and genotypes.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "reference"
              },
              {
                "input": "scores"
              },
              {
                "input": "output"
              },
              {
                "input": "cpus"
              },
              {
                "input": "sample"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "scores"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply all scored shards from the same run. Inspect the output VCF header and genotypes.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "scores"
                    },
                    "value": {
                      "class": "File",
                      "location": "scores.flags"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "stages.vcf.gz"
                  }
                ]
              },
              {
                "key": "serial",
                "doc": "Use one CPU and supply the fallback sample name.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "scores"
                    },
                    "value": {
                      "class": "File",
                      "location": "scores.flags"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "stages.vcf.gz"
                  },
                  {
                    "ref": {
                      "input": "cpus"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "sample"
                    },
                    "value": "fixture"
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "variants"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/postprocess_variants-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/postprocess_variants.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/postprocess_variants.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-02/final-vcf/container/stderr"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the native run summary.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/postprocess_variants-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/postprocess_variants.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/postprocess_variants.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-02/final-vcf/container/stderr"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr for filename-pattern, model and index errors.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/postprocess_variants-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/postprocess_variants.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/postprocess_variants.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-02/final-vcf/container/stderr"
            ]
          },
          {
            "key": "variants",
            "label": "Variant VCF",
            "doc": "Read the sample column using each row's FORMAT keys. In the test fixture the heterozygous SNP has GT 0/1 and depth 48.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/postprocess_variants-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/postprocess_variants.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/postprocess_variants.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-02/final-vcf/container/stderr"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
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
      "id": "#postprocess-gvcf",
      "class": "CommandLineTool",
      "label": "Convert prediction shards to a VCF and gVCF",
      "doc": "Collect the entire set of CallVariantsOutput shards, reconcile candidate alleles and write final per-sample records. An explicit native shard specification identifies all members.",
      "baseCommand": [
        "taf-deepvariant",
        "postprocess_variants"
      ],
      "inputs": [
        {
          "id": "reference",
          "label": "Indexed reference FASTA",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--ref",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Set the reference sequence and coordinate system used to interpret sample records.\nValue: One uncompressed FASTA with an adjacent .fai index for this form.\nIf omitted: Supply the reference used to align the sample.\nConditions: Contig names, lengths and bases must agree with the alignment and any truth or interval inputs. CRAM decoding can require these same bases.\nExample: Use reference.fa with reference.fa.fai.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ref"
          },
          "secondaryFiles": [
            {
              "pattern": ".fai",
              "required": true
            }
          ]
        },
        {
          "id": "scores",
          "label": "Prediction shard specification",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--flagfile",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Point the native reader to the full set of inference shards.\nValue: One UTF-8 Abseil flagfile containing an --infile line. Use the native @ count, for example --infile=/data/scores@1.tfrecord.gz for scores-00000-of-00001.tfrecord.gz.\nIf omitted: Supply a flagfile naming the prediction series.\nConditions: The shard files must already be visible at those paths in the wrapper. The name of an individual numbered shard in place of the series can trigger a multiple-pattern error.\nExample: Use scores.flags with the absolute native shard specification.",
          "taffish:cli": {
            "origin": "local",
            "long": "--flagfile"
          }
        },
        {
          "id": "output",
          "label": "variant VCF",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 15,
            "prefix": "--outfile",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write one row per reported variant site and a genotype column for the sample.\nValue: A VCF filename. Use the .vcf.gz suffix for BGZF compression and the associated index.\nIf omitted: Supply a destination for this task.\nConditions: Choose a writable relative path inside the job. Existing files at that destination may be replaced.\nExample: Use calls.vcf.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outfile"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "nonvariant",
          "label": "Nonvariant-site records",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 20,
            "prefix": "--nonvariant_site_tfrecord_path",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the reference-site TFRecords produced by make_examples --gvcf.\nValue: One complete unsharded nonvariant TFRecord for this form.\nIf omitted: Supply the reference-site records for gVCF generation.\nConditions: Use the same sample, reference and covered interval as the predictions.\nExample: Use nonvariant.tfrecord.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--nonvariant_site_tfrecord_path"
          }
        },
        {
          "id": "gvcf",
          "label": "reference-confidence gVCF",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 25,
            "prefix": "--gvcf_outfile",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Include nonvariant reference blocks alongside variant sites.\nValue: A VCF filename. Use the .vcf.gz suffix for BGZF compression and the associated index.\nIf omitted: Supply a destination for this task.\nConditions: Choose a writable relative path inside the job. Existing files at that destination may be replaced.\nExample: Use calls.g.vcf.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--gvcf_outfile"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "cpus",
          "label": "Postprocessing workers",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--cpus"
          },
          "doc": "Purpose: Set the CPU worker count for postprocessing.\nValue: A nonnegative integer. Values below two disable parallel processing.\nIf omitted: The standalone executable defaults to eight.\nConditions: The top-level driver can pass a different value from its shard settings.\nExample: Use 1 for the tiny prediction series.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cpus"
          }
        },
        {
          "id": "sample",
          "label": "Sample name for output",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 35,
            "prefix": "--sample_name",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the sample identifier carried by the records or the resulting VCF.\nValue: A single sample name.\nIf omitted: The program first tries the prediction records and then the nonvariant records for the sample name.\nConditions: Use an identifier suitable for a VCF sample column and consistent with the sample being processed.\nExample: Use fixture for the synthetic read group.",
          "taffish:cli": {
            "origin": "local",
            "long": "--sample_name"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the native run summary.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Diagnostic log",
          "type": "File",
          "doc": "Inspect stderr for filename-pattern, model and index errors.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "reference_confidence",
          "type": "File",
          "label": "Reference-confidence gVCF",
          "doc": "Read alleles and genotypes at variant sites and INFO/END on reference blocks.",
          "outputBinding": {
            "glob": "$(inputs.gvcf)"
          },
          "secondaryFiles": [
            {
              "pattern": ".tbi",
              "required": false
            },
            {
              "pattern": ".csi",
              "required": false
            }
          ]
        },
        {
          "id": "variants",
          "type": "File",
          "label": "Variant VCF",
          "doc": "Read the sample column using each row's FORMAT keys. In the test fixture the heterozygous SNP has GT 0/1 and depth 48.",
          "outputBinding": {
            "glob": "$(inputs.output)"
          },
          "secondaryFiles": [
            {
              "pattern": ".tbi",
              "required": false
            },
            {
              "pattern": ".csi",
              "required": false
            }
          ]
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "All named tasks here take named files, directories or no data. Leave stdin unused."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Read the native run summary."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr for filename-pattern, model and index errors."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "The native flagfile supplies the sharded --infile specification. If a small model also made calls, provide the matching --small_model_cvo_records in that file.",
          "Other release options outside this task: --checkpoint_json, --cnn_homref_call_min_gq, --debug_output_all_candidates, --disable_haplotype_resolution, --group_variants, --haploid_contigs, --logging_level, --multi_allelic_qual_filter, --multiallelic_mode, --num_partitions, --only_keep_pass, --par_regions_bed, --phased_reads_corrected_output_path, --phased_reads_input_path, --phased_reads_switches_output_path, --pon_filtering, --process_somatic, --qual_filter, --regions, --resolve_call_variants_outputs_by_model, --small_model_gq_threshold, --use_multiallelic_model, --vcf_stats_report."
        ],
        "missingOutputs": [],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/postprocess_variants-full/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The recorded synthetic job or native query reached the fixed CPU executable. Read the receipt for its exact scope and native exit."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/jobs-03/postprocess-gvcf--convert--minimal/result.json"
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
                "input": "reference"
              },
              {
                "input": "scores"
              },
              {
                "input": "output"
              },
              {
                "input": "nonvariant"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "cpus"
              },
              {
                "input": "sample"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "output-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "output"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/postprocess_variants-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/postprocess_variants.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/postprocess_variants.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-02/final-vcf/container/stderr"
            ]
          },
          {
            "key": "gvcf-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "gvcf"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/postprocess_variants-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/postprocess_variants.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/postprocess_variants.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-02/final-vcf/container/stderr"
            ]
          },
          {
            "key": "distinct-output-gvcf",
            "severity": "error",
            "assert": {
              "op": "different",
              "refs": [
                {
                  "input": "output"
                },
                {
                  "input": "gvcf"
                }
              ]
            },
            "doc": "Choose different paths for these two products.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/postprocess_variants-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/postprocess_variants.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/postprocess_variants.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-02/final-vcf/container/stderr"
            ]
          },
          {
            "key": "nonnegative-cpus",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "cpus"
              },
              "value": 0
            },
            "doc": "Use a nonnegative worker count.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/postprocess_variants-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/postprocess_variants.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/postprocess_variants.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-02/final-vcf/container/stderr"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "cpus"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "convert",
            "label": "Convert prediction shards to a VCF and gVCF",
            "doc": "Supply all scored shards from the same run. Inspect the output VCF header and genotypes.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "reference"
              },
              {
                "input": "scores"
              },
              {
                "input": "output"
              },
              {
                "input": "nonvariant"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "cpus"
              },
              {
                "input": "sample"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "scores"
              },
              {
                "input": "output"
              },
              {
                "input": "nonvariant"
              },
              {
                "input": "gvcf"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply all scored shards from the same run. Inspect the output VCF header and genotypes.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "scores"
                    },
                    "value": {
                      "class": "File",
                      "location": "scores.flags"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "stages.vcf.gz"
                  },
                  {
                    "ref": {
                      "input": "nonvariant"
                    },
                    "value": {
                      "class": "File",
                      "location": "nonvariant.tfrecord.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "gvcf"
                    },
                    "value": "stages.g.vcf.gz"
                  }
                ]
              },
              {
                "key": "serial",
                "doc": "Use one CPU and supply the fallback sample name.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "scores"
                    },
                    "value": {
                      "class": "File",
                      "location": "scores.flags"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "stages.vcf.gz"
                  },
                  {
                    "ref": {
                      "input": "nonvariant"
                    },
                    "value": {
                      "class": "File",
                      "location": "nonvariant.tfrecord.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "gvcf"
                    },
                    "value": "stages.g.vcf.gz"
                  },
                  {
                    "ref": {
                      "input": "cpus"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "sample"
                    },
                    "value": "fixture"
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "reference_confidence",
              "variants"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/postprocess_variants-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/postprocess_variants.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/postprocess_variants.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-02/final-vcf/container/stderr"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the native run summary.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/postprocess_variants-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/postprocess_variants.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/postprocess_variants.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-02/final-vcf/container/stderr"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr for filename-pattern, model and index errors.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/postprocess_variants-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/postprocess_variants.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/postprocess_variants.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-02/final-vcf/container/stderr"
            ]
          },
          {
            "key": "reference_confidence",
            "label": "Reference-confidence gVCF",
            "doc": "Read alleles and genotypes at variant sites and INFO/END on reference blocks.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/postprocess_variants-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/postprocess_variants.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/postprocess_variants.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-02/final-vcf/container/stderr"
            ]
          },
          {
            "key": "variants",
            "label": "Variant VCF",
            "doc": "Read the sample column using each row's FORMAT keys. In the test fixture the heterozygous SNP has GT 0/1 and depth 48.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/postprocess_variants-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/postprocess_variants.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/postprocess_variants.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-02/final-vcf/container/stderr"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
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
      "id": "#vcf-statistics",
      "class": "CommandLineTool",
      "label": "Summarize a single-sample VCF",
      "doc": "Read one VCF with a genotype field and write the release's interactive HTML report. Count records and check genotype distributions against the source VCF.",
      "baseCommand": [
        "taf-deepvariant",
        "vcf_stats_report"
      ],
      "inputs": [
        {
          "id": "vcf",
          "label": "Single-sample variant VCF",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--input_vcf",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Select the variants to count and plot.\nValue: One plain or BGZF-compressed VCF.\nIf omitted: A VCF is required.\nConditions: The header must contain exactly one sample and declare FORMAT/GT. Use variant records for variant-count summaries.\nExample: Use calls.vcf.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--input_vcf"
          },
          "secondaryFiles": [
            {
              "pattern": ".tbi",
              "required": false
            },
            {
              "pattern": ".csi",
              "required": false
            }
          ]
        },
        {
          "id": "prefix",
          "label": "Output stem",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--outfile_base",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the stem of the generated HTML report.\nValue: A basename in the job directory. The program appends .visual_report.html.\nIf omitted: Supply a destination for this task.\nConditions: Choose a writable relative path inside the job. Existing files at that destination may be replaced.\nExample: Use summary.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outfile_base"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "title",
          "label": "Report title",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--title",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Label the HTML report.\nValue: A short text title.\nIf omitted: The program uses the sample name from the VCF.\nConditions: This label does not select or rename the VCF sample.\nExample: Use Fixture variants.",
          "taffish:cli": {
            "origin": "local",
            "long": "--title"
          }
        },
        {
          "id": "limit",
          "label": "Maximum records to inspect",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--num_records"
          },
          "doc": "Purpose: Limit the number of VCF rows consumed from the beginning.\nValue: An integer record count. Negative values allow all records.\nIf omitted: The native default is -1 and consumes all records.\nConditions: A small positive cap produces a report on a prefix of the file. Zero selects zero records.\nExample: Use 1 to examine the first variant.",
          "taffish:cli": {
            "origin": "local",
            "long": "--num_records"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The report content is written to the HTML file.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Diagnostic log",
          "type": "File",
          "doc": "Read native diagnostics for missing GT and incorrect sample count.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "html",
          "type": "File",
          "label": "Variant statistics HTML",
          "doc": "Read <stem>.visual_report.html and compare its variant-type counts with the input VCF data rows.",
          "outputBinding": {
            "glob": "*.visual_report.html"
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
          "doc": "The report content is written to the HTML file."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read native diagnostics for missing GT and incorrect sample count."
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
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/vcf_stats_report-full/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The recorded synthetic job or native query reached the fixed CPU executable. Read the receipt for its exact scope and native exit."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/jobs-03/vcf-statistics--summarize--minimal/result.json"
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
                "input": "vcf"
              },
              {
                "input": "prefix"
              },
              {
                "input": "title"
              },
              {
                "input": "limit"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "prefix-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "prefix"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/vcf_stats_report-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/vcf_stats_report.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/vcf_stats_report.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/call-audit-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "summarize",
            "label": "Summarize variants",
            "doc": "Produce summary.visual_report.html for the sample in calls.vcf.gz.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "vcf"
              },
              {
                "input": "prefix"
              },
              {
                "input": "title"
              },
              {
                "input": "limit"
              }
            ],
            "common": [
              {
                "input": "vcf"
              },
              {
                "input": "prefix"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Produce summary.visual_report.html for the sample in calls.vcf.gz.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "vcf"
                    },
                    "value": {
                      "class": "File",
                      "location": "calls.vcf.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "summary"
                  }
                ]
              },
              {
                "key": "first",
                "doc": "Make a titled report on the first record.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "vcf"
                    },
                    "value": {
                      "class": "File",
                      "location": "calls.vcf.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "summary"
                  },
                  {
                    "ref": {
                      "input": "title"
                    },
                    "value": "Fixture variants"
                  },
                  {
                    "ref": {
                      "input": "limit"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "html"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/vcf_stats_report-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/vcf_stats_report.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/vcf_stats_report.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/call-audit-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The report content is written to the HTML file.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/vcf_stats_report-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/vcf_stats_report.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/vcf_stats_report.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/call-audit-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read native diagnostics for missing GT and incorrect sample count.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/vcf_stats_report-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/vcf_stats_report.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/vcf_stats_report.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/call-audit-01/result.json"
            ]
          },
          {
            "key": "html",
            "label": "Variant statistics HTML",
            "doc": "Read <stem>.visual_report.html and compare its variant-type counts with the input VCF data rows.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/vcf_stats_report-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/vcf_stats_report.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/vcf_stats_report.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/call-audit-01/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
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
      "id": "#runtime-report",
      "class": "CommandLineTool",
      "label": "Plot processing time by region",
      "doc": "Use the tab-separated per-region timing file produced by make_examples with runtime collection. The report shows time and candidate counts for individual reference intervals.",
      "baseCommand": [
        "taf-deepvariant",
        "runtime_by_region_vis"
      ],
      "inputs": [
        {
          "id": "timing",
          "label": "Regional runtime table",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--input",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the phase timings and counts produced by make_examples.\nValue: One uncompressed tab-separated runtime file with the release's original header.\nIf omitted: Supply the timing table.\nConditions: Use the table in the make_examples_runtime_by_region directory. Shard patterns are available from the native CLI.\nExample: Use region-runtime.tsv.",
          "taffish:cli": {
            "origin": "local",
            "long": "--input"
          }
        },
        {
          "id": "title",
          "label": "Report title",
          "type": "string",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--title",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Name the dataset shown in the HTML report.\nValue: A short text label.\nIf omitted: This program requires a title.\nConditions: It changes the displayed title while preserving the input counts.\nExample: Use Synthetic interval.",
          "taffish:cli": {
            "origin": "local",
            "long": "--title"
          }
        },
        {
          "id": "output",
          "label": "HTML destination",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 15,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Name the report written by the plotting program.\nValue: A relative filename ending in .html for direct collection. The program appends .html to names that do not already end in html.\nIf omitted: Write runtime_by_region_report.html in the working directory.\nConditions: Use a writable, new destination in the job.\nExample: Use timing.html.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output"
          },
          "taffish:role": "output-path"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the output destination on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Diagnostic log",
          "type": "File",
          "doc": "Inspect diagnostics for invalid or empty timing tables.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "html",
          "type": "File",
          "label": "Regional timing HTML",
          "doc": "Read the file in the job directory. With no output option the name is runtime_by_region_report.html.",
          "outputBinding": {
            "glob": "*.html"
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
          "doc": "Read the output destination on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect diagnostics for invalid or empty timing tables."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "CWL collects a top-level .html file. A nested destination or a native name ending in html without a dot is outside this collection pattern."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/runtime_by_region_vis-full/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The recorded synthetic job or native query reached the fixed CPU executable. Read the receipt for its exact scope and native exit."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/jobs-03/runtime-report--plot--minimal/result.json"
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
                "input": "timing"
              },
              {
                "input": "title"
              },
              {
                "input": "output"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "output-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "output"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/runtime_by_region_vis-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/runtime_by_region_vis.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/runtime_by_region_vis.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/call-audit-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "output"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "plot",
            "label": "Plot per-region timing",
            "doc": "Generate runtime_by_region_report.html from one timing table.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "timing"
              },
              {
                "input": "title"
              },
              {
                "input": "output"
              }
            ],
            "common": [
              {
                "input": "timing"
              },
              {
                "input": "title"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Generate runtime_by_region_report.html from one timing table.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "timing"
                    },
                    "value": {
                      "class": "File",
                      "location": "region-runtime.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "title"
                    },
                    "value": "Synthetic interval"
                  }
                ]
              },
              {
                "key": "named",
                "doc": "Write the report to timing.html.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "timing"
                    },
                    "value": {
                      "class": "File",
                      "location": "region-runtime.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "title"
                    },
                    "value": "Synthetic interval"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "timing.html"
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "html"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/runtime_by_region_vis-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/runtime_by_region_vis.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/runtime_by_region_vis.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/call-audit-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the output destination on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/runtime_by_region_vis-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/runtime_by_region_vis.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/runtime_by_region_vis.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/call-audit-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect diagnostics for invalid or empty timing tables.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/runtime_by_region_vis-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/runtime_by_region_vis.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/runtime_by_region_vis.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/call-audit-01/result.json"
            ]
          },
          {
            "key": "html",
            "label": "Regional timing HTML",
            "doc": "Read the file in the job directory. With no output option the name is runtime_by_region_report.html.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/runtime_by_region_vis-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/runtime_by_region_vis.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/runtime_by_region_vis.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/call-audit-01/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "partial",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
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
      "id": "#labels-to-vcf",
      "class": "CommandLineTool",
      "label": "Export truth-labeled candidates to VCF",
      "doc": "Extract one candidate per variant position from example records. Retain an existing genotype, derive it from a truth label, or permit a missing genotype for the explicitly unscored task.",
      "baseCommand": [
        "taf-deepvariant",
        "labeled_examples_to_vcf"
      ],
      "inputs": [
        {
          "id": "reference",
          "label": "Indexed reference FASTA",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--ref",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Set the reference sequence and coordinate system used to interpret sample records.\nValue: One uncompressed FASTA with an adjacent .fai index for this form.\nIf omitted: Supply the reference used to align the sample.\nConditions: Contig names, lengths and bases must agree with the alignment and any truth or interval inputs. CRAM decoding can require these same bases.\nExample: Use reference.fa with reference.fa.fai.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ref"
          },
          "secondaryFiles": [
            {
              "pattern": ".fai",
              "required": true
            }
          ]
        },
        {
          "id": "examples",
          "label": "Labeled example records",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--examples",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read serialized TensorFlow Example records produced by make_examples.\nValue: One unsharded gzip-compressed TFRecord file for this form.\nIf omitted: Supply the record file.\nConditions: Use examples from the corresponding reference and channel layout. The training form includes truth labels.\nExample: Use labeled.tfrecord.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--examples"
          }
        },
        {
          "id": "output",
          "label": "variant VCF",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 15,
            "prefix": "--output_vcf",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write one row per reported variant site and a genotype column for the sample.\nValue: A VCF filename. Use the .vcf.gz suffix for BGZF compression and the associated index.\nIf omitted: Supply a destination for this task.\nConditions: Choose a writable relative path inside the job. Existing files at that destination may be replaced.\nExample: Use calls.vcf.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output_vcf"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "sample",
          "label": "Sample name for output",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--sample_name",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the sample identifier carried by the records or the resulting VCF.\nValue: A single sample name.\nIf omitted: The program uses the first candidate's call-set name when present. An empty stream uses UNKNOWN.\nConditions: Use an identifier suitable for a VCF sample column and consistent with the sample being processed.\nExample: Use fixture for the synthetic read group.",
          "taffish:cli": {
            "origin": "local",
            "long": "--sample_name"
          }
        },
        {
          "id": "limit",
          "label": "Maximum input examples",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--max_records"
          },
          "doc": "Purpose: Read at most this many examples before grouping and exporting variants.\nValue: An integer count. The default -1 permits the complete stream.\nIf omitted: The program reads the complete input.\nConditions: Several examples from the same locus can collapse to one VCF record.\nExample: Use 1 for one input example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max_records"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The VCF is written to its named destination.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Diagnostic log",
          "type": "File",
          "doc": "Read diagnostics for missing labels, input records and index creation.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "variants",
          "type": "File",
          "label": "Candidate VCF",
          "doc": "Read the VCF sample column. Label values 0, 1 and 2 map to 0/0, 0/1 and 1/1 when a genotype needs to be filled. The unscored form permits missing genotype (./.) records.",
          "outputBinding": {
            "glob": "$(inputs.output)"
          },
          "secondaryFiles": [
            {
              "pattern": ".tbi",
              "required": false
            }
          ]
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "All named tasks here take named files, directories or no data. Leave stdin unused."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The VCF is written to its named destination."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read diagnostics for missing labels, input records and index creation."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "Other release options outside this task: --allow_unlabeled_examples, --log_every."
        ],
        "missingOutputs": [],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/labeled_examples_to_vcf-full/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The recorded synthetic job or native query reached the fixed CPU executable. Read the receipt for its exact scope and native exit."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/jobs-03/labels-to-vcf--export--minimal/result.json"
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
                "input": "reference"
              },
              {
                "input": "examples"
              },
              {
                "input": "output"
              },
              {
                "input": "sample"
              },
              {
                "input": "limit"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "output-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "output"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/labeled_examples_to_vcf-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/labeled_examples_to_vcf.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/labeler/labeled_examples_to_vcf.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-02/label-vcf/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "export",
            "label": "Export truth-labeled candidates to VCF",
            "doc": "Open candidates.vcf.gz and read the GT column for each exported locus.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "reference"
              },
              {
                "input": "examples"
              },
              {
                "input": "output"
              },
              {
                "input": "sample"
              },
              {
                "input": "limit"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "examples"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Open candidates.vcf.gz and read the GT column for each exported locus.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "examples"
                    },
                    "value": {
                      "class": "File",
                      "location": "labeled.tfrecord.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "candidates.vcf.gz"
                  }
                ]
              },
              {
                "key": "one",
                "doc": "Export one input example with an explicit output sample.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "examples"
                    },
                    "value": {
                      "class": "File",
                      "location": "labeled.tfrecord.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "candidates.vcf.gz"
                  },
                  {
                    "ref": {
                      "input": "limit"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "sample"
                    },
                    "value": "fixture"
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "variants"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/labeled_examples_to_vcf-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/labeled_examples_to_vcf.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/labeler/labeled_examples_to_vcf.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-02/label-vcf/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The VCF is written to its named destination.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/labeled_examples_to_vcf-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/labeled_examples_to_vcf.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/labeler/labeled_examples_to_vcf.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-02/label-vcf/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read diagnostics for missing labels, input records and index creation.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/labeled_examples_to_vcf-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/labeled_examples_to_vcf.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/labeler/labeled_examples_to_vcf.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-02/label-vcf/result.json"
            ]
          },
          {
            "key": "variants",
            "label": "Candidate VCF",
            "doc": "Read the VCF sample column. Label values 0, 1 and 2 map to 0/0, 0/1 and 1/1 when a genotype needs to be filled. The unscored form permits missing genotype (./.) records.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/labeled_examples_to_vcf-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/labeled_examples_to_vcf.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/labeler/labeled_examples_to_vcf.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-02/label-vcf/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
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
      "id": "#unlabeled-to-vcf",
      "class": "CommandLineTool",
      "label": "Export unscored candidate loci",
      "doc": "Extract one candidate per variant position from example records. Retain an existing genotype, derive it from a truth label, or permit a missing genotype for the explicitly unscored task.",
      "baseCommand": [
        "taf-deepvariant",
        "labeled_examples_to_vcf",
        "--allow_unlabeled_examples"
      ],
      "inputs": [
        {
          "id": "reference",
          "label": "Indexed reference FASTA",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--ref",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Set the reference sequence and coordinate system used to interpret sample records.\nValue: One uncompressed FASTA with an adjacent .fai index for this form.\nIf omitted: Supply the reference used to align the sample.\nConditions: Contig names, lengths and bases must agree with the alignment and any truth or interval inputs. CRAM decoding can require these same bases.\nExample: Use reference.fa with reference.fa.fai.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ref"
          },
          "secondaryFiles": [
            {
              "pattern": ".fai",
              "required": true
            }
          ]
        },
        {
          "id": "examples",
          "label": "Candidate image records",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--examples",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read serialized TensorFlow Example records produced by make_examples.\nValue: One unsharded gzip-compressed TFRecord file for this form.\nIf omitted: Supply the record file.\nConditions: Use examples from the corresponding reference and channel layout.\nExample: Use examples.tfrecord.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--examples"
          }
        },
        {
          "id": "output",
          "label": "variant VCF",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 15,
            "prefix": "--output_vcf",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write one row per reported variant site and a genotype column for the sample.\nValue: A VCF filename. Use the .vcf.gz suffix for BGZF compression and the associated index.\nIf omitted: Supply a destination for this task.\nConditions: Choose a writable relative path inside the job. Existing files at that destination may be replaced.\nExample: Use calls.vcf.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output_vcf"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "sample",
          "label": "Sample name for output",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--sample_name",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the sample identifier carried by the records or the resulting VCF.\nValue: A single sample name.\nIf omitted: The program uses the first candidate's call-set name when present. An empty stream uses UNKNOWN.\nConditions: Use an identifier suitable for a VCF sample column and consistent with the sample being processed.\nExample: Use fixture for the synthetic read group.",
          "taffish:cli": {
            "origin": "local",
            "long": "--sample_name"
          }
        },
        {
          "id": "limit",
          "label": "Maximum input examples",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--max_records"
          },
          "doc": "Purpose: Read at most this many examples before grouping and exporting variants.\nValue: An integer count. The default -1 permits the complete stream.\nIf omitted: The program reads the complete input.\nConditions: Several examples from the same locus can collapse to one VCF record.\nExample: Use 1 for one input example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max_records"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The VCF is written to its named destination.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Diagnostic log",
          "type": "File",
          "doc": "Read diagnostics for missing labels, input records and index creation.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "variants",
          "type": "File",
          "label": "Candidate VCF",
          "doc": "Read the VCF sample column. Label values 0, 1 and 2 map to 0/0, 0/1 and 1/1 when a genotype needs to be filled. The unscored form permits missing genotype (./.) records.",
          "outputBinding": {
            "glob": "$(inputs.output)"
          },
          "secondaryFiles": [
            {
              "pattern": ".tbi",
              "required": false
            }
          ]
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "All named tasks here take named files, directories or no data. Leave stdin unused."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The VCF is written to its named destination."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read diagnostics for missing labels, input records and index creation."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "Other release options outside this task: --log_every."
        ],
        "missingOutputs": [],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/labeled_examples_to_vcf-full/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The recorded synthetic job or native query reached the fixed CPU executable. Read the receipt for its exact scope and native exit."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/jobs-03/unlabeled-to-vcf--export--minimal/result.json"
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
                "input": "reference"
              },
              {
                "input": "examples"
              },
              {
                "input": "output"
              },
              {
                "input": "sample"
              },
              {
                "input": "limit"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "output-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "output"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/labeled_examples_to_vcf-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/labeled_examples_to_vcf.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/labeler/labeled_examples_to_vcf.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-02/label-vcf/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "export",
            "label": "Export unscored candidate loci",
            "doc": "Open candidates.vcf.gz and read the GT column for each exported locus.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "reference"
              },
              {
                "input": "examples"
              },
              {
                "input": "output"
              },
              {
                "input": "sample"
              },
              {
                "input": "limit"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "examples"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Open candidates.vcf.gz and read the GT column for each exported locus.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "examples"
                    },
                    "value": {
                      "class": "File",
                      "location": "examples.tfrecord.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "candidates.vcf.gz"
                  }
                ]
              },
              {
                "key": "one",
                "doc": "Export one input example with an explicit output sample.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "examples"
                    },
                    "value": {
                      "class": "File",
                      "location": "examples.tfrecord.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "candidates.vcf.gz"
                  },
                  {
                    "ref": {
                      "input": "limit"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "sample"
                    },
                    "value": "fixture"
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "variants"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/labeled_examples_to_vcf-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/labeled_examples_to_vcf.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/labeler/labeled_examples_to_vcf.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-02/label-vcf/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The VCF is written to its named destination.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/labeled_examples_to_vcf-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/labeled_examples_to_vcf.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/labeler/labeled_examples_to_vcf.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-02/label-vcf/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read diagnostics for missing labels, input records and index creation.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/labeled_examples_to_vcf-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/labeled_examples_to_vcf.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/labeler/labeled_examples_to_vcf.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-02/label-vcf/result.json"
            ]
          },
          {
            "key": "variants",
            "label": "Candidate VCF",
            "doc": "Read the VCF sample column. Label values 0, 1 and 2 map to 0/0, 0/1 and 1/1 when a genotype needs to be filled. The unscored form permits missing genotype (./.) records.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/labeled_examples_to_vcf-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/labeled_examples_to_vcf.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/labeler/labeled_examples_to_vcf.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-02/label-vcf/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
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
      "id": "#view-pileups",
      "class": "CommandLineTool",
      "label": "Inspect candidate pileups and curation tags",
      "doc": "Render pileup examples from make_examples. The filename's coordinate is zero-based. The corresponding VCF POS is one-based. Choose channel panels, an RGB image, both, or metadata alone.",
      "baseCommand": [
        "taf-deepvariant",
        "show_examples"
      ],
      "inputs": [
        {
          "id": "examples",
          "label": "Labeled example records",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--examples",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read serialized TensorFlow Example records produced by make_examples.\nValue: One unsharded gzip-compressed TFRecord file for this form.\nIf omitted: Supply the record file.\nConditions: Use examples from the corresponding reference and channel layout. The training form includes truth labels. Keep the matching .example_info.json alongside it when available.\nExample: Use labeled.tfrecord.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--examples"
          },
          "secondaryFiles": [
            {
              "pattern": ".example_info.json",
              "required": false
            }
          ]
        },
        {
          "id": "view",
          "label": "Image type",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "channels",
                "RGB",
                "both",
                "none"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--image_type"
          },
          "doc": "Purpose: Choose how channels are rendered for accepted loci.\nValue: channels displays each channel, RGB produces a lossy composite, both writes both views and none skips image files.\nIf omitted: The native default is channels.\nConditions: Use none with curation to collect classifications without saving images.\nExample: Use both for two images.",
          "taffish:cli": {
            "origin": "local",
            "long": "--image_type"
          }
        },
        {
          "id": "limit",
          "label": "Maximum loci to render",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--num_records"
          },
          "doc": "Purpose: Stop after accepting the requested number of loci.\nValue: An integer count. The release checks this limit after handling the current accepted locus.\nIf omitted: The native scan continues until input or other filters are exhausted.\nConditions: A value of zero can still write the first accepted locus. Use the none image type to suppress image files.\nExample: Use 1 for the selected site.",
          "taffish:cli": {
            "origin": "local",
            "long": "--num_records"
          }
        },
        {
          "id": "curation",
          "label": "Write curation tags",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--curate"
          },
          "doc": "Purpose: Summarize each accepted pileup's base quality, mapping quality, strand balance, differences and read support.\nValue: A switch taking no value.\nIf omitted: The curation table is omitted.\nConditions: When no examples pass, inspect the log and any table returned.\nExample: Enable --curate to write the tags.",
          "taffish:cli": {
            "origin": "local",
            "long": "--curate"
          }
        },
        {
          "id": "prefix",
          "label": "Output prefix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 25,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the prefix for files written for accepted examples.\nValue: A path prefix. For images/site the program creates the images directory and starts output filenames with site_.\nIf omitted: Files use their locus-derived names in the working directory.\nConditions: Use a writable directory. The form collects top-level files and files one directory below it.\nExample: Use images/site.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output"
          },
          "taffish:role": "output-path"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Inspect the command summary.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Diagnostic log",
          "type": "File",
          "doc": "Inspect the native log for image paths, filters and record counts.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "pictures",
          "label": "Pileup PNGs",
          "doc": "Zero or more PNGs named from the zero-based locus and alternate allele. The RGB variant ends in .rgb.png.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": [
              "*.png",
              "*/*.png"
            ]
          }
        },
        {
          "id": "tables",
          "label": "Curation tables",
          "doc": "Read the curation TSV when requested, including its row identifier and zero-based location.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": [
              "*curation.tsv",
              "*/*curation.tsv"
            ]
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
          "doc": "Inspect the command summary."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect the native log for image paths, filters and record counts."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Other release options outside this task: --annotation, --column_labels, --example_info_json, --filter_by_tsv, --max_examples_to_scan, --regions, --scale, --truth_labels, --vcf, --verbose, --write_tfrecords."
        ],
        "missingOutputs": [
          "Only the working directory and one subdirectory are collected. Optional export of selected TFRecords is outside this form."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/show_examples-full/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The recorded synthetic job or native query reached the fixed CPU executable. Read the receipt for its exact scope and native exit."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/jobs-03/view-pileups--inspect--minimal/result.json"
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
                "input": "examples"
              },
              {
                "input": "view"
              },
              {
                "input": "limit"
              },
              {
                "input": "curation"
              },
              {
                "input": "prefix"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "prefix-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "prefix"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/show_examples-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/show_examples.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/show_examples.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-02/images/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "prefix"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "inspect",
            "label": "Inspect pileups",
            "doc": "Render the channel panels and inspect a locus filename.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "examples"
              },
              {
                "input": "view"
              },
              {
                "input": "limit"
              },
              {
                "input": "curation"
              },
              {
                "input": "prefix"
              }
            ],
            "common": [
              {
                "input": "examples"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Render the channel panels and inspect a locus filename.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "examples"
                    },
                    "value": {
                      "class": "File",
                      "location": "labeled.tfrecord.gz"
                    }
                  }
                ]
              },
              {
                "key": "curate",
                "doc": "Write the two image views and curation table for one accepted site.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "examples"
                    },
                    "value": {
                      "class": "File",
                      "location": "labeled.tfrecord.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "view"
                    },
                    "value": "both"
                  },
                  {
                    "ref": {
                      "input": "limit"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "curation"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "images/site"
                  }
                ]
              },
              {
                "key": "tags",
                "doc": "Request curation with no images.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "examples"
                    },
                    "value": {
                      "class": "File",
                      "location": "labeled.tfrecord.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "view"
                    },
                    "value": "none"
                  },
                  {
                    "ref": {
                      "input": "limit"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "curation"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "zero",
                "doc": "Inspect the first accepted image when the post-write limit is zero.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "examples"
                    },
                    "value": {
                      "class": "File",
                      "location": "labeled.tfrecord.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "limit"
                    },
                    "value": 0
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "pictures",
              "tables"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/show_examples-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/show_examples.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/show_examples.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-02/images/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Inspect the command summary.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/show_examples-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/show_examples.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/show_examples.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-02/images/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect the native log for image paths, filters and record counts.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/show_examples-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/show_examples.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/show_examples.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-02/images/result.json"
            ]
          },
          {
            "key": "pictures",
            "label": "Pileup PNGs",
            "doc": "Zero or more PNGs named from the zero-based locus and alternate allele. The RGB variant ends in .rgb.png.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/show_examples-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/show_examples.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/show_examples.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-02/images/result.json"
            ]
          },
          {
            "key": "tables",
            "label": "Curation tables",
            "doc": "Read the curation TSV when requested, including its row identifier and zero-based location.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/show_examples-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/show_examples.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/show_examples.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-02/images/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "partial",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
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
      "id": "#oracle-plan",
      "class": "CommandLineTool",
      "label": "Preview the truth-label workflow",
      "doc": "Generate candidate examples against a known truth VCF and export their labels to a VCF. This experiment uses truth to label candidates and can inspect which truth genotypes are recoverable from that candidate set.",
      "baseCommand": [
        "taf-deepvariant",
        "run_oracle_inference",
        "--dry_run=true"
      ],
      "inputs": [
        {
          "id": "model",
          "label": "Sequencing assay preset",
          "type": {
            "type": "enum",
            "symbols": [
              "WGS",
              "WES",
              "PACBIO",
              "ONT_R104",
              "HYBRID_PACBIO_ILLUMINA",
              "MASSEQ"
            ]
          },
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--model_type"
          },
          "doc": "Purpose: Choose the technology settings used to construct examples for this sample.\nValue: WGS and WES select short-read genome and exome presets. PACBIO and ONT_R104 select the corresponding long-read presets. HYBRID_PACBIO_ILLUMINA selects hybrid reads. MASSEQ selects the MAS-Seq preset.\nIf omitted: Supply one of the driver's presets.\nConditions: Select a preset matching the input assay. The end-to-end fixture exercises WGS on the packaged CPU runtime.\nExample: Use WGS for the example short-read data.",
          "taffish:cli": {
            "origin": "local",
            "long": "--model_type"
          }
        },
        {
          "id": "reference",
          "label": "Indexed reference FASTA",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--ref",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Set the reference sequence and coordinate system used to interpret sample records.\nValue: One uncompressed FASTA with an adjacent .fai index for this form.\nIf omitted: Supply the reference used to align the sample.\nConditions: Contig names, lengths and bases must agree with the alignment and any truth or interval inputs. CRAM decoding can require these same bases.\nExample: Use reference.fa with reference.fa.fai.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ref"
          },
          "secondaryFiles": [
            {
              "pattern": ".fai",
              "required": true
            }
          ]
        },
        {
          "id": "reads",
          "label": "Indexed aligned reads",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 15,
            "prefix": "--reads",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the coordinate-sorted alignment for this sample.\nValue: One BAM or CRAM with its matching BAI, CSI or CRAI index, as appropriate.\nIf omitted: Supply the alignment for this use.\nConditions: Provide the matching reference FASTA and recognizable sample read groups. The runner must stage the actual index alongside its primary file.\nExample: Use reads.bam with reads.bam.bai, or reads.cram with reads.cram.crai.",
          "taffish:cli": {
            "origin": "local",
            "long": "--reads"
          },
          "secondaryFiles": [
            {
              "pattern": ".bai",
              "required": false
            },
            {
              "pattern": "^.bai",
              "required": false
            },
            {
              "pattern": ".csi",
              "required": false
            },
            {
              "pattern": "^.csi",
              "required": false
            },
            {
              "pattern": ".crai",
              "required": false
            },
            {
              "pattern": "^.crai",
              "required": false
            }
          ]
        },
        {
          "id": "truth",
          "label": "Indexed truth variants",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 20,
            "prefix": "--truth_variants",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Assign labels to candidates by comparing them with truth genotypes.\nValue: A BGZF-compressed VCF with the truth sample and its index.\nIf omitted: Supply truth variants for this task.\nConditions: Use the same reference, sample and contig naming convention as the reads. Keep the corresponding tabix or CSI index adjacent.\nExample: Use truth.vcf.gz with truth.vcf.gz.tbi.",
          "taffish:cli": {
            "origin": "local",
            "long": "--truth_variants"
          },
          "secondaryFiles": [
            {
              "pattern": ".tbi",
              "required": false
            },
            {
              "pattern": ".csi",
              "required": false
            }
          ]
        },
        {
          "id": "confident",
          "label": "Confident labeling regions",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 25,
            "prefix": "--confident_regions",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Restrict label assignment to regions with reliable truth information.\nValue: A BED file with reference contig, zero-based start and exclusive end.\nIf omitted: Supply the confident-region file for this task.\nConditions: Choose regions for the truth sample on the same coordinate assembly.\nExample: Use region.bed covering the synthetic variant.",
          "taffish:cli": {
            "origin": "local",
            "long": "--confident_regions"
          }
        },
        {
          "id": "labeler",
          "label": "Truth-labeling algorithm",
          "type": "string",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--labeler_algorithm",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose how candidate alleles are matched to the truth genotypes while creating labeled examples.\nValue: A labeler name supported by this release's make_examples implementation.\nIf omitted: This form requires a name. The driver passes its selected value to make_examples.\nConditions: Use an algorithm compatible with the truth file. Extra settings are needed by specialized labelers.\nExample: Use haplotype_labeler for the tested controls.",
          "taffish:cli": {
            "origin": "local",
            "long": "--labeler_algorithm"
          }
        },
        {
          "id": "output",
          "label": "Planned variant VCF",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 35,
            "prefix": "--output_vcf",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Put this destination into the printed postprocessing command. The preview writes no variant records.\nValue: A VCF filename. Use the .vcf.gz suffix for BGZF compression and the associated index.\nIf omitted: Supply a destination for this task.\nConditions: Choose a writable relative path inside the job. Existing files at that destination may be replaced.\nExample: Use calls.vcf.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output_vcf"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "region",
          "label": "Reference interval",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "--regions",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Limit processing to specified parts of the reference.\nValue: A contig or a one-based inclusive interval. The native option also accepts space-separated intervals or accessible BED/BEDPE paths.\nIf omitted: The program uses its ordinary set of eligible contigs.\nConditions: Use contig names present in the FASTA and alignments. BED coordinates use a zero-based start and an exclusive end. Textual paths must already be visible to the wrapper.\nExample: Use chr20:1951-2200 for the 250-base test interval.",
          "taffish:cli": {
            "origin": "local",
            "long": "--regions"
          }
        },
        {
          "id": "shards",
          "label": "Parallel example shards",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 45,
            "prefix": "--num_shards"
          },
          "doc": "Purpose: Split example generation into this many numbered tasks.\nValue: A positive integer shard count.\nIf omitted: The driver uses one shard.\nConditions: Increasing the count creates more intermediate files and concurrent processes. Allocate the matching resources.\nExample: Use 1 for a single shard.",
          "taffish:cli": {
            "origin": "local",
            "long": "--num_shards"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the make_examples and labeled_examples_to_vcf commands.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Diagnostic log",
          "type": "File",
          "doc": "Inspect setup, labeling and output errors.",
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
          "doc": "Read the make_examples and labeled_examples_to_vcf commands."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect setup, labeling and output errors."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Other release options outside this task: --haploid_contigs, --intermediate_results_dir, --logging_dir, --make_examples_extra_args, --par_regions_bed, --sample_name, --version."
        ],
        "missingOutputs": [
          "The driver selects or creates an intermediate directory even in dry-run mode. Temporary intermediate records are outside the output ports."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_oracle_inference-full/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The recorded synthetic job or native query reached the fixed CPU executable. Read the receipt for its exact scope and native exit."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/jobs-03/oracle-plan--inspect--minimal/result.json"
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
                "input": "model"
              },
              {
                "input": "reference"
              },
              {
                "input": "reads"
              },
              {
                "input": "truth"
              },
              {
                "input": "confident"
              },
              {
                "input": "labeler"
              },
              {
                "input": "output"
              },
              {
                "input": "region"
              },
              {
                "input": "shards"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "output-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "output"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_oracle_inference-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/run_oracle_inference.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_oracle_inference.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-01/oracle/result.json"
            ]
          },
          {
            "key": "positive-shards",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "shards"
              },
              "value": 1
            },
            "doc": "Use at least one shard.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_oracle_inference-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/run_oracle_inference.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_oracle_inference.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-01/oracle/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "shards"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "inspect",
            "label": "Preview the truth-label workflow",
            "doc": "Read the stage plan and its intended output.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "model"
              },
              {
                "input": "reference"
              },
              {
                "input": "reads"
              },
              {
                "input": "truth"
              },
              {
                "input": "confident"
              },
              {
                "input": "labeler"
              },
              {
                "input": "output"
              },
              {
                "input": "region"
              },
              {
                "input": "shards"
              }
            ],
            "common": [
              {
                "input": "model"
              },
              {
                "input": "reference"
              },
              {
                "input": "reads"
              },
              {
                "input": "truth"
              },
              {
                "input": "confident"
              },
              {
                "input": "labeler"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the stage plan and its intended output.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": "WGS"
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "truth"
                    },
                    "value": {
                      "class": "File",
                      "location": "truth.vcf.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "confident"
                    },
                    "value": {
                      "class": "File",
                      "location": "region.bed"
                    }
                  },
                  {
                    "ref": {
                      "input": "labeler"
                    },
                    "value": "haplotype_labeler"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "oracle.vcf.gz"
                  }
                ]
              },
              {
                "key": "interval",
                "doc": "Limit example generation to the tested interval in one shard.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": "WGS"
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "truth"
                    },
                    "value": {
                      "class": "File",
                      "location": "truth.vcf.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "confident"
                    },
                    "value": {
                      "class": "File",
                      "location": "region.bed"
                    }
                  },
                  {
                    "ref": {
                      "input": "labeler"
                    },
                    "value": "haplotype_labeler"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "oracle.vcf.gz"
                  },
                  {
                    "ref": {
                      "input": "region"
                    },
                    "value": "chr20:1951-2200"
                  },
                  {
                    "ref": {
                      "input": "shards"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "working_directory"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_oracle_inference-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/run_oracle_inference.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_oracle_inference.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-01/oracle/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the make_examples and labeled_examples_to_vcf commands.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_oracle_inference-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/run_oracle_inference.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_oracle_inference.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-01/oracle/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect setup, labeling and output errors.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_oracle_inference-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/run_oracle_inference.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_oracle_inference.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-01/oracle/result.json"
            ]
          },
          {
            "key": "working_directory",
            "label": "Intermediate directory",
            "doc": "The driver selects or creates an intermediate directory before running or previewing the stages. The temporary default can disappear when the container exits.",
            "kind": "side-effect",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_oracle_inference.py"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "partial",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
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
      "id": "#oracle-vcf",
      "class": "CommandLineTool",
      "label": "Recover truth-labeled candidate genotypes",
      "doc": "Generate candidate examples against a known truth VCF and export their labels to a VCF. This experiment uses truth to label candidates and can inspect which truth genotypes are recoverable from that candidate set.",
      "baseCommand": [
        "taf-deepvariant",
        "run_oracle_inference"
      ],
      "inputs": [
        {
          "id": "model",
          "label": "Sequencing assay preset",
          "type": {
            "type": "enum",
            "symbols": [
              "WGS",
              "WES",
              "PACBIO",
              "ONT_R104",
              "HYBRID_PACBIO_ILLUMINA",
              "MASSEQ"
            ]
          },
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--model_type"
          },
          "doc": "Purpose: Choose the technology settings used to construct examples for this sample.\nValue: WGS and WES select short-read genome and exome presets. PACBIO and ONT_R104 select the corresponding long-read presets. HYBRID_PACBIO_ILLUMINA selects hybrid reads. MASSEQ selects the MAS-Seq preset.\nIf omitted: Supply one of the driver's presets.\nConditions: Select a preset matching the input assay. The end-to-end fixture exercises WGS on the packaged CPU runtime.\nExample: Use WGS for the example short-read data.",
          "taffish:cli": {
            "origin": "local",
            "long": "--model_type"
          }
        },
        {
          "id": "reference",
          "label": "Indexed reference FASTA",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--ref",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Set the reference sequence and coordinate system used to interpret sample records.\nValue: One uncompressed FASTA with an adjacent .fai index for this form.\nIf omitted: Supply the reference used to align the sample.\nConditions: Contig names, lengths and bases must agree with the alignment and any truth or interval inputs. CRAM decoding can require these same bases.\nExample: Use reference.fa with reference.fa.fai.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ref"
          },
          "secondaryFiles": [
            {
              "pattern": ".fai",
              "required": true
            }
          ]
        },
        {
          "id": "reads",
          "label": "Indexed aligned reads",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 15,
            "prefix": "--reads",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the coordinate-sorted alignment for this sample.\nValue: One BAM or CRAM with its matching BAI, CSI or CRAI index, as appropriate.\nIf omitted: Supply the alignment for this use.\nConditions: Provide the matching reference FASTA and recognizable sample read groups. The runner must stage the actual index alongside its primary file.\nExample: Use reads.bam with reads.bam.bai, or reads.cram with reads.cram.crai.",
          "taffish:cli": {
            "origin": "local",
            "long": "--reads"
          },
          "secondaryFiles": [
            {
              "pattern": ".bai",
              "required": false
            },
            {
              "pattern": "^.bai",
              "required": false
            },
            {
              "pattern": ".csi",
              "required": false
            },
            {
              "pattern": "^.csi",
              "required": false
            },
            {
              "pattern": ".crai",
              "required": false
            },
            {
              "pattern": "^.crai",
              "required": false
            }
          ]
        },
        {
          "id": "truth",
          "label": "Indexed truth variants",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 20,
            "prefix": "--truth_variants",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Assign labels to candidates by comparing them with truth genotypes.\nValue: A BGZF-compressed VCF with the truth sample and its index.\nIf omitted: Supply truth variants for this task.\nConditions: Use the same reference, sample and contig naming convention as the reads. Keep the corresponding tabix or CSI index adjacent.\nExample: Use truth.vcf.gz with truth.vcf.gz.tbi.",
          "taffish:cli": {
            "origin": "local",
            "long": "--truth_variants"
          },
          "secondaryFiles": [
            {
              "pattern": ".tbi",
              "required": false
            },
            {
              "pattern": ".csi",
              "required": false
            }
          ]
        },
        {
          "id": "confident",
          "label": "Confident labeling regions",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 25,
            "prefix": "--confident_regions",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Restrict label assignment to regions with reliable truth information.\nValue: A BED file with reference contig, zero-based start and exclusive end.\nIf omitted: Supply the confident-region file for this task.\nConditions: Choose regions for the truth sample on the same coordinate assembly.\nExample: Use region.bed covering the synthetic variant.",
          "taffish:cli": {
            "origin": "local",
            "long": "--confident_regions"
          }
        },
        {
          "id": "labeler",
          "label": "Truth-labeling algorithm",
          "type": "string",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--labeler_algorithm",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose how candidate alleles are matched to the truth genotypes while creating labeled examples.\nValue: A labeler name supported by this release's make_examples implementation.\nIf omitted: This form requires a name. The driver passes its selected value to make_examples.\nConditions: Use an algorithm compatible with the truth file. Extra settings are needed by specialized labelers.\nExample: Use haplotype_labeler for the tested controls.",
          "taffish:cli": {
            "origin": "local",
            "long": "--labeler_algorithm"
          }
        },
        {
          "id": "output",
          "label": "variant VCF",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 35,
            "prefix": "--output_vcf",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write one row per reported variant site and a genotype column for the sample.\nValue: A VCF filename. Use the .vcf.gz suffix for BGZF compression and the associated index.\nIf omitted: Supply a destination for this task.\nConditions: Choose a writable relative path inside the job. Existing files at that destination may be replaced.\nExample: Use calls.vcf.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output_vcf"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "region",
          "label": "Reference interval",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "--regions",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Limit processing to specified parts of the reference.\nValue: A contig or a one-based inclusive interval. The native option also accepts space-separated intervals or accessible BED/BEDPE paths.\nIf omitted: The program uses its ordinary set of eligible contigs.\nConditions: Use contig names present in the FASTA and alignments. BED coordinates use a zero-based start and an exclusive end. Textual paths must already be visible to the wrapper.\nExample: Use chr20:1951-2200 for the 250-base test interval.",
          "taffish:cli": {
            "origin": "local",
            "long": "--regions"
          }
        },
        {
          "id": "shards",
          "label": "Parallel example shards",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 45,
            "prefix": "--num_shards"
          },
          "doc": "Purpose: Split example generation into this many numbered tasks.\nValue: A positive integer shard count.\nIf omitted: The driver uses one shard.\nConditions: Increasing the count creates more intermediate files and concurrent processes. Allocate the matching resources.\nExample: Use 1 for a single shard.",
          "taffish:cli": {
            "origin": "local",
            "long": "--num_shards"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the make_examples and labeled_examples_to_vcf commands.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Diagnostic log",
          "type": "File",
          "doc": "Inspect setup, labeling and output errors.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "variants",
          "type": "File",
          "label": "Truth-label VCF",
          "doc": "Read candidate genotypes derived from labels. A missing site can reflect candidate generation. Compare with the original truth VCF.",
          "outputBinding": {
            "glob": "$(inputs.output)"
          },
          "secondaryFiles": [
            {
              "pattern": ".tbi",
              "required": false
            }
          ]
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "All named tasks here take named files, directories or no data. Leave stdin unused."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Read the make_examples and labeled_examples_to_vcf commands."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect setup, labeling and output errors."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Other release options outside this task: --dry_run, --haploid_contigs, --intermediate_results_dir, --logging_dir, --make_examples_extra_args, --par_regions_bed, --sample_name, --version."
        ],
        "missingOutputs": [
          "The driver selects or creates an intermediate directory even in dry-run mode. Temporary intermediate records are outside the output ports."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_oracle_inference-full/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The recorded synthetic job or native query reached the fixed CPU executable. Read the receipt for its exact scope and native exit."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/jobs-03/oracle-vcf--label--minimal/result.json"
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
                "input": "model"
              },
              {
                "input": "reference"
              },
              {
                "input": "reads"
              },
              {
                "input": "truth"
              },
              {
                "input": "confident"
              },
              {
                "input": "labeler"
              },
              {
                "input": "output"
              },
              {
                "input": "region"
              },
              {
                "input": "shards"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "output-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "output"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_oracle_inference-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/run_oracle_inference.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_oracle_inference.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-01/oracle/result.json"
            ]
          },
          {
            "key": "positive-shards",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "shards"
              },
              "value": 1
            },
            "doc": "Use at least one shard.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_oracle_inference-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/run_oracle_inference.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_oracle_inference.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-01/oracle/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "shards"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "label",
            "label": "Recover truth-labeled candidate genotypes",
            "doc": "Compare the returned VCF with the supplied truth records.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "model"
              },
              {
                "input": "reference"
              },
              {
                "input": "reads"
              },
              {
                "input": "truth"
              },
              {
                "input": "confident"
              },
              {
                "input": "labeler"
              },
              {
                "input": "output"
              },
              {
                "input": "region"
              },
              {
                "input": "shards"
              }
            ],
            "common": [
              {
                "input": "model"
              },
              {
                "input": "reference"
              },
              {
                "input": "reads"
              },
              {
                "input": "truth"
              },
              {
                "input": "confident"
              },
              {
                "input": "labeler"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Compare the returned VCF with the supplied truth records.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": "WGS"
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "truth"
                    },
                    "value": {
                      "class": "File",
                      "location": "truth.vcf.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "confident"
                    },
                    "value": {
                      "class": "File",
                      "location": "region.bed"
                    }
                  },
                  {
                    "ref": {
                      "input": "labeler"
                    },
                    "value": "haplotype_labeler"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "oracle.vcf.gz"
                  }
                ]
              },
              {
                "key": "interval",
                "doc": "Limit example generation to the tested interval in one shard.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": "WGS"
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "truth"
                    },
                    "value": {
                      "class": "File",
                      "location": "truth.vcf.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "confident"
                    },
                    "value": {
                      "class": "File",
                      "location": "region.bed"
                    }
                  },
                  {
                    "ref": {
                      "input": "labeler"
                    },
                    "value": "haplotype_labeler"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "oracle.vcf.gz"
                  },
                  {
                    "ref": {
                      "input": "region"
                    },
                    "value": "chr20:1951-2200"
                  },
                  {
                    "ref": {
                      "input": "shards"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "variants",
              "working_directory"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_oracle_inference-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/run_oracle_inference.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_oracle_inference.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-01/oracle/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the make_examples and labeled_examples_to_vcf commands.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_oracle_inference-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/run_oracle_inference.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_oracle_inference.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-01/oracle/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect setup, labeling and output errors.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_oracle_inference-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/run_oracle_inference.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_oracle_inference.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-01/oracle/result.json"
            ]
          },
          {
            "key": "variants",
            "label": "Truth-label VCF",
            "doc": "Read candidate genotypes derived from labels. A missing site can reflect candidate generation. Compare with the original truth VCF.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/run_oracle_inference-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/run_oracle_inference.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_oracle_inference.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stages-01/oracle/result.json"
            ]
          },
          {
            "key": "working_directory",
            "label": "Intermediate directory",
            "doc": "The driver selects or creates an intermediate directory before running or previewing the stages. The temporary default can disappear when the container exits.",
            "kind": "side-effect",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/run_oracle_inference.py"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "partial",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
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
      "id": "#train-model",
      "class": "CommandLineTool",
      "label": "Train from a configured pair of labeled datasets",
      "doc": "Use a trusted DeepVariant Python configuration defining training and tuning dataset descriptions, model architecture, optimization settings and the expected number of examples. A full training run requires the corresponding compute and data.",
      "baseCommand": [
        "taf-deepvariant",
        "train"
      ],
      "inputs": [
        {
          "id": "configuration",
          "label": "Trusted training configuration",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--config",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load the ml_collections configuration used by DeepVariant's trainer.\nValue: A Python config file defining get_config() and returning a complete ml_collections.ConfigDict with train_dataset_pbtxt and tune_dataset_pbtxt. Keep the preset definitions in the config file or in modules importable from the trainer.\nIf omitted: Supply a config defining both datasets and training settings.\nConditions: Both dataset descriptions and their labeled TFRecords must be visible inside the job. Keep example_info.json beside each dataset. Config files execute Python when loaded. A single scheduled step at iteration size one can calculate zero optimizer updates in this release.\nExample: Use train-config.py with train_dataset_pbtxt and tune_dataset_pbtxt pointing to staged local data.",
          "taffish:cli": {
            "origin": "local",
            "long": "--config"
          }
        },
        {
          "id": "experiment",
          "label": "Experiment directory",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--experiment_dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Place checkpoints, training and tuning summaries and backup state under this directory.\nValue: A writable relative directory name for the new experiment.\nIf omitted: Supply a destination for this task.\nConditions: Choose a writable relative path inside the job. Existing files at that destination may be replaced.\nExample: Use experiment.",
          "taffish:cli": {
            "origin": "local",
            "long": "--experiment_dir"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "strategy",
          "label": "TensorFlow distribution strategy",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "mirrored",
                "tpu"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--strategy"
          },
          "doc": "Purpose: Select how the training step is distributed.\nValue: mirrored uses TensorFlow mirrored distribution. tpu requires a suitable TPU runtime.\nIf omitted: The native default is mirrored.\nConditions: The pinned TAFFISH release is a CPU image. TPU use was not exercised.\nExample: Use mirrored on the local CPU runtime.",
          "taffish:cli": {
            "origin": "local",
            "long": "--strategy"
          }
        },
        {
          "id": "debug",
          "label": "Eager debugging",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--debug"
          },
          "doc": "Purpose: Enable eager TensorFlow execution and data debugging.\nValue: A switch taking no value.\nIf omitted: Training uses the normal non-debug execution path.\nConditions: Debug execution changes performance and can expose runtime diagnostics.\nExample: Enable --debug for a debugging run.",
          "taffish:cli": {
            "origin": "local",
            "long": "--debug"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Monitor training messages.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Diagnostic log",
          "type": "File",
          "doc": "Inspect configuration, dataset, strategy and resource errors before interpreting training summaries.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "experiment_files",
          "type": "Directory",
          "label": "Experiment files",
          "doc": "Read the checkpoints and training/tuning summaries under the requested experiment directory. Assess validation on an independently chosen dataset.",
          "outputBinding": {
            "glob": "$(inputs.experiment)"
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
          "doc": "Monitor training messages."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect configuration, dataset, strategy and resource errors before interpreting training summaries."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "Other release options outside this task: --leader."
        ],
        "missingOutputs": [],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/train-full/stdout"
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
                "input": "configuration"
              },
              {
                "input": "experiment"
              },
              {
                "input": "strategy"
              },
              {
                "input": "debug"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "experiment-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "experiment"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/train-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/train.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/train.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/dv_config.py"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "train",
            "label": "Train with local datasets",
            "doc": "Set the dataset and example-info paths in the trusted config before invoking the trainer. Retain the experiment directory.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "configuration"
              },
              {
                "input": "experiment"
              },
              {
                "input": "strategy"
              },
              {
                "input": "debug"
              }
            ],
            "common": [
              {
                "input": "configuration"
              },
              {
                "input": "experiment"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Set the dataset and example-info paths in the trusted config before invoking the trainer. Retain the experiment directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "configuration"
                    },
                    "value": {
                      "class": "File",
                      "location": "train-config.py"
                    }
                  },
                  {
                    "ref": {
                      "input": "experiment"
                    },
                    "value": "experiment"
                  }
                ]
              },
              {
                "key": "debug",
                "doc": "Select mirrored execution and enable eager debugging.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "configuration"
                    },
                    "value": {
                      "class": "File",
                      "location": "train-config.py"
                    }
                  },
                  {
                    "ref": {
                      "input": "experiment"
                    },
                    "value": "experiment"
                  },
                  {
                    "ref": {
                      "input": "strategy"
                    },
                    "value": "mirrored"
                  },
                  {
                    "ref": {
                      "input": "debug"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "experiment_files"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/train-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/train.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/train.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/dv_config.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Monitor training messages.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/train-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/train.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/train.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/dv_config.py"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect configuration, dataset, strategy and resource errors before interpreting training summaries.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/train-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/train.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/train.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/dv_config.py"
            ]
          },
          {
            "key": "experiment_files",
            "label": "Experiment files",
            "doc": "Read the checkpoints and training/tuning summaries under the requested experiment directory. Assess validation on an independently chosen dataset.",
            "kind": "directory",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/train-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/train.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/train.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/dv_config.py"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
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
      "id": "#export-model",
      "class": "CommandLineTool",
      "label": "Convert training weights to TensorFlow SavedModel",
      "doc": "Rebuild the release architecture for a compatible training checkpoint, restore its weights, then save the inference model and copy its channel metadata.",
      "baseCommand": [
        "taf-deepvariant",
        "convert_to_saved_model"
      ],
      "inputs": [
        {
          "id": "checkpoint",
          "label": "TensorFlow checkpoint prefix",
          "type": "string",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--checkpoint",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Identify the named training weights to restore.\nValue: A visible path prefix such as /data/run/checkpoints/checkpoint-50, shared by the .index file and data shards.\nIf omitted: Supply the training checkpoint prefix.\nConditions: Prepare the full compatible TensorFlow training checkpoint under a directory mounted in the wrapper. An exported SavedModel directory has a different layout.\nExample: Use /data/run/checkpoints/checkpoint-50 when that trained checkpoint is available.",
          "taffish:cli": {
            "origin": "local",
            "long": "--checkpoint"
          }
        },
        {
          "id": "info",
          "label": "Model example information",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--model_example_info_json",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the input tensor shape and copy the metadata into the exported model.\nValue: One matching JSON containing the trained example shape and channel layout.\nIf omitted: Supply the model information file.\nConditions: The shape must fit the release architecture and weights. Use metadata from the same model.\nExample: Use model.example_info.json from the selected WGS checkpoint.",
          "taffish:cli": {
            "origin": "local",
            "long": "--model_example_info_json"
          }
        },
        {
          "id": "output",
          "label": "SavedModel output directory",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 15,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose where TensorFlow writes the exported model and its metadata.\nValue: An unused writable directory name.\nIf omitted: Supply a destination for this task.\nConditions: Choose a writable relative path inside the job. Existing files at that destination may be replaced.\nExample: Use saved-model.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output"
          },
          "taffish:role": "output-path"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the export messages.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Diagnostic log",
          "type": "File",
          "doc": "Inspect errors when the checkpoint prefix, tensor shape or restore signature does not match the trained model.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "saved_model",
          "type": "Directory",
          "label": "SavedModel directory",
          "doc": "The export contains saved_model.pb, weight variables and the copied model.example_info.json.",
          "outputBinding": {
            "glob": "$(inputs.output)"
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
          "doc": "Read the export messages."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect errors when the checkpoint prefix, tensor shape or restore signature does not match the trained model."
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
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/convert_to_saved_model-full/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The pinned converter restored the WGS variables checkpoint. The exported SavedModel scored one synthetic candidate."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/export-01/result.json"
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
                "input": "checkpoint"
              },
              {
                "input": "info"
              },
              {
                "input": "output"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "output-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "output"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/convert_to_saved_model-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/convert_to_saved_model.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/convert_to_saved_model.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/export-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "export",
            "label": "Export compatible checkpoint weights",
            "doc": "Restore the explicit variables/variables prefix of the packaged WGS model with its matching metadata and collect the SavedModel directory.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "checkpoint"
              },
              {
                "input": "info"
              },
              {
                "input": "output"
              }
            ],
            "common": [
              {
                "input": "checkpoint"
              },
              {
                "input": "info"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Restore the explicit variables/variables prefix of the packaged WGS model with its matching metadata and collect the SavedModel directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "checkpoint"
                    },
                    "value": "/opt/models/wgs/variables/variables"
                  },
                  {
                    "ref": {
                      "input": "info"
                    },
                    "value": {
                      "class": "File",
                      "location": "model.example_info.json"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "saved-model"
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "saved_model"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/convert_to_saved_model-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/convert_to_saved_model.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/convert_to_saved_model.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/export-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the export messages.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/convert_to_saved_model-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/convert_to_saved_model.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/convert_to_saved_model.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/export-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect errors when the checkpoint prefix, tensor shape or restore signature does not match the trained model.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/convert_to_saved_model-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/convert_to_saved_model.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/convert_to_saved_model.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/export-01/result.json"
            ]
          },
          {
            "key": "saved_model",
            "label": "SavedModel directory",
            "doc": "The export contains saved_model.pb, weight variables and the copied model.example_info.json.",
            "kind": "directory",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/convert_to_saved_model-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/convert_to_saved_model.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/convert_to_saved_model.py",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/export-01/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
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
      "id": "#streaming-help",
      "class": "CommandLineTool",
      "label": "Inspect streaming pipeline setup",
      "doc": "Read the release-specific options before preparing shared-memory streaming. The executable coordinates make_examples, call_variants and postprocess_variants with separate stage flag files, a shard count, a shared-memory prefix and a buffer allocation per shard.",
      "baseCommand": [
        "taf-deepvariant",
        "fast_pipeline",
        "--helpfull"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the six settings in the deepvariant/fast_pipeline.cc section. The packaged C++ help prints its text and exits with status 1.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Diagnostic log",
          "type": "File",
          "doc": "Inspect diagnostics for unsupported options. The --helpxml switch is unavailable in this executable.",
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
          "role": "data",
          "doc": "Read the six settings in the deepvariant/fast_pipeline.cc section. The packaged C++ help prints its text and exits with status 1."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect diagnostics for unsupported options. The --helpxml switch is unavailable in this executable."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "This query covers option inspection. Choose the streaming-call task for the three stage flag files, native shared-memory settings and collected results.",
          "Other release options outside this task: --buffer_size, --call_variants_flags, --make_example_flags, --num_shards, --postprocess_variants_flags, --shm_prefix."
        ],
        "missingOutputs": [],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/fast_pipeline-full/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The recorded synthetic job or native query reached the fixed CPU executable. Read the receipt for its exact scope and native exit."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/jobs-03/streaming-help--inspect--minimal/result.json"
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
            "key": "inspect",
            "label": "Read the streaming configuration",
            "doc": "Inspect --make_example_flags, --call_variants_flags and --postprocess_variants_flags, then the native shard and buffer options.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Inspect --make_example_flags, --call_variants_flags and --postprocess_variants_flags, then the native shard and buffer options.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/fast_pipeline-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/fast_pipeline.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/fast_pipeline-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/flags-01/fast_pipeline-xml/stderr"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the six settings in the deepvariant/fast_pipeline.cc section. The packaged C++ help prints its text and exits with status 1.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/fast_pipeline-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/fast_pipeline.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/fast_pipeline-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/flags-01/fast_pipeline-xml/stderr"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect diagnostics for unsupported options. The --helpxml switch is unavailable in this executable.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/fast_pipeline-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/fast_pipeline.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/fast_pipeline-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/flags-01/fast_pipeline-xml/stderr"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#streaming-call",
      "class": "CommandLineTool",
      "label": "Stream candidate images between DeepVariant stages",
      "doc": "Run the native make_examples and call_variants stages through shared memory. Supply their stage-specific flag files and one for postprocessing. Both the downstream variant VCF and any score shards are written at paths chosen in those files.",
      "baseCommand": [
        "taf-deepvariant",
        "fast_pipeline"
      ],
      "inputs": [
        {
          "id": "example_flags",
          "label": "Example-generation flags",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--make_example_flags",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Choose the indexed reference, alignment, interval, image channels and logical examples path.\nValue: A local stage flag file with one --name=value per line. For example, set --mode=calling, --ref, --reads, --examples and --channel_list in this file.\nIf omitted: Supply each of the three stage files for a complete streaming run.\nConditions: Inputs named in the file must be visible from the wrapper. Use job-relative output names. Keep shared references, the image layout and the number of writer shards consistent across files.\nExample: Use make.flags.",
          "taffish:cli": {
            "origin": "local",
            "long": "--make_example_flags"
          }
        },
        {
          "id": "call_flags",
          "label": "Inference flags",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--call_variants_flags",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Choose the packaged checkpoint, input image stream settings and score-shard basename.\nValue: A local stage flag file with one --name=value per line. For the short-read example set --checkpoint=/opt/models/wgs, --examples=examples.tfrecord.gz and --outfile=scores.tfrecord.gz.\nIf omitted: Supply each of the three stage files for a complete streaming run.\nConditions: Inputs named in the file must be visible from the wrapper. Use job-relative output names. Keep shared references, the image layout and the number of writer shards consistent across files.\nExample: Use call.flags.",
          "taffish:cli": {
            "origin": "local",
            "long": "--call_variants_flags"
          }
        },
        {
          "id": "post_flags",
          "label": "Postprocessing flags",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 15,
            "prefix": "--postprocess_variants_flags",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Choose the complete scored shard series, reference and final VCF path.\nValue: A local stage flag file with one --name=value per line. For one writer use --infile=scores@1.tfrecord.gz and --outfile=stream.vcf.gz with the matching --ref.\nIf omitted: Supply each of the three stage files for a complete streaming run.\nConditions: Inputs named in the file must be visible from the wrapper. Use job-relative output names. Keep shared references, the image layout and the number of writer shards consistent across files.\nExample: Use post.flags.",
          "taffish:cli": {
            "origin": "local",
            "long": "--postprocess_variants_flags"
          }
        },
        {
          "id": "shards",
          "label": "Number of producer shards",
          "type": "int",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--num_shards"
          },
          "doc": "Purpose: Start the requested number of example-generation tasks.\nValue: A positive shard count.\nIf omitted: Supply a count for this job. The binary's option default is zero.\nConditions: Each shard needs its own shared-memory allocation and an appropriate input partition.\nExample: Use 1 for the one-shard example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--num_shards"
          }
        },
        {
          "id": "namespace",
          "label": "Shared-memory prefix",
          "type": "string",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--shm_prefix",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Identify the shared-memory objects used by the producer and consumer processes.\nValue: A nonempty prefix unique to this streaming job.\nIf omitted: The command's empty default cannot identify a streaming buffer for this use.\nConditions: Use a fresh job-specific name when jobs share an IPC namespace.\nExample: Use dv_example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--shm_prefix"
          }
        },
        {
          "id": "buffer_bytes",
          "label": "Bytes of shared memory per shard",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--buffer_size"
          },
          "doc": "Purpose: Allocate the transport buffer for each example-generation shard.\nValue: An integer from 200000 through 1073741824 bytes, inclusive, as checked by make_examples.\nIf omitted: The release binary defaults to 10485760 bytes per shard.\nConditions: The container must have enough shared memory for all shard buffers and synchronization objects.\nExample: Use 10485760 for the tested single shard.",
          "taffish:cli": {
            "origin": "local",
            "long": "--buffer_size"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The child programs can print run messages on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Diagnostic log",
          "type": "File",
          "doc": "Inspect each child's diagnostics and open the final VCF to check the completed run.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "variant_files",
          "label": "VCF files",
          "doc": "Compressed variant outputs named in the postprocessing flags. Inspect the sample column, alleles and index.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": "*.vcf.gz"
          },
          "secondaryFiles": [
            {
              "pattern": ".tbi",
              "required": false
            },
            {
              "pattern": ".csi",
              "required": false
            }
          ]
        },
        {
          "id": "score_files",
          "label": "Score shards",
          "doc": "Serialized prediction shards named by the inference flag file.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": "*-of-*.tfrecord.gz"
          }
        },
        {
          "id": "metadata",
          "label": "Example channel metadata",
          "doc": "Layout metadata written for the image stream.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": "*.example_info.json"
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
          "doc": "The child programs can print run messages on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect each child's diagnostics and open the final VCF to check the completed run."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "These ports collect top-level .vcf.gz, numbered score TFRecords and example metadata. Other destinations or outputs enabled by stage files require separate retrieval."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/fast_pipeline-full/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "One native shared-memory shard was run on synthetic reads. The resulting VCF contains the prepared heterozygous site."
          ],
          "evidence": "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stream-01/result.json"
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
                "input": "example_flags"
              },
              {
                "input": "call_flags"
              },
              {
                "input": "post_flags"
              },
              {
                "input": "shards"
              },
              {
                "input": "namespace"
              },
              {
                "input": "buffer_bytes"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "positive-shards",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "shards"
              },
              "value": 1
            },
            "doc": "Use at least one producer shard.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/fast_pipeline-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/fast_pipeline.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stream-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stream-01/flags/make.flags",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stream-source-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/make_examples_options.py"
            ]
          },
          {
            "key": "nonempty-prefix",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "namespace"
              },
              "value": ""
            },
            "doc": "Supply a nonempty streaming prefix.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/fast_pipeline-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/fast_pipeline.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stream-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stream-01/flags/make.flags",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stream-source-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/make_examples_options.py"
            ]
          },
          {
            "key": "buffer-ge",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "buffer_bytes"
              },
              "value": 200000
            },
            "doc": "Use the supported shared-memory range.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/fast_pipeline-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/fast_pipeline.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stream-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stream-01/flags/make.flags",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stream-source-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/make_examples_options.py"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "buffer_bytes"
              }
            }
          },
          {
            "key": "buffer-le",
            "severity": "error",
            "assert": {
              "op": "le",
              "ref": {
                "input": "buffer_bytes"
              },
              "value": 1073741824
            },
            "doc": "Use the supported shared-memory range.",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/fast_pipeline-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/fast_pipeline.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stream-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stream-01/flags/make.flags",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stream-source-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/make_examples_options.py"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "buffer_bytes"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "stream",
            "label": "Stream candidate images between DeepVariant stages",
            "doc": "Use all three prepared files in a shared working directory, then open stream.vcf.gz and its index.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "example_flags"
              },
              {
                "input": "call_flags"
              },
              {
                "input": "post_flags"
              },
              {
                "input": "shards"
              },
              {
                "input": "namespace"
              },
              {
                "input": "buffer_bytes"
              }
            ],
            "common": [
              {
                "input": "example_flags"
              },
              {
                "input": "call_flags"
              },
              {
                "input": "post_flags"
              },
              {
                "input": "shards"
              },
              {
                "input": "namespace"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use all three prepared files in a shared working directory, then open stream.vcf.gz and its index.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "example_flags"
                    },
                    "value": {
                      "class": "File",
                      "location": "make.flags"
                    }
                  },
                  {
                    "ref": {
                      "input": "call_flags"
                    },
                    "value": {
                      "class": "File",
                      "location": "call.flags"
                    }
                  },
                  {
                    "ref": {
                      "input": "post_flags"
                    },
                    "value": {
                      "class": "File",
                      "location": "post.flags"
                    }
                  },
                  {
                    "ref": {
                      "input": "shards"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "namespace"
                    },
                    "value": "dv_example"
                  }
                ]
              },
              {
                "key": "buffer",
                "doc": "Use an explicit ten-mebibyte buffer in the single-shard example.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "example_flags"
                    },
                    "value": {
                      "class": "File",
                      "location": "make.flags"
                    }
                  },
                  {
                    "ref": {
                      "input": "call_flags"
                    },
                    "value": {
                      "class": "File",
                      "location": "call.flags"
                    }
                  },
                  {
                    "ref": {
                      "input": "post_flags"
                    },
                    "value": {
                      "class": "File",
                      "location": "post.flags"
                    }
                  },
                  {
                    "ref": {
                      "input": "shards"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "namespace"
                    },
                    "value": "dv_example"
                  },
                  {
                    "ref": {
                      "input": "buffer_bytes"
                    },
                    "value": 10485760
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "variant_files",
              "score_files",
              "metadata"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/fast_pipeline-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/fast_pipeline.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stream-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stream-01/flags/make.flags",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stream-source-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/make_examples_options.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The child programs can print run messages on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/fast_pipeline-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/fast_pipeline.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stream-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stream-01/flags/make.flags",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stream-source-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/make_examples_options.py"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect each child's diagnostics and open the final VCF to check the completed run.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/fast_pipeline-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/fast_pipeline.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stream-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stream-01/flags/make.flags",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stream-source-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/make_examples_options.py"
            ]
          },
          {
            "key": "variant_files",
            "label": "VCF files",
            "doc": "Compressed variant outputs named in the postprocessing flags. Inspect the sample column, alleles and index.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/fast_pipeline-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/fast_pipeline.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stream-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stream-01/flags/make.flags",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stream-source-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/make_examples_options.py"
            ]
          },
          {
            "key": "score_files",
            "label": "Score shards",
            "doc": "Serialized prediction shards named by the inference flag file.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/fast_pipeline-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/fast_pipeline.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stream-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stream-01/flags/make.flags",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stream-source-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/make_examples_options.py"
            ]
          },
          {
            "key": "metadata",
            "label": "Example channel metadata",
            "doc": "Layout metadata written for the image stream.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/help-02/fast_pipeline-full/stdout",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/options-01/fast_pipeline.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stream-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stream-01/flags/make.flags",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/stream-source-01/result.json",
              "../../../../../../logs/bio/tools/deepvariant/1.10.0-r2/rev-1/sources-01/observed/modules/deepvariant/make_examples_options.py"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "partial",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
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
    }
  ]
}
