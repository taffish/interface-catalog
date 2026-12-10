{
  "cwlVersion": "v1.2",
  "$namespaces": {
    "taffish": "https://taffish.com/ns/cwl#"
  },
  "taffish:profile": "help-v1-draft5",
  "taffish:revision": 2,
  "taffish:status": "ready",
  "taffish:baseLanguage": "en",
  "taffish:entryCoverage": "complete",
  "taffish:entryBasis": "The tagged launcher exposes the 17 native GTDB-Tk commands, the taxonomy translator under two spellings, the R232 resource helper and the packaging self-check. The package and upstream version and help queries are separate. For classification, prepare R232 and select its location with TAFFISH_GTDBTK_DATA_PATH or the documented read-only mount. Genome paths must be visible inside the container and contain no whitespace. When a CWL runner stages inputs outside the working directory, make those paths visible to the packaged container at the same locations.",
  "taffish:app": {
    "repository": "https://github.com/taffish/gtdbtk",
    "name": "gtdbtk",
    "version": "2.8.0-r1",
    "command": "taf-gtdbtk"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a GTDB-Tk task",
      "doc": "The tagged launcher exposes the 17 native GTDB-Tk commands, the taxonomy translator under two spellings, the R232 resource helper and the packaging self-check. The package and upstream version and help queries are separate. For classification, prepare R232 and select its location with TAFFISH_GTDBTK_DATA_PATH or the documented read-only mount. Genome paths must be visible inside the container and contain no whitespace. When a CWL runner stages inputs outside the working directory, make those paths visible to the packaged container at the same locations.",
      "baseCommand": [
        "taf-gtdbtk",
        "gtdbtk",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the installed GTDB-Tk command menu.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Inspect the captured diagnostic stream and the exit status.",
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
          "doc": "Read the installed GTDB-Tk command menu."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect the captured diagnostic stream and the exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Standard error is available in the captured diagnostics file. Other outputs depend on the selected stage and reference."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#classify-genomes",
            "#trim-alignment",
            "#export-alignment",
            "#strip-internal-labels",
            "#prepare-itol-tree",
            "#name-tree-tips",
            "#de-novo-tree",
            "#identify-markers",
            "#classify-aligned-genomes",
            "#representative-ani",
            "#align-markers",
            "#infer-unrooted-tree",
            "#root-tree",
            "#decorate-tree",
            "#infer-ranks",
            "#test-installation",
            "#check-reference",
            "#translate-taxonomy",
            "#package-help",
            "#package-version",
            "#upstream-version",
            "#reference-plan",
            "#audit-reference",
            "#prepare-reference",
            "#check-package"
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
            "key": "menu",
            "label": "Choose a task",
            "doc": "The tagged launcher exposes the 17 native GTDB-Tk commands, the taxonomy translator under two spellings, the R232 resource helper and the packaging self-check. The package and upstream version and help queries are separate. For classification, prepare R232 and select its location with TAFFISH_GTDBTK_DATA_PATH or the documented read-only mount. Genome paths must be visible inside the container and contain no whitespace. When a CWL runner stages inputs outside the working directory, make those paths visible to the packaged container at the same locations.",
            "kind": "navigation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "No input files or standard input are required."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/menu/stdout"
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the installed command menu.",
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
            "doc": "Read the installed GTDB-Tk command menu.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/menu/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect the captured diagnostic stream and the exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/menu/stdout"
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
      "stderr": "capture.stderr"
    },
    {
      "id": "#classify-genomes",
      "class": "CommandLineTool",
      "label": "Classify genomes against GTDB R232",
      "doc": "Assign GTDB taxonomy to bacterial and archaeal genome assemblies. Mount a complete compatible R232 reference at /refdata. Select assemblies from a directory or a batch TSV and choose a fresh output directory. The native help requires more than 950 GB of RAM to load the unsplit bacterial reference tree. Use a fresh output directory for this release. If a previous ANI screen lacks the unassigned-hits file, the workflow reruns that stage.",
      "baseCommand": [
        "taf-gtdbtk",
        "gtdbtk",
        "classify_wf"
      ],
      "inputs": [
        {
          "id": "genome_dir",
          "label": "Genome directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--genome_dir",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read assemblies from a directory.\nValue: A directory of FASTA genomes matching the selected filename extension.\nIf omitted: Supply a batch TSV instead.\nConditions: Use exactly one of --genome_dir and --batchfile. The default extension is fna. Choose nonempty genome IDs distinct from reference IDs. GTDB-Tk rejects spaces, parentheses, square brackets, commas, semicolons and equals signs in genome IDs. Genome file paths cannot contain spaces.\nExample: genomes",
          "taffish:cli": {
            "origin": "local",
            "long": "--genome_dir"
          }
        },
        {
          "id": "batchfile",
          "label": "Genome batch TSV",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--batchfile",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Associate each assembly with a unique sample ID.\nValue: A tab-separated text file with an assembly path, genome ID and optional translation table on each row.\nIf omitted: Select the genome directory instead.\nConditions: Leave off the header. Paths written inside the TSV must be visible in the container. For an external collection, mount it read-only at the same path used in the TSV. If set, the translation table is 4 or 11. Choose nonempty genome IDs distinct from reference IDs. GTDB-Tk rejects spaces, parentheses, square brackets, commas, semicolons and equals signs in genome IDs. Genome file paths cannot contain spaces.\nExample: batch.tsv",
          "taffish:cli": {
            "origin": "local",
            "long": "--batchfile"
          }
        },
        {
          "id": "out_dir",
          "label": "Classification output directory",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 3,
            "prefix": "--out_dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Collect the taxonomy summaries, run logs and intermediate files.\nValue: A relative output directory name inside the CWL working directory.\nIf omitted: The subcommand requires an output directory.\nConditions: Choose a fresh name. Summaries are produced only for domains with reportable input genomes.\nExample: classification",
          "taffish:cli": {
            "origin": "local",
            "long": "--out_dir"
          }
        },
        {
          "id": "extension",
          "label": "Genome filename extension",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--extension",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select filename suffixes when reading the genome directory.\nValue: An extension without a leading dot, such as fna.\nIf omitted: The native default is fna.\nConditions: Apply to the directory form. A batch TSV supplies its own individual paths.\nExample: fna",
          "taffish:cli": {
            "origin": "local",
            "long": "--extension",
            "short": "-x"
          }
        },
        {
          "id": "prefix",
          "label": "Report filename prefix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--prefix",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the common prefix of output reports.\nValue: A filename prefix without directory separators.\nIf omitted: The native prefix is gtdbtk.\nConditions: Look in the classify subdirectory for the prefix and domain marker set.\nExample: toy",
          "taffish:cli": {
            "origin": "local",
            "long": "--prefix"
          }
        },
        {
          "id": "cpus",
          "label": "CPU threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--cpus"
          },
          "doc": "Purpose: Set the number of CPU workers available to the workflow.\nValue: A positive integer thread count.\nIf omitted: The native default is one CPU.\nConditions: Choose a number within the allocation. Placement parallelism can be set separately.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--cpus"
          }
        },
        {
          "id": "pplacer_cpus",
          "label": "Placement threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--pplacer_cpus"
          },
          "doc": "Purpose: Select the thread count used by pplacer.\nValue: A positive integer number of threads.\nIf omitted: The form supplies no separate placement thread count.\nConditions: Increasing this value can increase placement memory use. A full R232 run has much larger memory needs than the small file examples.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--pplacer_cpus"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read progress and reports from the captured standard output.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Inspect the captured diagnostic stream and the exit status.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "out_dir_result",
          "label": "Classification directory",
          "type": [
            "null",
            "Directory"
          ],
          "doc": "Open classify/<prefix>.bac120.summary.tsv or classify/<prefix>.ar53.summary.tsv for the applicable domain. Read classification and method for each input genome alongside the run diagnostics. When the ANI screen writes its unassigned hits, look in classify/ani_screen/<prefix>.ani_screen_unassigned_hits.tsv.gz. The four columns are user_genome, reference_genome, ani and af. An entry records a comparison, independently of whether the genome received a species assignment.",
          "outputBinding": {
            "glob": "$(inputs.out_dir)"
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
          "doc": "Read progress and reports from the captured standard output."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect the captured diagnostic stream and the exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The installed command help covers additional unbound switches: --place_species, --full_tree, --min_perc_aa, --genes, --force, --scratch_dir, --write_single_copy_genes, --keep_intermediates, --min_af, --tmpdir, --debug, --help.",
          "The installed parser also contains internal switches omitted from its public help."
        ],
        "missingOutputs": [
          "CWL returns the named output inside its working directory. A result directory may contain conditional files and intermediate logs."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf"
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
                "input": "genome_dir"
              },
              {
                "input": "batchfile"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "extension"
              },
              {
                "input": "prefix"
              },
              {
                "input": "cpus"
              },
              {
                "input": "pplacer_cpus"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "select-source",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "genome_dir"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "batchfile"
                  }
                }
              ]
            },
            "doc": "Choose one of the two input sources.",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/classify_wf/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/batchfile.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/output.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/missing-db-directory/result.json",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/missing-db-batch/result.json",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/exclusive-sources/result.json"
            ]
          },
          {
            "key": "exclusive-sources",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "genome_dir"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "batchfile"
                    }
                  }
                ]
              }
            },
            "doc": "Supply only one source for this operation.",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/classify_wf/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/batchfile.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/output.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/missing-db-directory/result.json",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/missing-db-batch/result.json",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/exclusive-sources/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "directory",
            "label": "Classify the assemblies in one directory",
            "doc": "Mount the complete R232 reference read-only. Place assembly FASTA files ending in .fna inside genomes. Inspect the domain summary in the classification directory after a successful run.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "genome_dir"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "cpus"
              },
              {
                "input": "prefix"
              },
              {
                "input": "extension"
              }
            ],
            "common": [
              {
                "input": "genome_dir"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "cpus"
              },
              {
                "input": "prefix"
              },
              {
                "input": "extension"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Mount the complete R232 reference read-only. Place assembly FASTA files ending in .fna inside genomes. Inspect the domain summary in the classification directory after a successful run.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genome_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "genomes"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "classification"
                  },
                  {
                    "ref": {
                      "input": "cpus"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "toy"
                  },
                  {
                    "ref": {
                      "input": "extension"
                    },
                    "value": "fna"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-directory",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "genome_dir"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "out_dir"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/classify_wf/stdout",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/batchfile.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/output.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/missing-db-directory/result.json",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/missing-db-batch/result.json",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/exclusive-sources/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "out_dir-result"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/classify_wf/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/batchfile.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/output.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/missing-db-directory/result.json",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/missing-db-batch/result.json",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/exclusive-sources/result.json"
            ]
          },
          {
            "key": "batch",
            "label": "Classify genomes listed in a batch file",
            "doc": "Mount the complete R232 reference read-only. Give each row a container-visible FASTA path and a distinct sample ID. Mount the referenced files as well as the TSV. Inspect the domain summary in the classification directory after a successful run.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "batchfile"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "cpus"
              },
              {
                "input": "prefix"
              },
              {
                "input": "pplacer_cpus"
              }
            ],
            "common": [
              {
                "input": "batchfile"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "cpus"
              },
              {
                "input": "prefix"
              },
              {
                "input": "pplacer_cpus"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Mount the complete R232 reference read-only. Give each row a container-visible FASTA path and a distinct sample ID. Mount the referenced files as well as the TSV. Inspect the domain summary in the classification directory after a successful run.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "batchfile"
                    },
                    "value": {
                      "class": "File",
                      "location": "batch.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "classification"
                  },
                  {
                    "ref": {
                      "input": "cpus"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "toy"
                  },
                  {
                    "ref": {
                      "input": "pplacer_cpus"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-batch",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "batchfile"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "out_dir"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/classify_wf/stdout",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/batchfile.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/output.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/missing-db-directory/result.json",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/missing-db-batch/result.json",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/exclusive-sources/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "out_dir-result"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/classify_wf/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/batchfile.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/output.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/missing-db-directory/result.json",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/missing-db-batch/result.json",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/exclusive-sources/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read progress and reports from the captured standard output.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/classify_wf/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/batchfile.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/output.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/missing-db-directory/result.json",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/missing-db-batch/result.json",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/exclusive-sources/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect the captured diagnostic stream and the exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/classify_wf/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/batchfile.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/output.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/missing-db-directory/result.json",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/missing-db-batch/result.json",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/exclusive-sources/result.json"
            ]
          },
          {
            "key": "out_dir-result",
            "label": "Classification directory",
            "doc": "Open classify/<prefix>.bac120.summary.tsv or classify/<prefix>.ar53.summary.tsv for the applicable domain. Read classification and method for each input genome alongside the run diagnostics. When the ANI screen writes its unassigned hits, look in classify/ani_screen/<prefix>.ani_screen_unassigned_hits.tsv.gz. The four columns are user_genome, reference_genome, ani and af. An entry records a comparison, independently of whether the genome received a species assignment.",
            "kind": "directory",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/classify_wf/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/batchfile.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/output.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/missing-db-directory/result.json",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/missing-db-batch/result.json",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/exclusive-sources/result.json",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/ani-format-01/result.json"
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
      "id": "#trim-alignment",
      "class": "CommandLineTool",
      "label": "Select alignment columns with a mask",
      "doc": "Read an untrimmed aligned FASTA and retain the columns selected by a custom mask or a domain-specific GTDB reference mask.",
      "baseCommand": [
        "taf-gtdbtk",
        "gtdbtk",
        "trim_msa"
      ],
      "inputs": [
        {
          "id": "untrimmed_msa",
          "label": "Aligned FASTA",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--untrimmed_msa",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the aligned sequences to trim.\nValue: An aligned FASTA file with the same column order as the mask.\nIf omitted: The command requires the untrimmed alignment.\nConditions: Keep every sequence compatible with the selected mask length. Even the custom-mask command checks the configured reference version at startup.\nExample: aligned.faa",
          "taffish:cli": {
            "origin": "local",
            "long": "--untrimmed_msa"
          }
        },
        {
          "id": "output",
          "label": "Trimmed alignment filename",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write an aligned FASTA containing the retained columns.\nValue: A relative filename in the CWL working directory.\nIf omitted: An output filename is required.\nConditions: Use a new output file. Sequence identifiers are retained.\nExample: trimmed.faa",
          "taffish:cli": {
            "origin": "local",
            "long": "--output"
          }
        },
        {
          "id": "mask_file",
          "label": "Custom column mask",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "prefix": "--mask_file",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read a user-supplied column mask.\nValue: A text mask with one character per source column. A 1 retains that column.\nIf omitted: Select a bacterial or archaeal reference mask instead.\nConditions: The input alignment must follow the mask column order. Choose exactly one mask source.\nExample: custom.mask",
          "taffish:cli": {
            "origin": "local",
            "long": "--mask_file"
          }
        },
        {
          "id": "reference_mask",
          "label": "GTDB reference mask",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--reference_mask",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select a mask from the mounted reference package.\nValue: Use bac for the bacterial bac120 alignment or arc for the archaeal ar53 alignment.\nIf omitted: Provide a custom mask file instead.\nConditions: Choose the domain that produced the untrimmed input alignment. The version-matched mask must exist in the reference package.\nExample: bac",
          "taffish:cli": {
            "origin": "local",
            "long": "--reference_mask"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read progress and reports from the captured standard output.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Inspect the captured diagnostic stream and the exit status.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "output_result",
          "label": "Trimmed alignment",
          "type": [
            "null",
            "File"
          ],
          "doc": "Read the named FASTA and compare the columns labelled 1 in the chosen mask. The input sequence headers are preserved.",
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
          "doc": "Read progress and reports from the captured standard output."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect the captured diagnostic stream and the exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The installed command help covers additional unbound switches: --debug, --help."
        ],
        "missingOutputs": [
          "CWL returns the named output inside its working directory. A result directory may contain conditional files and intermediate logs."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf"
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
                "input": "untrimmed_msa"
              },
              {
                "input": "output"
              },
              {
                "input": "mask_file"
              },
              {
                "input": "reference_mask"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "select-source",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "mask_file"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "reference_mask"
                  }
                }
              ]
            },
            "doc": "Choose one of the two input sources.",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/trim_msa/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/misc.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/result.json"
            ]
          },
          {
            "key": "exclusive-sources",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "mask_file"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "reference_mask"
                    }
                  }
                ]
              }
            },
            "doc": "Supply only one source for this operation.",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/trim_msa/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/misc.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/result.json"
            ]
          },
          {
            "key": "reference-domain",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "reference_mask"
                  },
                  "value": "bac"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "reference_mask"
                  },
                  "value": "arc"
                }
              ]
            },
            "doc": "The reference mask must be arc or bac.",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/trim_msa/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/misc.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "reference_mask"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "custom",
            "label": "Use a custom mask",
            "doc": "Choose the custom mask file and inspect the named aligned FASTA.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "untrimmed_msa"
              },
              {
                "input": "output"
              },
              {
                "input": "mask_file"
              }
            ],
            "common": [
              {
                "input": "untrimmed_msa"
              },
              {
                "input": "output"
              },
              {
                "input": "mask_file"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose the custom mask file and inspect the named aligned FASTA.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "untrimmed_msa"
                    },
                    "value": {
                      "class": "File",
                      "location": "aligned.faa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "trimmed.faa"
                  },
                  {
                    "ref": {
                      "input": "mask_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "custom.mask"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-custom",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "untrimmed_msa"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "output"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "mask_file"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/trim_msa/stdout",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/misc.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "output-result"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/trim_msa/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/misc.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/result.json"
            ]
          },
          {
            "key": "bac",
            "label": "Use the bacterial reference mask",
            "doc": "Choose the matching bac reference mask and inspect the named aligned FASTA.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "untrimmed_msa"
              },
              {
                "input": "output"
              },
              {
                "input": "reference_mask"
              }
            ],
            "common": [
              {
                "input": "untrimmed_msa"
              },
              {
                "input": "output"
              },
              {
                "input": "reference_mask"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose the matching bac reference mask and inspect the named aligned FASTA.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "untrimmed_msa"
                    },
                    "value": {
                      "class": "File",
                      "location": "aligned.faa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "trimmed.faa"
                  },
                  {
                    "ref": {
                      "input": "reference_mask"
                    },
                    "value": "bac"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-bac",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "untrimmed_msa"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "output"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "reference_mask"
                      },
                      "value": "bac"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/trim_msa/stdout",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/misc.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "output-result"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/trim_msa/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/misc.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/result.json"
            ]
          },
          {
            "key": "arc",
            "label": "Use the archaeal reference mask",
            "doc": "Choose the matching arc reference mask and inspect the named aligned FASTA.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "untrimmed_msa"
              },
              {
                "input": "output"
              },
              {
                "input": "reference_mask"
              }
            ],
            "common": [
              {
                "input": "untrimmed_msa"
              },
              {
                "input": "output"
              },
              {
                "input": "reference_mask"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose the matching arc reference mask and inspect the named aligned FASTA.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "untrimmed_msa"
                    },
                    "value": {
                      "class": "File",
                      "location": "aligned.faa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "trimmed.faa"
                  },
                  {
                    "ref": {
                      "input": "reference_mask"
                    },
                    "value": "arc"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-arc",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "untrimmed_msa"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "output"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "reference_mask"
                      },
                      "value": "arc"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/trim_msa/stdout",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/misc.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "output-result"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/trim_msa/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/misc.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read progress and reports from the captured standard output.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/trim_msa/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/misc.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect the captured diagnostic stream and the exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/trim_msa/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/misc.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/result.json"
            ]
          },
          {
            "key": "output-result",
            "label": "Trimmed alignment",
            "doc": "Read the named FASTA and compare the columns labelled 1 in the chosen mask. The input sequence headers are preserved.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/trim_msa/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/misc.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/result.json"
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
      "id": "#export-alignment",
      "class": "CommandLineTool",
      "label": "Export a GTDB reference alignment",
      "doc": "Copy the precomputed, untrimmed marker alignment for one domain from the mounted reference package.",
      "baseCommand": [
        "taf-gtdbtk",
        "gtdbtk",
        "export_msa"
      ],
      "inputs": [
        {
          "id": "domain",
          "label": "Reference domain",
          "type": "string",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "--domain",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the bacterial or archaeal reference alignment.\nValue: Use bac or arc.\nIf omitted: The command requires a domain.\nConditions: The matching release-specific FASTA must exist under the reference package msa directory.\nExample: bac",
          "taffish:cli": {
            "origin": "local",
            "long": "--domain"
          }
        },
        {
          "id": "output",
          "label": "Exported FASTA filename",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Copy the selected reference alignment to this file.\nValue: A relative output filename.\nIf omitted: The command requires an output path.\nConditions: Use a fresh file in the working directory. The exported reference can be much larger than the small test FASTA.\nExample: exported.faa",
          "taffish:cli": {
            "origin": "local",
            "long": "--output"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read progress and reports from the captured standard output.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Inspect the captured diagnostic stream and the exit status.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "output_result",
          "label": "Exported reference FASTA",
          "type": [
            "null",
            "File"
          ],
          "doc": "Read the untrimmed reference alignment from the chosen output file.",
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
          "doc": "Read progress and reports from the captured standard output."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect the captured diagnostic stream and the exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The installed command help covers additional unbound switches: --debug, --help."
        ],
        "missingOutputs": [
          "CWL returns the named output inside its working directory. A result directory may contain conditional files and intermediate logs."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf"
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
                "input": "domain"
              },
              {
                "input": "output"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "domain-value",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "domain"
                  },
                  "value": "bac"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "domain"
                  },
                  "value": "arc"
                }
              ]
            },
            "doc": "Select bac or arc.",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/export_msa/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "bac",
            "label": "Export the bacterial alignment",
            "doc": "Select bac and read the domain-specific reference FASTA from exported.faa.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "domain"
              },
              {
                "input": "output"
              }
            ],
            "common": [
              {
                "input": "domain"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select bac and read the domain-specific reference FASTA from exported.faa.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "domain"
                    },
                    "value": "bac"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "exported.faa"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-bac",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "domain"
                      },
                      "value": "bac"
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "output"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/export_msa/stdout",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/common.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "output-result"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/export_msa/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/common.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/result.json"
            ]
          },
          {
            "key": "arc",
            "label": "Export the archaeal alignment",
            "doc": "Select arc and read the domain-specific reference FASTA from exported.faa.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "domain"
              },
              {
                "input": "output"
              }
            ],
            "common": [
              {
                "input": "domain"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select arc and read the domain-specific reference FASTA from exported.faa.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "domain"
                    },
                    "value": "arc"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "exported.faa"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-arc",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "domain"
                      },
                      "value": "arc"
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "output"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/export_msa/stdout",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/common.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "output-result"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/export_msa/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/common.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read progress and reports from the captured standard output.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/export_msa/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/common.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect the captured diagnostic stream and the exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/export_msa/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/common.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/result.json"
            ]
          },
          {
            "key": "output-result",
            "label": "Exported reference FASTA",
            "doc": "Read the untrimmed reference alignment from the chosen output file.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/export_msa/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/common.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/result.json"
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
      "id": "#strip-internal-labels",
      "class": "CommandLineTool",
      "label": "Remove internal labels from a tree",
      "doc": "Read Newick and write a copy with internal-node labels cleared. Leaf labels and branch lengths are retained.",
      "baseCommand": [
        "taf-gtdbtk",
        "gtdbtk",
        "remove_labels"
      ],
      "inputs": [
        {
          "id": "input_tree",
          "label": "Input Newick tree",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--input_tree",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the input tree from a file.\nValue: A Newick tree containing labelled leaf nodes and optional internal labels.\nIf omitted: The command requires the source tree.\nConditions: Preserve the tip identifiers. For species translation, identifiers must match entries in the reference or custom taxonomy table to be replaced.\nExample: tree.nwk",
          "taffish:cli": {
            "origin": "local",
            "long": "--input_tree"
          }
        },
        {
          "id": "output_tree",
          "label": "Output Newick filename",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--output_tree",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the transformed tree to a separate file.\nValue: A relative Newick filename in the working directory.\nIf omitted: The command requires an output path.\nConditions: Choose a fresh filename so the source tree remains available for comparison.\nExample: result.nwk",
          "taffish:cli": {
            "origin": "local",
            "long": "--output_tree"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read progress and reports from the captured standard output.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Inspect the captured diagnostic stream and the exit status.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "output_tree_result",
          "label": "Resulting Newick tree",
          "type": [
            "null",
            "File"
          ],
          "doc": "Read Newick and write a copy with internal-node labels cleared. Leaf labels and branch lengths are retained.",
          "outputBinding": {
            "glob": "$(inputs.output_tree)"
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
          "doc": "Read progress and reports from the captured standard output."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect the captured diagnostic stream and the exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The installed command help covers additional unbound switches: --debug, --help."
        ],
        "missingOutputs": [
          "CWL returns the named output inside its working directory. A result directory may contain conditional files and intermediate logs."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf"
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
                "input": "input_tree"
              },
              {
                "input": "output_tree"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "remove-labels",
            "label": "Remove internal labels from a tree",
            "doc": "Read Newick and write a copy with internal-node labels cleared. Leaf labels and branch lengths are retained.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input_tree"
              },
              {
                "input": "output_tree"
              }
            ],
            "common": [
              {
                "input": "input_tree"
              },
              {
                "input": "output_tree"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read Newick and write a copy with internal-node labels cleared. Leaf labels and branch lengths are retained.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_tree"
                    },
                    "value": {
                      "class": "File",
                      "location": "tree.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_tree"
                    },
                    "value": "result.nwk"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-remove-labels",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input_tree"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "output_tree"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/remove_labels/stdout",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/misc.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "output_tree-result"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/remove_labels/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/misc.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read progress and reports from the captured standard output.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/remove_labels/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/misc.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect the captured diagnostic stream and the exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/remove_labels/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/misc.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/result.json"
            ]
          },
          {
            "key": "output_tree-result",
            "label": "Resulting Newick tree",
            "doc": "Read Newick and write a copy with internal-node labels cleared. Leaf labels and branch lengths are retained.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/remove_labels/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/misc.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/result.json"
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
      "id": "#prepare-itol-tree",
      "class": "CommandLineTool",
      "label": "Reformat a labelled tree for iTOL",
      "doc": "Read a GTDB Newick tree. Convert labelled internal taxa to an iTOL-compatible form, with taxon separators and branch support written in the output tree.",
      "baseCommand": [
        "taf-gtdbtk",
        "gtdbtk",
        "convert_to_itol"
      ],
      "inputs": [
        {
          "id": "input_tree",
          "label": "Input Newick tree",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--input_tree",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the input tree from a file.\nValue: A Newick tree containing labelled leaf nodes and optional internal labels.\nIf omitted: The command requires the source tree.\nConditions: Preserve the tip identifiers. For species translation, identifiers must match entries in the reference or custom taxonomy table to be replaced.\nExample: tree.nwk",
          "taffish:cli": {
            "origin": "local",
            "long": "--input_tree"
          }
        },
        {
          "id": "output_tree",
          "label": "Output Newick filename",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--output_tree",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the transformed tree to a separate file.\nValue: A relative Newick filename in the working directory.\nIf omitted: The command requires an output path.\nConditions: Choose a fresh filename so the source tree remains available for comparison.\nExample: result.nwk",
          "taffish:cli": {
            "origin": "local",
            "long": "--output_tree"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read progress and reports from the captured standard output.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Inspect the captured diagnostic stream and the exit status.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "output_tree_result",
          "label": "Resulting Newick tree",
          "type": [
            "null",
            "File"
          ],
          "doc": "Read a GTDB Newick tree. Convert labelled internal taxa to an iTOL-compatible form, with taxon separators and branch support written in the output tree.",
          "outputBinding": {
            "glob": "$(inputs.output_tree)"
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
          "doc": "Read progress and reports from the captured standard output."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect the captured diagnostic stream and the exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The installed command help covers additional unbound switches: --debug, --help."
        ],
        "missingOutputs": [
          "CWL returns the named output inside its working directory. A result directory may contain conditional files and intermediate logs."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf"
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
                "input": "input_tree"
              },
              {
                "input": "output_tree"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "itol",
            "label": "Reformat a labelled tree for iTOL",
            "doc": "Read a GTDB Newick tree. Convert labelled internal taxa to an iTOL-compatible form, with taxon separators and branch support written in the output tree.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input_tree"
              },
              {
                "input": "output_tree"
              }
            ],
            "common": [
              {
                "input": "input_tree"
              },
              {
                "input": "output_tree"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read a GTDB Newick tree. Convert labelled internal taxa to an iTOL-compatible form, with taxon separators and branch support written in the output tree.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_tree"
                    },
                    "value": {
                      "class": "File",
                      "location": "tree.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_tree"
                    },
                    "value": "result.nwk"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-itol",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input_tree"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "output_tree"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/convert_to_itol/stdout",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/misc.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "output_tree-result"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/convert_to_itol/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/misc.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read progress and reports from the captured standard output.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/convert_to_itol/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/misc.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect the captured diagnostic stream and the exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/convert_to_itol/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/misc.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/result.json"
            ]
          },
          {
            "key": "output_tree-result",
            "label": "Resulting Newick tree",
            "doc": "Read a GTDB Newick tree. Convert labelled internal taxa to an iTOL-compatible form, with taxon separators and branch support written in the output tree.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/convert_to_itol/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/misc.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/result.json"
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
      "id": "#name-tree-tips",
      "class": "CommandLineTool",
      "label": "Replace tree-tip IDs with taxonomic names",
      "doc": "Resolve matching leaf IDs using reference taxonomy, optionally supplemented by a custom taxonomy file. Write species alone or the complete lineage.",
      "baseCommand": [
        "taf-gtdbtk",
        "gtdbtk",
        "convert_to_species"
      ],
      "inputs": [
        {
          "id": "input_tree",
          "label": "Input Newick tree",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--input_tree",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the input tree from a file.\nValue: A Newick tree containing labelled leaf nodes and optional internal labels.\nIf omitted: The command requires the source tree.\nConditions: Preserve the tip identifiers. For species translation, identifiers must match entries in the reference or custom taxonomy table to be replaced.\nExample: tree.nwk",
          "taffish:cli": {
            "origin": "local",
            "long": "--input_tree"
          }
        },
        {
          "id": "output_tree",
          "label": "Output Newick filename",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--output_tree",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the transformed tree to a separate file.\nValue: A relative Newick filename in the working directory.\nIf omitted: The command requires an output path.\nConditions: Choose a fresh filename so the source tree remains available for comparison.\nExample: result.nwk",
          "taffish:cli": {
            "origin": "local",
            "long": "--output_tree"
          }
        },
        {
          "id": "custom_taxonomy_file",
          "label": "Supplemental taxonomy",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "prefix": "--custom_taxonomy_file",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Map additional leaf IDs or override their reference taxonomy.\nValue: A tab-separated ID and semicolon-separated taxonomy on each row.\nIf omitted: Only the reference taxonomy is used.\nConditions: This release loads the reference taxonomy first. A matching custom entry takes precedence.\nExample: custom-taxonomy.tsv",
          "taffish:cli": {
            "origin": "local",
            "long": "--custom_taxonomy_file"
          }
        },
        {
          "id": "all_ranks",
          "label": "Full lineage labels",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--all_ranks"
          },
          "doc": "Purpose: Write all taxonomic ranks in each matching tip label.\nValue: A switch taking no following value.\nIf omitted: Only the last taxonomic rank is written for a matched tip.\nConditions: A full lineage can require Newick quoting. Read it with a Newick parser.\nExample: Enable --all_ranks.",
          "taffish:cli": {
            "origin": "local",
            "long": "--all_ranks"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read progress and reports from the captured standard output.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Inspect the captured diagnostic stream and the exit status.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "output_tree_result",
          "label": "Resulting Newick tree",
          "type": [
            "null",
            "File"
          ],
          "doc": "Resolve matching leaf IDs using reference taxonomy, optionally supplemented by a custom taxonomy file. Write species alone or the complete lineage.",
          "outputBinding": {
            "glob": "$(inputs.output_tree)"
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
          "doc": "Read progress and reports from the captured standard output."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect the captured diagnostic stream and the exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The installed command help covers additional unbound switches: --debug, --help."
        ],
        "missingOutputs": [
          "CWL returns the named output inside its working directory. A result directory may contain conditional files and intermediate logs."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf"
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
                "input": "input_tree"
              },
              {
                "input": "output_tree"
              },
              {
                "input": "custom_taxonomy_file"
              },
              {
                "input": "all_ranks"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "species-tips",
            "label": "Label matched tips with species names",
            "doc": "Use a supplemental taxonomy table and read the resulting species names on the tips.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input_tree"
              },
              {
                "input": "output_tree"
              },
              {
                "input": "custom_taxonomy_file"
              }
            ],
            "common": [
              {
                "input": "input_tree"
              },
              {
                "input": "output_tree"
              },
              {
                "input": "custom_taxonomy_file"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a supplemental taxonomy table and read the resulting species names on the tips.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_tree"
                    },
                    "value": {
                      "class": "File",
                      "location": "tree.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_tree"
                    },
                    "value": "result.nwk"
                  },
                  {
                    "ref": {
                      "input": "custom_taxonomy_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "custom-taxonomy.tsv"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-species-tips",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input_tree"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "output_tree"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/convert_to_species/stdout",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/misc.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "output_tree-result"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/convert_to_species/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/misc.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/result.json"
            ]
          },
          {
            "key": "species-lineages",
            "label": "Label matched tips with full lineages",
            "doc": "Use a supplemental taxonomy table and read the resulting full lineages on the tips.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input_tree"
              },
              {
                "input": "output_tree"
              },
              {
                "input": "custom_taxonomy_file"
              },
              {
                "input": "all_ranks"
              }
            ],
            "common": [
              {
                "input": "input_tree"
              },
              {
                "input": "output_tree"
              },
              {
                "input": "custom_taxonomy_file"
              },
              {
                "input": "all_ranks"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a supplemental taxonomy table and read the resulting full lineages on the tips.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_tree"
                    },
                    "value": {
                      "class": "File",
                      "location": "tree.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_tree"
                    },
                    "value": "result.nwk"
                  },
                  {
                    "ref": {
                      "input": "custom_taxonomy_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "custom-taxonomy.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "all_ranks"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-species-lineages",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "input_tree"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "output_tree"
                          }
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "all_ranks"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/convert_to_species/stdout",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/misc.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "output_tree-result"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/convert_to_species/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/misc.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read progress and reports from the captured standard output.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/convert_to_species/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/misc.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect the captured diagnostic stream and the exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/convert_to_species/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/misc.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/result.json"
            ]
          },
          {
            "key": "output_tree-result",
            "label": "Resulting Newick tree",
            "doc": "Resolve matching leaf IDs using reference taxonomy, optionally supplemented by a custom taxonomy file. Write species alone or the complete lineage.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/convert_to_species/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/misc.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/data-cases-01/result.json"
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
      "id": "#de-novo-tree",
      "class": "CommandLineTool",
      "label": "Infer and decorate a de novo domain tree",
      "doc": "Identify markers, align them, infer a tree and root it on a named outgroup for one domain. Mount the complete compatible R232 reference before running this stage. The native taxon-filter examples use current R232 names such as p__Pseudomonadota and p__Actinomycetota.",
      "baseCommand": [
        "taf-gtdbtk",
        "gtdbtk",
        "de_novo_wf"
      ],
      "inputs": [
        {
          "id": "genome_dir",
          "label": "Assembly directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--genome_dir",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read FASTA assemblies from a directory.\nValue: A directory of genomes with the selected extension.\nIf omitted: Provide a batch TSV instead.\nConditions: Select exactly one genome source. Directory input uses the basename before the extension as the genome ID. Choose nonempty genome IDs distinct from reference IDs. GTDB-Tk rejects spaces, parentheses, square brackets, commas, semicolons and equals signs in genome IDs. Genome file paths cannot contain spaces.\nExample: genomes",
          "taffish:cli": {
            "origin": "local",
            "long": "--genome_dir"
          }
        },
        {
          "id": "batchfile",
          "label": "Genome batch TSV",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--batchfile",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Associate each input with its genome identifier.\nValue: A headerless TSV giving a FASTA path, unique genome ID and optional translation table.\nIf omitted: Provide an assembly directory instead.\nConditions: Make each path inside the TSV visible to the container. The optional translation table may be 4 or 11. Choose nonempty genome IDs distinct from reference IDs. GTDB-Tk rejects spaces, parentheses, square brackets, commas, semicolons and equals signs in genome IDs. Genome file paths cannot contain spaces.\nExample: batch.tsv",
          "taffish:cli": {
            "origin": "local",
            "long": "--batchfile"
          }
        },
        {
          "id": "bacteria",
          "label": "Bacterial marker set",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--bacteria"
          },
          "doc": "Purpose: Process the bacterial domain with bac120 markers.\nValue: A switch without a value.\nIf omitted: Select the archaeal marker set instead.\nConditions: Choose one domain for a de novo workflow run.\nExample: Enable --bacteria.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bacteria"
          }
        },
        {
          "id": "archaea",
          "label": "Archaeal marker set",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--archaea"
          },
          "doc": "Purpose: Process the archaeal domain with ar53 markers.\nValue: A switch without a value.\nIf omitted: Select the bacterial marker set instead.\nConditions: Choose one domain for a de novo workflow run.\nExample: Enable --archaea.",
          "taffish:cli": {
            "origin": "local",
            "long": "--archaea"
          }
        },
        {
          "id": "outgroup_taxon",
          "label": "Outgroup taxon",
          "type": "string",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--outgroup_taxon",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the group used to root the tree.\nValue: A rank-prefixed taxon below domain, such as p__Quartz.\nIf omitted: The command requires an outgroup.\nConditions: Use a named phylum, class, order, family, genus or species with matching leaf identifiers. The domain rank is rejected.\nExample: p__Quartz",
          "taffish:cli": {
            "origin": "local",
            "long": "--outgroup_taxon"
          }
        },
        {
          "id": "skip_gtdb_refs",
          "label": "Omit GTDB sequences from the alignment",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--skip_gtdb_refs"
          },
          "doc": "Purpose: Use only user sequences in the MSA.\nValue: A switch without a value.\nIf omitted: GTDB reference sequences are retained.\nConditions: In de_novo_wf supply a supplemental taxonomy for rooting when this switch is enabled. Installation resources are still needed.\nExample: Enable --skip_gtdb_refs.",
          "taffish:cli": {
            "origin": "local",
            "long": "--skip_gtdb_refs"
          }
        },
        {
          "id": "custom_taxonomy_file",
          "label": "Supplemental taxonomy",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 7,
            "prefix": "--custom_taxonomy_file",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply taxonomic lineages for additional or reassigned genome IDs.\nValue: A TSV with a genome ID and semicolon-separated rank-prefixed lineage on each row.\nIf omitted: Only the available reference and classification taxonomy are used.\nConditions: Match leaf IDs. A classification summary and a supplemental file must refer to disjoint genome IDs when used together.\nExample: supplement.tsv",
          "taffish:cli": {
            "origin": "local",
            "long": "--custom_taxonomy_file"
          }
        },
        {
          "id": "out_dir",
          "label": "Result directory",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 8,
            "prefix": "--out_dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Collect the stage's reports and intermediate files.\nValue: A new relative directory name in the CWL working directory.\nIf omitted: This form asks for an explicit destination.\nConditions: Use a fresh directory. A later stage may require the whole result directory and the same prefix.\nExample: result",
          "taffish:cli": {
            "origin": "local",
            "long": "--out_dir"
          }
        },
        {
          "id": "extension",
          "label": "FASTA extension",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--extension",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select assembly files in directory mode.\nValue: The filename extension, for example fna.\nIf omitted: Directory mode looks for fna by default.\nConditions: Use the suffix of the actual inputs. A batch TSV supplies individual paths.\nExample: fna",
          "taffish:cli": {
            "origin": "local",
            "long": "--extension",
            "short": "-x"
          }
        },
        {
          "id": "prefix",
          "label": "Filename prefix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--prefix",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the prefix of output reports.\nValue: A filename component such as toy.\nIf omitted: The native prefix is gtdbtk.\nConditions: Retain the same prefix when continuing from an earlier stage.\nExample: toy",
          "taffish:cli": {
            "origin": "local",
            "long": "--prefix"
          }
        },
        {
          "id": "cpus",
          "label": "CPU threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--cpus"
          },
          "doc": "Purpose: Set the workers available to this stage.\nValue: A positive integer thread count.\nIf omitted: The native default is one CPU.\nConditions: Choose a count within the allocation. Additional threads can increase memory use.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--cpus"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read progress and reports from the captured standard output.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Inspect the captured diagnostic stream and the exit status.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "out_dir_result",
          "label": "Stage results",
          "type": [
            "null",
            "Directory"
          ],
          "doc": "Read the domain's rooted and decorated tree in infer, together with the marker summaries and alignments.",
          "outputBinding": {
            "glob": "$(inputs.out_dir)"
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
          "doc": "Read progress and reports from the captured standard output."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect the captured diagnostic stream and the exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The installed command help covers additional unbound switches: --taxa_filter, --min_perc_aa, --custom_msa_filters, --cols_per_gene, --min_consensus, --max_consensus, --min_perc_taxa, --rnd_seed, --prot_model, --no_support, --gamma, --gtdbtk_classification_file, --write_single_copy_genes, --genes, --force, --tmpdir, --keep_intermediates, --debug, --help."
        ],
        "missingOutputs": [
          "CWL returns the named output inside its working directory. A result directory may contain conditional files and intermediate logs."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf"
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
                "input": "genome_dir"
              },
              {
                "input": "batchfile"
              },
              {
                "input": "bacteria"
              },
              {
                "input": "archaea"
              },
              {
                "input": "outgroup_taxon"
              },
              {
                "input": "skip_gtdb_refs"
              },
              {
                "input": "custom_taxonomy_file"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "extension"
              },
              {
                "input": "prefix"
              },
              {
                "input": "cpus"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "select-source",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "genome_dir"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "batchfile"
                  }
                }
              ]
            },
            "doc": "Choose one of the two input sources.",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/de_novo_wf/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/batchfile.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/output.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
            ]
          },
          {
            "key": "exclusive-sources",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "genome_dir"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "batchfile"
                    }
                  }
                ]
              }
            },
            "doc": "Supply only one source for this operation.",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/de_novo_wf/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/batchfile.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/output.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
            ]
          },
          {
            "key": "choose-domain",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "bacteria"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "bacteria"
                      },
                      "value": true
                    }
                  ]
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "archaea"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "archaea"
                      },
                      "value": true
                    }
                  ]
                }
              ]
            },
            "doc": "Choose a bacterial or archaeal marker set.",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/de_novo_wf/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/batchfile.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/output.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
            ]
          },
          {
            "key": "one-domain",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "bacteria"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "bacteria"
                        },
                        "value": true
                      }
                    ]
                  },
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "archaea"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "archaea"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "Choose a single marker set for this run.",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/de_novo_wf/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/batchfile.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/output.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
            ]
          },
          {
            "key": "supply-taxonomy",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "custom_taxonomy_file"
              }
            },
            "doc": "Provide a custom taxonomy file when omitting reference genomes.",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/de_novo_wf/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/batchfile.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/output.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "skip_gtdb_refs"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "skip_gtdb_refs"
                  },
                  "value": true
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "dir",
            "label": "Infer and decorate a de novo domain tree from a directory",
            "doc": "Provide a directory of FASTA files. Select the marker set and an outgroup present among the tree tips. Read the domain's rooted and decorated tree in infer, together with the marker summaries and alignments.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "genome_dir"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "prefix"
              },
              {
                "input": "cpus"
              },
              {
                "input": "bacteria"
              },
              {
                "input": "outgroup_taxon"
              },
              {
                "input": "extension"
              },
              {
                "input": "custom_taxonomy_file"
              },
              {
                "input": "skip_gtdb_refs"
              }
            ],
            "common": [
              {
                "input": "genome_dir"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "prefix"
              },
              {
                "input": "cpus"
              },
              {
                "input": "bacteria"
              },
              {
                "input": "outgroup_taxon"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide a directory of FASTA files. Select the marker set and an outgroup present among the tree tips. Read the domain's rooted and decorated tree in infer, together with the marker summaries and alignments.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genome_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "genomes"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "result"
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "toy"
                  },
                  {
                    "ref": {
                      "input": "cpus"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "bacteria"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "outgroup_taxon"
                    },
                    "value": "p__Quartz"
                  }
                ]
              },
              {
                "key": "user-only",
                "doc": "Build a bacterial tree from user genomes only. Map every genome to a lineage in the supplemental taxonomy and include both ingroup and outgroup tips.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genome_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "de-novo-genomes"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "result"
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "toy"
                  },
                  {
                    "ref": {
                      "input": "cpus"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "bacteria"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "outgroup_taxon"
                    },
                    "value": "p__Quartz"
                  },
                  {
                    "ref": {
                      "input": "extension"
                    },
                    "value": "fna"
                  },
                  {
                    "ref": {
                      "input": "custom_taxonomy_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "supplement.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "skip_gtdb_refs"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-dir",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "genome_dir"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "out_dir"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "bacteria"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "bacteria"
                          },
                          "value": true
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "outgroup_taxon"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/de_novo_wf/stdout",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/batchfile.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/output.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "out_dir-result"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/de_novo_wf/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/batchfile.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/output.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
            ]
          },
          {
            "key": "batch",
            "label": "Infer and decorate a de novo domain tree from a batch TSV",
            "doc": "Provide a headerless batch TSV and make its listed paths accessible in the container. Select the marker set and an outgroup present among the tree tips. Read the domain's rooted and decorated tree in infer, together with the marker summaries and alignments.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "batchfile"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "prefix"
              },
              {
                "input": "cpus"
              },
              {
                "input": "archaea"
              },
              {
                "input": "outgroup_taxon"
              }
            ],
            "common": [
              {
                "input": "batchfile"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "prefix"
              },
              {
                "input": "cpus"
              },
              {
                "input": "archaea"
              },
              {
                "input": "outgroup_taxon"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide a headerless batch TSV and make its listed paths accessible in the container. Select the marker set and an outgroup present among the tree tips. Read the domain's rooted and decorated tree in infer, together with the marker summaries and alignments.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "batchfile"
                    },
                    "value": {
                      "class": "File",
                      "location": "batch.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "result"
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "toy"
                  },
                  {
                    "ref": {
                      "input": "cpus"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "archaea"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "outgroup_taxon"
                    },
                    "value": "p__Quartz"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-batch",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "batchfile"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "out_dir"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "archaea"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "archaea"
                          },
                          "value": true
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "outgroup_taxon"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/de_novo_wf/stdout",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/batchfile.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/output.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "out_dir-result"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/de_novo_wf/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/batchfile.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/output.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read progress and reports from the captured standard output.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/de_novo_wf/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/batchfile.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/output.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect the captured diagnostic stream and the exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/de_novo_wf/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/batchfile.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/output.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
            ]
          },
          {
            "key": "out_dir-result",
            "label": "Stage results",
            "doc": "Read the domain's rooted and decorated tree in infer, together with the marker summaries and alignments.",
            "kind": "directory",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/de_novo_wf/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/batchfile.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/output.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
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
      "id": "#identify-markers",
      "class": "CommandLineTool",
      "label": "Identify single-copy marker genes",
      "doc": "Call genes in assembly FASTA or accept predicted proteins and identify the bacterial and archaeal markers used by later stages. Mount the complete compatible R232 reference before running this stage.",
      "baseCommand": [
        "taf-gtdbtk",
        "gtdbtk",
        "identify"
      ],
      "inputs": [
        {
          "id": "genome_dir",
          "label": "Assembly directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--genome_dir",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read FASTA assemblies from a directory.\nValue: A directory of genomes with the selected extension.\nIf omitted: Provide a batch TSV instead.\nConditions: Select exactly one genome source. Directory input uses the basename before the extension as the genome ID. Choose nonempty genome IDs distinct from reference IDs. GTDB-Tk rejects spaces, parentheses, square brackets, commas, semicolons and equals signs in genome IDs. Genome file paths cannot contain spaces.\nExample: genomes",
          "taffish:cli": {
            "origin": "local",
            "long": "--genome_dir"
          }
        },
        {
          "id": "batchfile",
          "label": "Genome batch TSV",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--batchfile",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Associate each input with its genome identifier.\nValue: A headerless TSV giving a FASTA path, unique genome ID and optional translation table.\nIf omitted: Provide an assembly directory instead.\nConditions: Make each path inside the TSV visible to the container. The optional translation table may be 4 or 11. Choose nonempty genome IDs distinct from reference IDs. GTDB-Tk rejects spaces, parentheses, square brackets, commas, semicolons and equals signs in genome IDs. Genome file paths cannot contain spaces.\nExample: batch.tsv",
          "taffish:cli": {
            "origin": "local",
            "long": "--batchfile"
          }
        },
        {
          "id": "genes",
          "label": "Predicted protein inputs",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--genes"
          },
          "doc": "Purpose: Use amino-acid gene predictions and skip gene calling.\nValue: A switch without a value.\nIf omitted: The stage accepts nucleotide assemblies.\nConditions: Select the matching file extension. For classification the program skips the ANI comparisons in protein-input mode.\nExample: Enable --genes for amino-acid FASTA.",
          "taffish:cli": {
            "origin": "local",
            "long": "--genes"
          }
        },
        {
          "id": "write_single_copy_genes",
          "label": "Save single-copy marker sequences",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--write_single_copy_genes"
          },
          "doc": "Purpose: Also write separate FASTA files for individual single-copy markers.\nValue: A switch without a value.\nIf omitted: Individual marker FASTA files are omitted.\nConditions: Read the optional FASTA files under identify/intermediate_results/single_copy_fasta.\nExample: Enable --write_single_copy_genes.",
          "taffish:cli": {
            "origin": "local",
            "long": "--write_single_copy_genes"
          }
        },
        {
          "id": "out_dir",
          "label": "Result directory",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--out_dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Collect the stage's reports and intermediate files.\nValue: A new relative directory name in the CWL working directory.\nIf omitted: This form asks for an explicit destination.\nConditions: Use a fresh directory. A later stage may require the whole result directory and the same prefix.\nExample: result",
          "taffish:cli": {
            "origin": "local",
            "long": "--out_dir"
          }
        },
        {
          "id": "extension",
          "label": "FASTA extension",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--extension",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select assembly files in directory mode.\nValue: The filename extension, for example fna.\nIf omitted: Directory mode looks for fna by default.\nConditions: Use the suffix of the actual inputs. A batch TSV supplies individual paths.\nExample: fna",
          "taffish:cli": {
            "origin": "local",
            "long": "--extension",
            "short": "-x"
          }
        },
        {
          "id": "prefix",
          "label": "Filename prefix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--prefix",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the prefix of output reports.\nValue: A filename component such as toy.\nIf omitted: The native prefix is gtdbtk.\nConditions: Retain the same prefix when continuing from an earlier stage.\nExample: toy",
          "taffish:cli": {
            "origin": "local",
            "long": "--prefix"
          }
        },
        {
          "id": "cpus",
          "label": "CPU threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--cpus"
          },
          "doc": "Purpose: Set the workers available to this stage.\nValue: A positive integer thread count.\nIf omitted: The native default is one CPU.\nConditions: Choose a count within the allocation. Additional threads can increase memory use.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--cpus"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read progress and reports from the captured standard output.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Inspect the captured diagnostic stream and the exit status.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "out_dir_result",
          "label": "Stage results",
          "type": [
            "null",
            "Directory"
          ],
          "doc": "Read identify/<prefix>.bac120.markers_summary.tsv, the ar53 summary, translation tables and the intermediate marker files needed for align.",
          "outputBinding": {
            "glob": "$(inputs.out_dir)"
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
          "doc": "Read progress and reports from the captured standard output."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect the captured diagnostic stream and the exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The installed command help covers additional unbound switches: --force, --tmpdir, --debug, --help."
        ],
        "missingOutputs": [
          "CWL returns the named output inside its working directory. A result directory may contain conditional files and intermediate logs."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf"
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
                "input": "genome_dir"
              },
              {
                "input": "batchfile"
              },
              {
                "input": "genes"
              },
              {
                "input": "write_single_copy_genes"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "extension"
              },
              {
                "input": "prefix"
              },
              {
                "input": "cpus"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "select-source",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "genome_dir"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "batchfile"
                  }
                }
              ]
            },
            "doc": "Choose one of the two input sources.",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/identify/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/batchfile.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/output.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
            ]
          },
          {
            "key": "exclusive-sources",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "genome_dir"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "batchfile"
                    }
                  }
                ]
              }
            },
            "doc": "Supply only one source for this operation.",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/identify/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/batchfile.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/output.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "dir",
            "label": "Identify single-copy marker genes from a directory",
            "doc": "Provide a directory of FASTA files. Read identify/<prefix>.bac120.markers_summary.tsv, the ar53 summary, translation tables and the intermediate marker files needed for align.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "genome_dir"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "prefix"
              },
              {
                "input": "cpus"
              },
              {
                "input": "extension"
              },
              {
                "input": "genes"
              },
              {
                "input": "write_single_copy_genes"
              }
            ],
            "common": [
              {
                "input": "genome_dir"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "prefix"
              },
              {
                "input": "cpus"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide a directory of FASTA files. Read identify/<prefix>.bac120.markers_summary.tsv, the ar53 summary, translation tables and the intermediate marker files needed for align.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genome_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "genomes"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "result"
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "toy"
                  },
                  {
                    "ref": {
                      "input": "cpus"
                    },
                    "value": 1
                  }
                ]
              },
              {
                "key": "proteins",
                "doc": "Read predicted amino-acid FASTA files and retain the per-marker single-copy sequences in addition to the identification reports.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genome_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "proteins"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "result"
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "toy"
                  },
                  {
                    "ref": {
                      "input": "cpus"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "extension"
                    },
                    "value": "faa"
                  },
                  {
                    "ref": {
                      "input": "genes"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "write_single_copy_genes"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-dir",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "genome_dir"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "out_dir"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/identify/stdout",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/batchfile.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/output.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "out_dir-result"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/identify/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/batchfile.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/output.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
            ]
          },
          {
            "key": "batch",
            "label": "Identify single-copy marker genes from a batch TSV",
            "doc": "Provide a headerless batch TSV and make its listed paths accessible in the container. Read identify/<prefix>.bac120.markers_summary.tsv, the ar53 summary, translation tables and the intermediate marker files needed for align.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "batchfile"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "prefix"
              },
              {
                "input": "cpus"
              }
            ],
            "common": [
              {
                "input": "batchfile"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "prefix"
              },
              {
                "input": "cpus"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide a headerless batch TSV and make its listed paths accessible in the container. Read identify/<prefix>.bac120.markers_summary.tsv, the ar53 summary, translation tables and the intermediate marker files needed for align.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "batchfile"
                    },
                    "value": {
                      "class": "File",
                      "location": "batch.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "result"
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "toy"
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
            "rules": [
              {
                "key": "select-batch",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "batchfile"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "out_dir"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/identify/stdout",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/batchfile.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/output.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "out_dir-result"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/identify/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/batchfile.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/output.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read progress and reports from the captured standard output.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/identify/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/batchfile.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/output.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect the captured diagnostic stream and the exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/identify/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/batchfile.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/output.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
            ]
          },
          {
            "key": "out_dir-result",
            "label": "Stage results",
            "doc": "Read identify/<prefix>.bac120.markers_summary.tsv, the ar53 summary, translation tables and the intermediate marker files needed for align.",
            "kind": "directory",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/identify/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/batchfile.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/output.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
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
      "id": "#classify-aligned-genomes",
      "class": "CommandLineTool",
      "label": "Classify previously aligned genomes",
      "doc": "Combine the previous align output with its original genomes and classify against the matching GTDB release. Mount the complete compatible R232 reference before running this stage. The native help requires more than 950 GB of RAM to load the unsplit bacterial reference tree.",
      "baseCommand": [
        "taf-gtdbtk",
        "gtdbtk",
        "classify"
      ],
      "inputs": [
        {
          "id": "genome_dir",
          "label": "Assembly directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--genome_dir",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read FASTA assemblies from a directory.\nValue: A directory of genomes with the selected extension.\nIf omitted: Provide a batch TSV instead.\nConditions: Select exactly one genome source. Directory input uses the basename before the extension as the genome ID. Choose nonempty genome IDs distinct from reference IDs. GTDB-Tk rejects spaces, parentheses, square brackets, commas, semicolons and equals signs in genome IDs. Genome file paths cannot contain spaces.\nExample: genomes",
          "taffish:cli": {
            "origin": "local",
            "long": "--genome_dir"
          }
        },
        {
          "id": "batchfile",
          "label": "Genome batch TSV",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--batchfile",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Associate each input with its genome identifier.\nValue: A headerless TSV giving a FASTA path, unique genome ID and optional translation table.\nIf omitted: Provide an assembly directory instead.\nConditions: Make each path inside the TSV visible to the container. The optional translation table may be 4 or 11. Choose nonempty genome IDs distinct from reference IDs. GTDB-Tk rejects spaces, parentheses, square brackets, commas, semicolons and equals signs in genome IDs. Genome file paths cannot contain spaces.\nExample: batch.tsv",
          "taffish:cli": {
            "origin": "local",
            "long": "--batchfile"
          }
        },
        {
          "id": "align_dir",
          "label": "Completed alignment directory",
          "type": "Directory",
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 3,
            "prefix": "--align_dir",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the user marker alignment from an earlier align stage.\nValue: The complete output root given to align.\nIf omitted: Classification requires the alignment results.\nConditions: Keep the reference version, genome IDs and prior prefix consistent across stages.\nExample: aligned",
          "taffish:cli": {
            "origin": "local",
            "long": "--align_dir"
          }
        },
        {
          "id": "place_species",
          "label": "Place ANI-assigned species",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--place_species"
          },
          "doc": "Purpose: Also run tree placement for genomes with a species assignment from skani.\nValue: A switch without a value.\nIf omitted: The native workflow can keep the ANI species assignment without requesting placement for those genomes.\nConditions: Tree placement requires the matching database and additional memory.\nExample: Enable --place_species.",
          "taffish:cli": {
            "origin": "local",
            "long": "--place_species"
          }
        },
        {
          "id": "pplacer_cpus",
          "label": "Placement threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--pplacer_cpus"
          },
          "doc": "Purpose: Choose a separate thread count for tree placement.\nValue: A positive integer number of workers.\nIf omitted: The stage uses its native placement settings.\nConditions: More placement workers can require more memory.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--pplacer_cpus"
          }
        },
        {
          "id": "genes",
          "label": "Predicted protein inputs",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--genes"
          },
          "doc": "Purpose: Use amino-acid gene predictions and skip gene calling.\nValue: A switch without a value.\nIf omitted: The stage accepts nucleotide assemblies.\nConditions: Select the matching file extension. For classification the program skips the ANI comparisons in protein-input mode.\nExample: Enable --genes for amino-acid FASTA.",
          "taffish:cli": {
            "origin": "local",
            "long": "--genes"
          }
        },
        {
          "id": "out_dir",
          "label": "Result directory",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 7,
            "prefix": "--out_dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Collect the stage's reports and intermediate files.\nValue: A new relative directory name in the CWL working directory.\nIf omitted: This form asks for an explicit destination.\nConditions: Use a fresh directory. A later stage may require the whole result directory and the same prefix.\nExample: result",
          "taffish:cli": {
            "origin": "local",
            "long": "--out_dir"
          }
        },
        {
          "id": "extension",
          "label": "FASTA extension",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--extension",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select assembly files in directory mode.\nValue: The filename extension, for example fna.\nIf omitted: Directory mode looks for fna by default.\nConditions: Use the suffix of the actual inputs. A batch TSV supplies individual paths.\nExample: fna",
          "taffish:cli": {
            "origin": "local",
            "long": "--extension",
            "short": "-x"
          }
        },
        {
          "id": "prefix",
          "label": "Filename prefix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--prefix",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the prefix of output reports.\nValue: A filename component such as toy.\nIf omitted: The native prefix is gtdbtk.\nConditions: Retain the same prefix when continuing from an earlier stage.\nExample: toy",
          "taffish:cli": {
            "origin": "local",
            "long": "--prefix"
          }
        },
        {
          "id": "cpus",
          "label": "CPU threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--cpus"
          },
          "doc": "Purpose: Set the workers available to this stage.\nValue: A positive integer thread count.\nIf omitted: The native default is one CPU.\nConditions: Choose a count within the allocation. Additional threads can increase memory use.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--cpus"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read progress and reports from the captured standard output.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Inspect the captured diagnostic stream and the exit status.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "out_dir_result",
          "label": "Stage results",
          "type": [
            "null",
            "Directory"
          ],
          "doc": "Read the applicable domain classification summary inside classify and the placement files produced for this run.",
          "outputBinding": {
            "glob": "$(inputs.out_dir)"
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
          "doc": "Read progress and reports from the captured standard output."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect the captured diagnostic stream and the exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The installed command help covers additional unbound switches: --scratch_dir, --full_tree, --min_af, --tmpdir, --debug, --help.",
          "The installed parser also contains internal switches omitted from its public help."
        ],
        "missingOutputs": [
          "CWL returns the named output inside its working directory. A result directory may contain conditional files and intermediate logs."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf"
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
                "input": "genome_dir"
              },
              {
                "input": "batchfile"
              },
              {
                "input": "align_dir"
              },
              {
                "input": "place_species"
              },
              {
                "input": "pplacer_cpus"
              },
              {
                "input": "genes"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "extension"
              },
              {
                "input": "prefix"
              },
              {
                "input": "cpus"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "select-source",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "genome_dir"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "batchfile"
                  }
                }
              ]
            },
            "doc": "Choose one of the two input sources.",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/classify/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/batchfile.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/output.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
            ]
          },
          {
            "key": "exclusive-sources",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "genome_dir"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "batchfile"
                    }
                  }
                ]
              }
            },
            "doc": "Supply only one source for this operation.",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/classify/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/batchfile.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/output.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "dir",
            "label": "Classify previously aligned genomes from a directory",
            "doc": "Provide a directory of FASTA files. Read the applicable domain classification summary inside classify and the placement files produced for this run.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "genome_dir"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "prefix"
              },
              {
                "input": "cpus"
              },
              {
                "input": "align_dir"
              },
              {
                "input": "extension"
              },
              {
                "input": "pplacer_cpus"
              },
              {
                "input": "place_species"
              },
              {
                "input": "genes"
              }
            ],
            "common": [
              {
                "input": "genome_dir"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "prefix"
              },
              {
                "input": "cpus"
              },
              {
                "input": "align_dir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide a directory of FASTA files. Read the applicable domain classification summary inside classify and the placement files produced for this run.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genome_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "genomes"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "result"
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "toy"
                  },
                  {
                    "ref": {
                      "input": "cpus"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "align_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "aligned"
                    }
                  }
                ]
              },
              {
                "key": "placement",
                "doc": "Supply nucleotide assemblies and their completed align output; request tree placement for ANI-assigned species with one placement worker.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genome_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "genomes"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "result"
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "toy"
                  },
                  {
                    "ref": {
                      "input": "cpus"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "align_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "aligned"
                    }
                  },
                  {
                    "ref": {
                      "input": "extension"
                    },
                    "value": "fna"
                  },
                  {
                    "ref": {
                      "input": "pplacer_cpus"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "place_species"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "proteins",
                "doc": "Supply predicted protein FASTA and the align output for the same genome IDs. The program skips ANI comparison for this input mode.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genome_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "proteins"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "result"
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "toy"
                  },
                  {
                    "ref": {
                      "input": "cpus"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "align_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "aligned"
                    }
                  },
                  {
                    "ref": {
                      "input": "extension"
                    },
                    "value": "faa"
                  },
                  {
                    "ref": {
                      "input": "genes"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-dir",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "genome_dir"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "out_dir"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "align_dir"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/classify/stdout",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/batchfile.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/output.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "out_dir-result"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/classify/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/batchfile.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/output.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
            ]
          },
          {
            "key": "batch",
            "label": "Classify previously aligned genomes from a batch TSV",
            "doc": "Provide a headerless batch TSV and make its listed paths accessible in the container. Read the applicable domain classification summary inside classify and the placement files produced for this run.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "batchfile"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "prefix"
              },
              {
                "input": "cpus"
              },
              {
                "input": "align_dir"
              }
            ],
            "common": [
              {
                "input": "batchfile"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "prefix"
              },
              {
                "input": "cpus"
              },
              {
                "input": "align_dir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide a headerless batch TSV and make its listed paths accessible in the container. Read the applicable domain classification summary inside classify and the placement files produced for this run.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "batchfile"
                    },
                    "value": {
                      "class": "File",
                      "location": "batch.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "result"
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "toy"
                  },
                  {
                    "ref": {
                      "input": "cpus"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "align_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "aligned"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-batch",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "batchfile"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "out_dir"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "align_dir"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/classify/stdout",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/batchfile.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/output.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "out_dir-result"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/classify/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/batchfile.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/output.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read progress and reports from the captured standard output.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/classify/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/batchfile.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/output.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect the captured diagnostic stream and the exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/classify/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/batchfile.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/output.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
            ]
          },
          {
            "key": "out_dir-result",
            "label": "Stage results",
            "doc": "Read the applicable domain classification summary inside classify and the placement files produced for this run.",
            "kind": "directory",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/classify/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/batchfile.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/output.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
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
      "id": "#representative-ani",
      "class": "CommandLineTool",
      "label": "Compare assemblies with GTDB representatives",
      "doc": "Compare input assemblies with release-matched representative genomes and report nucleotide identity and alignment fraction. Mount the complete compatible R232 reference before running this stage.",
      "baseCommand": [
        "taf-gtdbtk",
        "gtdbtk",
        "ani_rep"
      ],
      "inputs": [
        {
          "id": "genome_dir",
          "label": "Assembly directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--genome_dir",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read FASTA assemblies from a directory.\nValue: A directory of genomes with the selected extension.\nIf omitted: Provide a batch TSV instead.\nConditions: Select exactly one genome source. Directory input uses the basename before the extension as the genome ID. Choose nonempty genome IDs distinct from reference IDs. GTDB-Tk rejects spaces, parentheses, square brackets, commas, semicolons and equals signs in genome IDs. Genome file paths cannot contain spaces.\nExample: genomes",
          "taffish:cli": {
            "origin": "local",
            "long": "--genome_dir"
          }
        },
        {
          "id": "batchfile",
          "label": "Genome batch TSV",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--batchfile",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Associate each input with its genome identifier.\nValue: A headerless TSV giving a FASTA path, unique genome ID and optional translation table.\nIf omitted: Provide an assembly directory instead.\nConditions: Make each path inside the TSV visible to the container. The optional translation table may be 4 or 11. Choose nonempty genome IDs distinct from reference IDs. GTDB-Tk rejects spaces, parentheses, square brackets, commas, semicolons and equals signs in genome IDs. Genome file paths cannot contain spaces.\nExample: batch.tsv",
          "taffish:cli": {
            "origin": "local",
            "long": "--batchfile"
          }
        },
        {
          "id": "min_af",
          "label": "Minimum alignment fraction",
          "type": [
            "null",
            "float"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--min_af"
          },
          "doc": "Purpose: Set the minimum aligned fraction used when considering a reference match.\nValue: A fraction, for example 0.5.\nIf omitted: The native default is 0.5.\nConditions: This value is a fraction of the sequence, distinct from percentage ANI.\nExample: 0.5",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_af"
          }
        },
        {
          "id": "out_dir",
          "label": "Result directory",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--out_dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Collect the stage's reports and intermediate files.\nValue: A new relative directory name in the CWL working directory.\nIf omitted: This form asks for an explicit destination.\nConditions: Use a fresh directory. A later stage may require the whole result directory and the same prefix.\nExample: result",
          "taffish:cli": {
            "origin": "local",
            "long": "--out_dir"
          }
        },
        {
          "id": "extension",
          "label": "FASTA extension",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--extension",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select assembly files in directory mode.\nValue: The filename extension, for example fna.\nIf omitted: Directory mode looks for fna by default.\nConditions: Use the suffix of the actual inputs. A batch TSV supplies individual paths.\nExample: fna",
          "taffish:cli": {
            "origin": "local",
            "long": "--extension",
            "short": "-x"
          }
        },
        {
          "id": "prefix",
          "label": "Filename prefix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--prefix",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the prefix of output reports.\nValue: A filename component such as toy.\nIf omitted: The native prefix is gtdbtk.\nConditions: Retain the same prefix when continuing from an earlier stage.\nExample: toy",
          "taffish:cli": {
            "origin": "local",
            "long": "--prefix"
          }
        },
        {
          "id": "cpus",
          "label": "CPU threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--cpus"
          },
          "doc": "Purpose: Set the workers available to this stage.\nValue: A positive integer thread count.\nIf omitted: The native default is one CPU.\nConditions: Choose a count within the allocation. Additional threads can increase memory use.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--cpus"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read progress and reports from the captured standard output.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Inspect the captured diagnostic stream and the exit status.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "out_dir_result",
          "label": "Stage results",
          "type": [
            "null",
            "Directory"
          ],
          "doc": "Read <prefix>.ani_summary.tsv for matches and <prefix>.ani_closest.tsv for the per-query closest reference and aligned fraction.",
          "outputBinding": {
            "glob": "$(inputs.out_dir)"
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
          "doc": "Read progress and reports from the captured standard output."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect the captured diagnostic stream and the exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The installed command help covers additional unbound switches: --tmpdir, --debug, --help."
        ],
        "missingOutputs": [
          "CWL returns the named output inside its working directory. A result directory may contain conditional files and intermediate logs."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf"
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
                "input": "genome_dir"
              },
              {
                "input": "batchfile"
              },
              {
                "input": "min_af"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "extension"
              },
              {
                "input": "prefix"
              },
              {
                "input": "cpus"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "select-source",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "genome_dir"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "batchfile"
                  }
                }
              ]
            },
            "doc": "Choose one of the two input sources.",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/ani_rep/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/batchfile.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/ani_rep.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
            ]
          },
          {
            "key": "exclusive-sources",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "genome_dir"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "batchfile"
                    }
                  }
                ]
              }
            },
            "doc": "Supply only one source for this operation.",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/ani_rep/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/batchfile.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/ani_rep.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "dir",
            "label": "Compare assemblies with GTDB representatives from a directory",
            "doc": "Provide a directory of FASTA files. Read <prefix>.ani_summary.tsv for matches and <prefix>.ani_closest.tsv for the per-query closest reference and aligned fraction.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "genome_dir"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "prefix"
              },
              {
                "input": "cpus"
              },
              {
                "input": "min_af"
              },
              {
                "input": "extension"
              }
            ],
            "common": [
              {
                "input": "genome_dir"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "prefix"
              },
              {
                "input": "cpus"
              },
              {
                "input": "min_af"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide a directory of FASTA files. Read <prefix>.ani_summary.tsv for matches and <prefix>.ani_closest.tsv for the per-query closest reference and aligned fraction.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genome_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "genomes"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "result"
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "toy"
                  },
                  {
                    "ref": {
                      "input": "cpus"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "min_af"
                    },
                    "value": 0.5
                  }
                ]
              },
              {
                "key": "extension",
                "doc": "Select .fna assemblies explicitly and inspect each query's closest GTDB representative.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genome_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "genomes"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "result"
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "toy"
                  },
                  {
                    "ref": {
                      "input": "cpus"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "min_af"
                    },
                    "value": 0.5
                  },
                  {
                    "ref": {
                      "input": "extension"
                    },
                    "value": "fna"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-dir",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "genome_dir"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "out_dir"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/ani_rep/stdout",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/batchfile.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/ani_rep.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "out_dir-result"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/ani_rep/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/batchfile.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/ani_rep.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
            ]
          },
          {
            "key": "batch",
            "label": "Compare assemblies with GTDB representatives from a batch TSV",
            "doc": "Provide a headerless batch TSV and make its listed paths accessible in the container. Read <prefix>.ani_summary.tsv for matches and <prefix>.ani_closest.tsv for the per-query closest reference and aligned fraction.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "batchfile"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "prefix"
              },
              {
                "input": "cpus"
              },
              {
                "input": "min_af"
              }
            ],
            "common": [
              {
                "input": "batchfile"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "prefix"
              },
              {
                "input": "cpus"
              },
              {
                "input": "min_af"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide a headerless batch TSV and make its listed paths accessible in the container. Read <prefix>.ani_summary.tsv for matches and <prefix>.ani_closest.tsv for the per-query closest reference and aligned fraction.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "batchfile"
                    },
                    "value": {
                      "class": "File",
                      "location": "batch.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "result"
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "toy"
                  },
                  {
                    "ref": {
                      "input": "cpus"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "min_af"
                    },
                    "value": 0.5
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-batch",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "batchfile"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "out_dir"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/ani_rep/stdout",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/batchfile.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/ani_rep.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "out_dir-result"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/ani_rep/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/batchfile.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/ani_rep.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read progress and reports from the captured standard output.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/ani_rep/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/batchfile.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/ani_rep.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect the captured diagnostic stream and the exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/ani_rep/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/batchfile.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/ani_rep.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
            ]
          },
          {
            "key": "out_dir-result",
            "label": "Stage results",
            "doc": "Read <prefix>.ani_summary.tsv for matches and <prefix>.ani_closest.tsv for the per-query closest reference and aligned fraction.",
            "kind": "directory",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/ani_rep/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/batchfile.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/ani_rep.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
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
      "id": "#align-markers",
      "class": "CommandLineTool",
      "label": "Align previously identified marker genes",
      "doc": "Read a completed identify output root, align the markers and produce domain-specific concatenated marker MSAs. The native taxon-filter examples use current R232 names such as p__Pseudomonadota and p__Actinomycetota.",
      "baseCommand": [
        "taf-gtdbtk",
        "gtdbtk",
        "align"
      ],
      "inputs": [
        {
          "id": "identify_dir",
          "label": "Completed identification directory",
          "type": "Directory",
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--identify_dir",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load marker identifications from a previous stage.\nValue: The complete output root given to identify.\nIf omitted: Alignment requires the identification results.\nConditions: Preserve the identify subdirectory, intermediate marker calls and filename prefix.\nExample: identified",
          "taffish:cli": {
            "origin": "local",
            "long": "--identify_dir"
          }
        },
        {
          "id": "out_dir",
          "label": "Result directory",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--out_dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Collect the stage's reports and intermediate files.\nValue: A new relative directory name in the CWL working directory.\nIf omitted: This form asks for an explicit destination.\nConditions: Use a fresh directory. A later stage may require the whole result directory and the same prefix.\nExample: result",
          "taffish:cli": {
            "origin": "local",
            "long": "--out_dir"
          }
        },
        {
          "id": "prefix",
          "label": "Filename prefix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--prefix",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the prefix of output reports.\nValue: A filename component such as toy.\nIf omitted: The native prefix is gtdbtk.\nConditions: Retain the same prefix when continuing from an earlier stage.\nExample: toy",
          "taffish:cli": {
            "origin": "local",
            "long": "--prefix"
          }
        },
        {
          "id": "cpus",
          "label": "CPU threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--cpus"
          },
          "doc": "Purpose: Set the workers available to this stage.\nValue: A positive integer thread count.\nIf omitted: The native default is one CPU.\nConditions: Choose a count within the allocation. Additional threads can increase memory use.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--cpus"
          }
        },
        {
          "id": "skip_gtdb_refs",
          "label": "Omit GTDB sequences from the alignment",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--skip_gtdb_refs"
          },
          "doc": "Purpose: Use only user sequences in the MSA.\nValue: A switch without a value.\nIf omitted: GTDB reference sequences are retained.\nConditions: In de_novo_wf supply a supplemental taxonomy for rooting when this switch is enabled. Installation resources are still needed.\nExample: Enable --skip_gtdb_refs.",
          "taffish:cli": {
            "origin": "local",
            "long": "--skip_gtdb_refs"
          }
        },
        {
          "id": "custom_msa_filters",
          "label": "Use custom MSA filtering",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--custom_msa_filters"
          },
          "doc": "Purpose: Apply the configurable column-selection procedure during alignment.\nValue: A switch without a value.\nIf omitted: The release's canonical masking is used unless trimming is skipped.\nConditions: Mutually exclusive with --skip_trimming.\nExample: Enable --custom_msa_filters.",
          "taffish:cli": {
            "origin": "local",
            "long": "--custom_msa_filters"
          }
        },
        {
          "id": "skip_trimming",
          "label": "Keep untrimmed columns",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--skip_trimming"
          },
          "doc": "Purpose: Skip column filtering of the concatenated alignment.\nValue: A switch without a value.\nIf omitted: Use the canonical or explicitly selected custom filtering.\nConditions: Mutually exclusive with --custom_msa_filters.\nExample: Enable --skip_trimming.",
          "taffish:cli": {
            "origin": "local",
            "long": "--skip_trimming"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read progress and reports from the captured standard output.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Inspect the captured diagnostic stream and the exit status.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "out_dir_result",
          "label": "Marker alignments",
          "type": [
            "null",
            "Directory"
          ],
          "doc": "Read the user alignment and, when reference genomes are included, the combined domain MSA under align. Some outputs may be gzip-compressed.",
          "outputBinding": {
            "glob": "$(inputs.out_dir)"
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
          "doc": "Read progress and reports from the captured standard output."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect the captured diagnostic stream and the exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The installed command help covers additional unbound switches: --taxa_filter, --min_perc_aa, --cols_per_gene, --min_consensus, --max_consensus, --min_perc_taxa, --rnd_seed, --tmpdir, --debug, --help."
        ],
        "missingOutputs": [
          "CWL returns the named output inside its working directory. A result directory may contain conditional files and intermediate logs."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf"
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
                "input": "identify_dir"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "prefix"
              },
              {
                "input": "cpus"
              },
              {
                "input": "skip_gtdb_refs"
              },
              {
                "input": "custom_msa_filters"
              },
              {
                "input": "skip_trimming"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "one-filter",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "custom_msa_filters"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "custom_msa_filters"
                        },
                        "value": true
                      }
                    ]
                  },
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "skip_trimming"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "skip_trimming"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "Choose at most one alternative to canonical masking.",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/align/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/markers.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/output.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "canonical",
            "label": "Align with the release mask",
            "doc": "Supply the complete identify output and mount R232. Read the user alignment and, when reference genomes are included, the combined domain MSA under align. Some outputs may be gzip-compressed.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "identify_dir"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "prefix"
              },
              {
                "input": "cpus"
              }
            ],
            "common": [
              {
                "input": "identify_dir"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "prefix"
              },
              {
                "input": "cpus"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the complete identify output and mount R232. Read the user alignment and, when reference genomes are included, the combined domain MSA under align. Some outputs may be gzip-compressed.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "identify_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "identified"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "result"
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "toy"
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
            "rules": [
              {
                "key": "select-canonical",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "identify_dir"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "out_dir"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "custom_msa_filters"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "custom_msa_filters"
                            },
                            "value": true
                          }
                        ]
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "skip_trimming"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "skip_trimming"
                            },
                            "value": true
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/align/stdout",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/markers.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/output.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "out_dir-result"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/align/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/markers.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/output.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
            ]
          },
          {
            "key": "custom",
            "label": "Use the custom column filter",
            "doc": "Supply the complete identify output and mount R232. Read the user alignment and, when reference genomes are included, the combined domain MSA under align. Some outputs may be gzip-compressed.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "identify_dir"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "prefix"
              },
              {
                "input": "cpus"
              },
              {
                "input": "custom_msa_filters"
              }
            ],
            "common": [
              {
                "input": "identify_dir"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "prefix"
              },
              {
                "input": "cpus"
              },
              {
                "input": "custom_msa_filters"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the complete identify output and mount R232. Read the user alignment and, when reference genomes are included, the combined domain MSA under align. Some outputs may be gzip-compressed.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "identify_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "identified"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "result"
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "toy"
                  },
                  {
                    "ref": {
                      "input": "cpus"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "custom_msa_filters"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-custom",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "identify_dir"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "out_dir"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "custom_msa_filters"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "custom_msa_filters"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/align/stdout",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/markers.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/output.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "out_dir-result"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/align/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/markers.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/output.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
            ]
          },
          {
            "key": "untrimmed",
            "label": "Retain the untrimmed alignment",
            "doc": "Supply the complete identify output and mount R232. Read the user alignment and, when reference genomes are included, the combined domain MSA under align. Some outputs may be gzip-compressed.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "identify_dir"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "prefix"
              },
              {
                "input": "cpus"
              },
              {
                "input": "skip_trimming"
              },
              {
                "input": "skip_gtdb_refs"
              }
            ],
            "common": [
              {
                "input": "identify_dir"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "prefix"
              },
              {
                "input": "cpus"
              },
              {
                "input": "skip_trimming"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the complete identify output and mount R232. Read the user alignment and, when reference genomes are included, the combined domain MSA under align. Some outputs may be gzip-compressed.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "identify_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "identified"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "result"
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "toy"
                  },
                  {
                    "ref": {
                      "input": "cpus"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "skip_trimming"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "user-only",
                "doc": "Retain untrimmed columns and omit the GTDB reference sequences from the alignment of user genomes.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "identify_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "identified"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "result"
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "toy"
                  },
                  {
                    "ref": {
                      "input": "cpus"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "skip_trimming"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "skip_gtdb_refs"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-untrimmed",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "identify_dir"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "out_dir"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "skip_trimming"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "skip_trimming"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/align/stdout",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/markers.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/output.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "out_dir-result"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/align/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/markers.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/output.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read progress and reports from the captured standard output.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/align/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/markers.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/output.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect the captured diagnostic stream and the exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/align/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/markers.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/output.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
            ]
          },
          {
            "key": "out_dir-result",
            "label": "Marker alignments",
            "doc": "Read the user alignment and, when reference genomes are included, the combined domain MSA under align. Some outputs may be gzip-compressed.",
            "kind": "directory",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/align/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/markers.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/output.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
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
      "id": "#infer-unrooted-tree",
      "class": "CommandLineTool",
      "label": "Infer an unrooted tree from aligned proteins",
      "doc": "Infer an approximately maximum-likelihood tree from a protein MSA using the selected substitution model.",
      "baseCommand": [
        "taf-gtdbtk",
        "gtdbtk",
        "infer"
      ],
      "inputs": [
        {
          "id": "msa_file",
          "label": "Aligned proteins",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--msa_file",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the alignment used to infer the unrooted tree.\nValue: A protein FASTA with aligned sequences of equal width and distinct tip names.\nIf omitted: The stage requires an alignment.\nConditions: Preserve meaningful identifiers for downstream rooting and decoration.\nExample: four.faa",
          "taffish:cli": {
            "origin": "local",
            "long": "--msa_file"
          }
        },
        {
          "id": "out_dir",
          "label": "Result directory",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--out_dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Collect the stage's reports and intermediate files.\nValue: A new relative directory name in the CWL working directory.\nIf omitted: This form asks for an explicit destination.\nConditions: Use a fresh directory. A later stage may require the whole result directory and the same prefix.\nExample: result",
          "taffish:cli": {
            "origin": "local",
            "long": "--out_dir"
          }
        },
        {
          "id": "prot_model",
          "label": "Protein substitution model",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--prot_model",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the amino-acid substitution model used to infer the tree.\nValue: One of JTT, WAG and LG.\nIf omitted: The native default is WAG.\nConditions: Spelling and capitalization are significant.\nExample: WAG",
          "taffish:cli": {
            "origin": "local",
            "long": "--prot_model"
          }
        },
        {
          "id": "prefix",
          "label": "Filename prefix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--prefix",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the prefix of output reports.\nValue: A filename component such as toy.\nIf omitted: The native prefix is gtdbtk.\nConditions: Retain the same prefix when continuing from an earlier stage.\nExample: toy",
          "taffish:cli": {
            "origin": "local",
            "long": "--prefix"
          }
        },
        {
          "id": "cpus",
          "label": "CPU threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--cpus"
          },
          "doc": "Purpose: Set the workers available to this stage.\nValue: A positive integer thread count.\nIf omitted: The native default is one CPU.\nConditions: Choose a count within the allocation. Additional threads can increase memory use.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--cpus"
          }
        },
        {
          "id": "gamma",
          "label": "Gamma rate rescaling",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--gamma"
          },
          "doc": "Purpose: Rescale branch lengths under the Gamma20 model.\nValue: A switch without a value.\nIf omitted: Use the stage's native rate treatment.\nConditions: This affects branch length estimation for the chosen substitution model.\nExample: Enable --gamma.",
          "taffish:cli": {
            "origin": "local",
            "long": "--gamma"
          }
        },
        {
          "id": "no_support",
          "label": "Skip local support estimates",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--no_support"
          },
          "doc": "Purpose: Omit local branch support calculations.\nValue: A switch without a value.\nIf omitted: The tree program estimates local support.\nConditions: Branch lengths are still written; the output tree can be inspected without support labels.\nExample: Enable --no_support.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no_support"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read progress and reports from the captured standard output.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Inspect the captured diagnostic stream and the exit status.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "out_dir_result",
          "label": "Unrooted tree and logs",
          "type": [
            "null",
            "Directory"
          ],
          "doc": "Read <prefix>.unrooted.tree from the output root. The underlying Newick tree and run logs live in infer/intermediate_results.",
          "outputBinding": {
            "glob": "$(inputs.out_dir)"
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
          "doc": "Read progress and reports from the captured standard output."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect the captured diagnostic stream and the exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The installed command help covers additional unbound switches: --tmpdir, --debug, --help."
        ],
        "missingOutputs": [
          "CWL returns the named output inside its working directory. A result directory may contain conditional files and intermediate logs."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf"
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
                "input": "msa_file"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "prot_model"
              },
              {
                "input": "prefix"
              },
              {
                "input": "cpus"
              },
              {
                "input": "gamma"
              },
              {
                "input": "no_support"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "protein-model",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "prot_model"
                  },
                  "value": "JTT"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "prot_model"
                  },
                  "value": "WAG"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "prot_model"
                  },
                  "value": "LG"
                }
              ]
            },
            "doc": "Select JTT, WAG or LG.",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/infer/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/external/fasttree.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "prot_model"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "jtt",
            "label": "Infer a tree with JTT",
            "doc": "Read an aligned protein FASTA and use the JTT model. Read <prefix>.unrooted.tree from the output root. The underlying Newick tree and run logs live in infer/intermediate_results.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "msa_file"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "prot_model"
              },
              {
                "input": "prefix"
              },
              {
                "input": "cpus"
              }
            ],
            "common": [
              {
                "input": "msa_file"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "prot_model"
              },
              {
                "input": "prefix"
              },
              {
                "input": "cpus"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read an aligned protein FASTA and use the JTT model. Read <prefix>.unrooted.tree from the output root. The underlying Newick tree and run logs live in infer/intermediate_results.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "msa_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "four.faa"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "result"
                  },
                  {
                    "ref": {
                      "input": "prot_model"
                    },
                    "value": "JTT"
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "toy"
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
            "rules": [
              {
                "key": "select-jtt",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "msa_file"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "out_dir"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "prot_model"
                      },
                      "value": "JTT"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/infer/stdout",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/external/fasttree.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "out_dir-result"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/infer/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/external/fasttree.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
            ]
          },
          {
            "key": "wag",
            "label": "Infer a tree with WAG",
            "doc": "Read an aligned protein FASTA and use the WAG model. Read <prefix>.unrooted.tree from the output root. The underlying Newick tree and run logs live in infer/intermediate_results.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "msa_file"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "prot_model"
              },
              {
                "input": "prefix"
              },
              {
                "input": "cpus"
              },
              {
                "input": "gamma"
              },
              {
                "input": "no_support"
              }
            ],
            "common": [
              {
                "input": "msa_file"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "prot_model"
              },
              {
                "input": "prefix"
              },
              {
                "input": "cpus"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read an aligned protein FASTA and use the WAG model. Read <prefix>.unrooted.tree from the output root. The underlying Newick tree and run logs live in infer/intermediate_results.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "msa_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "four.faa"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "result"
                  },
                  {
                    "ref": {
                      "input": "prot_model"
                    },
                    "value": "WAG"
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "toy"
                  },
                  {
                    "ref": {
                      "input": "cpus"
                    },
                    "value": 1
                  }
                ]
              },
              {
                "key": "gamma",
                "doc": "Rescale the WAG tree's branch lengths using Gamma20 and omit local support values. Inspect the unrooted Newick file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "msa_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "four.faa"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "result"
                  },
                  {
                    "ref": {
                      "input": "prot_model"
                    },
                    "value": "WAG"
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "toy"
                  },
                  {
                    "ref": {
                      "input": "cpus"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "gamma"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "no_support"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-wag",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "msa_file"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "out_dir"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "prot_model"
                      },
                      "value": "WAG"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/infer/stdout",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/external/fasttree.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "out_dir-result"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/infer/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/external/fasttree.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
            ]
          },
          {
            "key": "lg",
            "label": "Infer a tree with LG",
            "doc": "Read an aligned protein FASTA and use the LG model. Read <prefix>.unrooted.tree from the output root. The underlying Newick tree and run logs live in infer/intermediate_results.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "msa_file"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "prot_model"
              },
              {
                "input": "prefix"
              },
              {
                "input": "cpus"
              }
            ],
            "common": [
              {
                "input": "msa_file"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "prot_model"
              },
              {
                "input": "prefix"
              },
              {
                "input": "cpus"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read an aligned protein FASTA and use the LG model. Read <prefix>.unrooted.tree from the output root. The underlying Newick tree and run logs live in infer/intermediate_results.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "msa_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "four.faa"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "result"
                  },
                  {
                    "ref": {
                      "input": "prot_model"
                    },
                    "value": "LG"
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "toy"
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
            "rules": [
              {
                "key": "select-lg",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "msa_file"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "out_dir"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "prot_model"
                      },
                      "value": "LG"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/infer/stdout",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/external/fasttree.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "out_dir-result"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/infer/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/external/fasttree.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read progress and reports from the captured standard output.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/infer/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/external/fasttree.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect the captured diagnostic stream and the exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/infer/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/external/fasttree.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
            ]
          },
          {
            "key": "out_dir-result",
            "label": "Unrooted tree and logs",
            "doc": "Read <prefix>.unrooted.tree from the output root. The underlying Newick tree and run logs live in infer/intermediate_results.",
            "kind": "directory",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/infer/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/external/fasttree.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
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
      "id": "#root-tree",
      "class": "CommandLineTool",
      "label": "Root a tree on a named outgroup",
      "doc": "Identify the outgroup leaves using release and optional supplemental taxonomy, then reroot the input tree.",
      "baseCommand": [
        "taf-gtdbtk",
        "gtdbtk",
        "root"
      ],
      "inputs": [
        {
          "id": "input_tree",
          "label": "Input Newick tree",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--input_tree",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the source tree and its leaf identifiers.\nValue: A Newick file with branch lengths.\nIf omitted: The command requires an input tree.\nConditions: Use IDs matching the current taxonomy. Rank inference also needs a unique internal ingroup label.\nExample: tree.nwk",
          "taffish:cli": {
            "origin": "local",
            "long": "--input_tree"
          }
        },
        {
          "id": "outgroup_taxon",
          "label": "Outgroup taxon",
          "type": "string",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--outgroup_taxon",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the group used to root the tree.\nValue: A rank-prefixed taxon below domain, such as p__Quartz.\nIf omitted: The command requires an outgroup.\nConditions: Use a named phylum, class, order, family, genus or species with matching leaf identifiers. The domain rank is rejected.\nExample: p__Quartz",
          "taffish:cli": {
            "origin": "local",
            "long": "--outgroup_taxon"
          }
        },
        {
          "id": "custom_taxonomy_file",
          "label": "Supplemental taxonomy",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "prefix": "--custom_taxonomy_file",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply taxonomic lineages for additional or reassigned genome IDs.\nValue: A TSV with a genome ID and semicolon-separated rank-prefixed lineage on each row.\nIf omitted: Only the available reference and classification taxonomy are used.\nConditions: Match leaf IDs. A classification summary and a supplemental file must refer to disjoint genome IDs when used together.\nExample: supplement.tsv",
          "taffish:cli": {
            "origin": "local",
            "long": "--custom_taxonomy_file"
          }
        },
        {
          "id": "gtdbtk_classification_file",
          "label": "GTDB-Tk classification summary",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--gtdbtk_classification_file",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read taxonomy for genomes already classified by GTDB-Tk.\nValue: A domain summary TSV produced by the matching classify workflow.\nIf omitted: Use reference and any supplemental taxonomy.\nConditions: Use the native summary columns and keep its IDs disjoint from those in a simultaneous supplemental taxonomy file.\nExample: gtdbtk.bac120.summary.tsv",
          "taffish:cli": {
            "origin": "local",
            "long": "--gtdbtk_classification_file"
          }
        },
        {
          "id": "output_tree",
          "label": "Result tree filename",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--output_tree",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the resulting Newick tree to a separate file.\nValue: A relative filename in the working directory.\nIf omitted: The command requires an output path.\nConditions: Use a fresh filename such as result.nwk so the input stays available.\nExample: result.nwk",
          "taffish:cli": {
            "origin": "local",
            "long": "--output_tree"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read progress and reports from the captured standard output.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Inspect the captured diagnostic stream and the exit status.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "output_tree_result",
          "label": "Processed Newick tree",
          "type": [
            "null",
            "File"
          ],
          "doc": "Identify the outgroup leaves using release and optional supplemental taxonomy, then reroot the input tree.",
          "outputBinding": {
            "glob": "$(inputs.output_tree)"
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
          "doc": "Read progress and reports from the captured standard output."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect the captured diagnostic stream and the exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The installed command help covers additional unbound switches: --tmpdir, --debug, --help."
        ],
        "missingOutputs": [
          "CWL returns the named output inside its working directory. A result directory may contain conditional files and intermediate logs."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf"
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
                "input": "input_tree"
              },
              {
                "input": "outgroup_taxon"
              },
              {
                "input": "custom_taxonomy_file"
              },
              {
                "input": "gtdbtk_classification_file"
              },
              {
                "input": "output_tree"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "reference",
            "label": "Root a tree on a named outgroup using reference taxonomy",
            "doc": "Read the result tree and check the matching genome identifiers. The reference taxonomy supplies the leaf assignments.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input_tree"
              },
              {
                "input": "output_tree"
              },
              {
                "input": "outgroup_taxon"
              }
            ],
            "common": [
              {
                "input": "input_tree"
              },
              {
                "input": "output_tree"
              },
              {
                "input": "outgroup_taxon"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the result tree and check the matching genome identifiers. The reference taxonomy supplies the leaf assignments.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_tree"
                    },
                    "value": {
                      "class": "File",
                      "location": "tree.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_tree"
                    },
                    "value": "result.nwk"
                  },
                  {
                    "ref": {
                      "input": "outgroup_taxon"
                    },
                    "value": "p__Quartz"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-reference",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input_tree"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "output_tree"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "outgroup_taxon"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "custom_taxonomy_file"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "gtdbtk_classification_file"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/root/stdout",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/reroot_tree.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "output_tree-result"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/root/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/reroot_tree.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
            ]
          },
          {
            "key": "supplement",
            "label": "Root a tree on a named outgroup using supplemental taxonomy",
            "doc": "Read the result tree and check the matching genome identifiers. The supplemental TSV adds or replaces taxonomic assignments.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input_tree"
              },
              {
                "input": "output_tree"
              },
              {
                "input": "outgroup_taxon"
              },
              {
                "input": "custom_taxonomy_file"
              }
            ],
            "common": [
              {
                "input": "input_tree"
              },
              {
                "input": "output_tree"
              },
              {
                "input": "outgroup_taxon"
              },
              {
                "input": "custom_taxonomy_file"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the result tree and check the matching genome identifiers. The supplemental TSV adds or replaces taxonomic assignments.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_tree"
                    },
                    "value": {
                      "class": "File",
                      "location": "tree.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_tree"
                    },
                    "value": "result.nwk"
                  },
                  {
                    "ref": {
                      "input": "outgroup_taxon"
                    },
                    "value": "p__Quartz"
                  },
                  {
                    "ref": {
                      "input": "custom_taxonomy_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "supplement.tsv"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-supplement",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input_tree"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "output_tree"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "outgroup_taxon"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "custom_taxonomy_file"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/root/stdout",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/reroot_tree.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "output_tree-result"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/root/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/reroot_tree.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
            ]
          },
          {
            "key": "classification-summary",
            "label": "Use a completed GTDB-Tk classification summary",
            "doc": "Supply the full native domain summary. The first two columns supply tip IDs and taxonomy; the reader checks all twenty column headings in the release's original order.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input_tree"
              },
              {
                "input": "output_tree"
              },
              {
                "input": "gtdbtk_classification_file"
              },
              {
                "input": "outgroup_taxon"
              }
            ],
            "common": [
              {
                "input": "input_tree"
              },
              {
                "input": "output_tree"
              },
              {
                "input": "gtdbtk_classification_file"
              },
              {
                "input": "outgroup_taxon"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the full native domain summary. The first two columns supply tip IDs and taxonomy; the reader checks all twenty column headings in the release's original order.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_tree"
                    },
                    "value": {
                      "class": "File",
                      "location": "tree.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_tree"
                    },
                    "value": "result.nwk"
                  },
                  {
                    "ref": {
                      "input": "gtdbtk_classification_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "gtdbtk.bac120.summary.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "outgroup_taxon"
                    },
                    "value": "p__Pearl"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-classification-summary",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input_tree"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "output_tree"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "gtdbtk_classification_file"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "outgroup_taxon"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/classify_summary.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-options-01/root-summary/result.json",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-options-01/duplicate-mappings/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "output_tree-result"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/classify_summary.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-options-01/root-summary/result.json",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-options-01/duplicate-mappings/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read progress and reports from the captured standard output.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/root/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/reroot_tree.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect the captured diagnostic stream and the exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/root/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/reroot_tree.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
            ]
          },
          {
            "key": "output_tree-result",
            "label": "Processed Newick tree",
            "doc": "Identify the outgroup leaves using release and optional supplemental taxonomy, then reroot the input tree.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/root/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/reroot_tree.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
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
      "id": "#decorate-tree",
      "class": "CommandLineTool",
      "label": "Place taxonomy labels on a tree",
      "doc": "Use taxonomic lineages to label internal nodes and write the per-taxon statistics and per-tip taxonomy tables.",
      "baseCommand": [
        "taf-gtdbtk",
        "gtdbtk",
        "decorate"
      ],
      "inputs": [
        {
          "id": "input_tree",
          "label": "Input Newick tree",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--input_tree",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the source tree and its leaf identifiers.\nValue: A Newick file with branch lengths.\nIf omitted: The command requires an input tree.\nConditions: Use IDs matching the current taxonomy. Rank inference also needs a unique internal ingroup label.\nExample: tree.nwk",
          "taffish:cli": {
            "origin": "local",
            "long": "--input_tree"
          }
        },
        {
          "id": "custom_taxonomy_file",
          "label": "Supplemental taxonomy",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--custom_taxonomy_file",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply taxonomic lineages for additional or reassigned genome IDs.\nValue: A TSV with a genome ID and semicolon-separated rank-prefixed lineage on each row.\nIf omitted: Only the available reference and classification taxonomy are used.\nConditions: Match leaf IDs. A classification summary and a supplemental file must refer to disjoint genome IDs when used together.\nExample: supplement.tsv",
          "taffish:cli": {
            "origin": "local",
            "long": "--custom_taxonomy_file"
          }
        },
        {
          "id": "gtdbtk_classification_file",
          "label": "GTDB-Tk classification summary",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "prefix": "--gtdbtk_classification_file",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read taxonomy for genomes already classified by GTDB-Tk.\nValue: A domain summary TSV produced by the matching classify workflow.\nIf omitted: Use reference and any supplemental taxonomy.\nConditions: Use the native summary columns and keep its IDs disjoint from those in a simultaneous supplemental taxonomy file.\nExample: gtdbtk.bac120.summary.tsv",
          "taffish:cli": {
            "origin": "local",
            "long": "--gtdbtk_classification_file"
          }
        },
        {
          "id": "output_tree",
          "label": "Result tree filename",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--output_tree",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the resulting Newick tree to a separate file.\nValue: A relative filename in the working directory.\nIf omitted: The command requires an output path.\nConditions: Use a fresh filename such as result.nwk so the input stays available.\nExample: result.nwk",
          "taffish:cli": {
            "origin": "local",
            "long": "--output_tree"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read progress and reports from the captured standard output.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Inspect the captured diagnostic stream and the exit status.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "output_tree_result",
          "label": "Processed Newick tree",
          "type": [
            "null",
            "File"
          ],
          "doc": "Use taxonomic lineages to label internal nodes and write the per-taxon statistics and per-tip taxonomy tables.",
          "outputBinding": {
            "glob": "$(inputs.output_tree)"
          }
        },
        {
          "id": "tree_table",
          "label": "Per-taxon placement statistics",
          "type": [
            "null",
            "File"
          ],
          "doc": "Read per-taxon placement statistics from the file formed by appending -table to the output tree name. Use a filename in the working directory to return this companion.",
          "outputBinding": {
            "glob": "*-table"
          }
        },
        {
          "id": "tree_taxonomy",
          "label": "Inferred tip taxonomies",
          "type": [
            "null",
            "File"
          ],
          "doc": "Read inferred tip taxonomies from the file formed by appending -taxonomy to the output tree name. Use a filename in the working directory to return this companion.",
          "outputBinding": {
            "glob": "*-taxonomy"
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
          "doc": "Read progress and reports from the captured standard output."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect the captured diagnostic stream and the exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The installed command help covers additional unbound switches: --tmpdir, --debug, --help."
        ],
        "missingOutputs": [
          "CWL returns the named output inside its working directory. A result directory may contain conditional files and intermediate logs."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf"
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
                "input": "input_tree"
              },
              {
                "input": "custom_taxonomy_file"
              },
              {
                "input": "gtdbtk_classification_file"
              },
              {
                "input": "output_tree"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "reference",
            "label": "Place taxonomy labels on a tree using reference taxonomy",
            "doc": "Read the result tree and check the matching genome identifiers. The reference taxonomy supplies the leaf assignments.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input_tree"
              },
              {
                "input": "output_tree"
              }
            ],
            "common": [
              {
                "input": "input_tree"
              },
              {
                "input": "output_tree"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the result tree and check the matching genome identifiers. The reference taxonomy supplies the leaf assignments.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_tree"
                    },
                    "value": {
                      "class": "File",
                      "location": "tree.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_tree"
                    },
                    "value": "result.nwk"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-reference",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input_tree"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "output_tree"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "custom_taxonomy_file"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "gtdbtk_classification_file"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/decorate/stdout",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/decorate.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "output_tree-result",
              "tree-table",
              "tree-taxonomy"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/decorate/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/decorate.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
            ]
          },
          {
            "key": "supplement",
            "label": "Place taxonomy labels on a tree using supplemental taxonomy",
            "doc": "Read the result tree and check the matching genome identifiers. The supplemental TSV adds or replaces taxonomic assignments.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input_tree"
              },
              {
                "input": "output_tree"
              },
              {
                "input": "custom_taxonomy_file"
              }
            ],
            "common": [
              {
                "input": "input_tree"
              },
              {
                "input": "output_tree"
              },
              {
                "input": "custom_taxonomy_file"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the result tree and check the matching genome identifiers. The supplemental TSV adds or replaces taxonomic assignments.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_tree"
                    },
                    "value": {
                      "class": "File",
                      "location": "tree.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_tree"
                    },
                    "value": "result.nwk"
                  },
                  {
                    "ref": {
                      "input": "custom_taxonomy_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "supplement.tsv"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-supplement",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input_tree"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "output_tree"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "custom_taxonomy_file"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/decorate/stdout",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/decorate.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "output_tree-result",
              "tree-table",
              "tree-taxonomy"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/decorate/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/decorate.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
            ]
          },
          {
            "key": "classification-summary",
            "label": "Use a completed GTDB-Tk classification summary",
            "doc": "Supply the full native domain summary. The first two columns supply tip IDs and taxonomy; the reader checks all twenty column headings in the release's original order.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input_tree"
              },
              {
                "input": "output_tree"
              },
              {
                "input": "gtdbtk_classification_file"
              }
            ],
            "common": [
              {
                "input": "input_tree"
              },
              {
                "input": "output_tree"
              },
              {
                "input": "gtdbtk_classification_file"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the full native domain summary. The first two columns supply tip IDs and taxonomy; the reader checks all twenty column headings in the release's original order.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_tree"
                    },
                    "value": {
                      "class": "File",
                      "location": "tree.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_tree"
                    },
                    "value": "result.nwk"
                  },
                  {
                    "ref": {
                      "input": "gtdbtk_classification_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "gtdbtk.bac120.summary.tsv"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-classification-summary",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input_tree"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "output_tree"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "gtdbtk_classification_file"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/classify_summary.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-options-01/decorate-summary/result.json",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-options-01/duplicate-mappings/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "output_tree-result",
              "tree-table",
              "tree-taxonomy"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/files/classify_summary.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-options-01/decorate-summary/result.json",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-options-01/duplicate-mappings/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read progress and reports from the captured standard output.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/decorate/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/decorate.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect the captured diagnostic stream and the exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/decorate/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/decorate.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
            ]
          },
          {
            "key": "output_tree-result",
            "label": "Processed Newick tree",
            "doc": "Use taxonomic lineages to label internal nodes and write the per-taxon statistics and per-tip taxonomy tables.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/decorate/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/decorate.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
            ]
          },
          {
            "key": "tree-table",
            "label": "Per-taxon placement statistics",
            "doc": "Read per-taxon placement statistics from the file formed by appending -table to the output tree name. Use a filename in the working directory to return this companion.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/decorate/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/decorate.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
            ]
          },
          {
            "key": "tree-taxonomy",
            "label": "Inferred tip taxonomies",
            "doc": "Read inferred tip taxonomies from the file formed by appending -taxonomy to the output tree name. Use a filename in the working directory to return this companion.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/decorate/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/decorate.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/result.json"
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
      "id": "#infer-ranks",
      "class": "CommandLineTool",
      "label": "Annotate ingroup nodes with relative evolutionary divergence",
      "doc": "Use a rooted, taxonomically labelled tree with reference leaf IDs and the matching paired-leaf RED values for its domain.",
      "baseCommand": [
        "taf-gtdbtk",
        "gtdbtk",
        "infer_ranks"
      ],
      "inputs": [
        {
          "id": "input_tree",
          "label": "Input Newick tree",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--input_tree",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the source tree and its leaf identifiers.\nValue: A Newick file with branch lengths.\nIf omitted: The command requires an input tree.\nConditions: Use IDs matching the current taxonomy. Rank inference also needs a unique internal ingroup label.\nExample: tree.nwk",
          "taffish:cli": {
            "origin": "local",
            "long": "--input_tree"
          }
        },
        {
          "id": "ingroup_taxon",
          "label": "Labelled ingroup",
          "type": "string",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--ingroup_taxon",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Identify the clade whose internal nodes receive RED annotations.\nValue: A single rank-prefixed internal taxon present in the rooted tree and reference taxonomy.\nIf omitted: Rank inference requires this taxon.\nConditions: The reference RED table must identify the ingroup's common ancestor by matching leaf IDs.\nExample: c__Marble",
          "taffish:cli": {
            "origin": "local",
            "long": "--ingroup_taxon"
          }
        },
        {
          "id": "output_tree",
          "label": "Result tree filename",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 3,
            "prefix": "--output_tree",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the resulting Newick tree to a separate file.\nValue: A relative filename in the working directory.\nIf omitted: The command requires an output path.\nConditions: Use a fresh filename such as result.nwk so the input stays available.\nExample: result.nwk",
          "taffish:cli": {
            "origin": "local",
            "long": "--output_tree"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read progress and reports from the captured standard output.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Inspect the captured diagnostic stream and the exit status.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "output_tree_result",
          "label": "Processed Newick tree",
          "type": [
            "null",
            "File"
          ],
          "doc": "Use a rooted, taxonomically labelled tree with reference leaf IDs and the matching paired-leaf RED values for its domain.",
          "outputBinding": {
            "glob": "$(inputs.output_tree)"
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
          "doc": "Read progress and reports from the captured standard output."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect the captured diagnostic stream and the exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The installed command help covers additional unbound switches: --tmpdir, --debug, --help."
        ],
        "missingOutputs": [
          "CWL returns the named output inside its working directory. A result directory may contain conditional files and intermediate logs."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf"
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
                "input": "input_tree"
              },
              {
                "input": "ingroup_taxon"
              },
              {
                "input": "output_tree"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "bacterial",
            "label": "Annotate a bacterial ingroup",
            "doc": "Use the matching domain's taxonomy, median values and reference leaf-pair RED table. Read RED and rank annotations from the chosen ingroup.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input_tree"
              },
              {
                "input": "output_tree"
              },
              {
                "input": "ingroup_taxon"
              }
            ],
            "common": [
              {
                "input": "input_tree"
              },
              {
                "input": "output_tree"
              },
              {
                "input": "ingroup_taxon"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the matching domain's taxonomy, median values and reference leaf-pair RED table. Read RED and rank annotations from the chosen ingroup.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_tree"
                    },
                    "value": {
                      "class": "File",
                      "location": "decorated.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_tree"
                    },
                    "value": "result.nwk"
                  },
                  {
                    "ref": {
                      "input": "ingroup_taxon"
                    },
                    "value": "c__Marble"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-bacterial",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input_tree"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "output_tree"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ingroup_taxon"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/infer_ranks/stdout",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/infer_ranks.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/rank-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "output_tree-result"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/infer_ranks/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/infer_ranks.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/rank-cases-01/result.json"
            ]
          },
          {
            "key": "archaeal",
            "label": "Annotate a archaeal ingroup",
            "doc": "Use the matching domain's taxonomy, median values and reference leaf-pair RED table. Read RED and rank annotations from the chosen ingroup.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input_tree"
              },
              {
                "input": "output_tree"
              },
              {
                "input": "ingroup_taxon"
              }
            ],
            "common": [
              {
                "input": "input_tree"
              },
              {
                "input": "output_tree"
              },
              {
                "input": "ingroup_taxon"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the matching domain's taxonomy, median values and reference leaf-pair RED table. Read RED and rank annotations from the chosen ingroup.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_tree"
                    },
                    "value": {
                      "class": "File",
                      "location": "archaeal.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_tree"
                    },
                    "value": "result.nwk"
                  },
                  {
                    "ref": {
                      "input": "ingroup_taxon"
                    },
                    "value": "c__Quartz"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-archaeal",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input_tree"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "output_tree"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ingroup_taxon"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/infer_ranks/stdout",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/infer_ranks.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/rank-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "output_tree-result"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/infer_ranks/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/infer_ranks.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/rank-cases-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read progress and reports from the captured standard output.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/infer_ranks/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/infer_ranks.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/rank-cases-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect the captured diagnostic stream and the exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/infer_ranks/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/infer_ranks.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/rank-cases-01/result.json"
            ]
          },
          {
            "key": "output_tree-result",
            "label": "Processed Newick tree",
            "doc": "Use a rooted, taxonomically labelled tree with reference leaf IDs and the matching paired-leaf RED values for its domain.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/infer_ranks/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/infer_ranks.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/rank-cases-01/result.json"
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
      "id": "#test-installation",
      "class": "CommandLineTool",
      "label": "Run the packaged classification self-test",
      "doc": "Run the tool's bundled test genomes through the classification workflow using the full-tree placement settings. A complete compatible database and sufficient memory are required. The bundled test invokes the full-tree option. The native help requires more than 950 GB of RAM to load the unsplit bacterial reference tree.",
      "baseCommand": [
        "taf-gtdbtk",
        "gtdbtk",
        "test"
      ],
      "inputs": [
        {
          "id": "out_dir",
          "label": "Result directory",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--out_dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Collect the stage's reports and intermediate files.\nValue: A new relative directory name in the CWL working directory.\nIf omitted: The native test uses a temporary directory if omitted. This form requires a name to return the test report.\nConditions: Use a fresh directory. A later stage may require the whole result directory and the same prefix.\nExample: result",
          "taffish:cli": {
            "origin": "local",
            "long": "--out_dir"
          }
        },
        {
          "id": "cpus",
          "label": "CPU threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--cpus"
          },
          "doc": "Purpose: Set the workers available to this stage.\nValue: A positive integer thread count.\nIf omitted: The native default is one CPU.\nConditions: Choose a count within the allocation. Additional threads can increase memory use.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--cpus"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read progress and reports from the captured standard output.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Inspect the captured diagnostic stream and the exit status.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "out_dir_result",
          "label": "Self-test directory",
          "type": [
            "null",
            "Directory"
          ],
          "doc": "Read test_execution.log and the output subdirectory. Choose a fresh parent without a pre-existing genomes child.",
          "outputBinding": {
            "glob": "$(inputs.out_dir)"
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
          "doc": "Read progress and reports from the captured standard output."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect the captured diagnostic stream and the exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The installed command help covers additional unbound switches: --debug, --help."
        ],
        "missingOutputs": [
          "CWL returns the named output inside its working directory. A result directory may contain conditional files and intermediate logs."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf"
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
                "input": "out_dir"
              },
              {
                "input": "cpus"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "retain",
            "label": "Keep the self-test report",
            "doc": "Run on an installation with the full reference and examine test_execution.log and the final classification.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "out_dir"
              },
              {
                "input": "cpus"
              }
            ],
            "common": [
              {
                "input": "out_dir"
              },
              {
                "input": "cpus"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Run on an installation with the full reference and examine test_execution.log and the final classification.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "self-test"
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
            "rules": [
              {
                "key": "select-retain",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "out_dir"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/test/stdout",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/test-resource/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "out_dir-result"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/test/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/test-resource/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read progress and reports from the captured standard output.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/test/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/test-resource/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect the captured diagnostic stream and the exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/test/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/test-resource/result.json"
            ]
          },
          {
            "key": "out_dir-result",
            "label": "Self-test directory",
            "doc": "Read test_execution.log and the output subdirectory. Choose a fresh parent without a pre-existing genomes child.",
            "kind": "directory",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/test/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/main.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/test-resource/result.json"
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
      "id": "#check-reference",
      "class": "CommandLineTool",
      "label": "Verify installed programs and reference data",
      "doc": "Check external dependency availability and compare the reference directories with the expected hashes for the selected release.",
      "baseCommand": [
        "taf-gtdbtk",
        "gtdbtk",
        "check_install"
      ],
      "inputs": [
        {
          "id": "db_version",
          "label": "Reference release number",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "--db_version"
          },
          "doc": "Purpose: Select the reference release whose file hashes will be checked.\nValue: An integer, such as 232 for R232.\nIf omitted: The checker uses its native reference-hash table.\nConditions: This package uses the R232 data layout. Installation checks require readable local data files.\nExample: 232",
          "taffish:cli": {
            "origin": "local",
            "long": "--db_version"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read progress and reports from the captured standard output.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Inspect the captured diagnostic stream and the exit status.",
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
          "doc": "Read progress and reports from the captured standard output."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect the captured diagnostic stream and the exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The installed command help covers additional unbound switches: --debug, --help."
        ],
        "missingOutputs": [
          "CWL returns the named output inside its working directory. A result directory may contain conditional files and intermediate logs."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf"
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
                "input": "db_version"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "configured",
            "label": "Check the configured reference",
            "doc": "Mount the complete data package at /refdata and inspect the dependency and reference-check diagnostics.",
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
                "doc": "Mount the complete data package at /refdata and inspect the dependency and reference-check diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ],
            "rules": [
              {
                "key": "select-configured",
                "severity": "error",
                "assert": {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "db_version"
                    }
                  }
                },
                "doc": "Leave --db_version unset to check the configured reference rather than requesting a particular release.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/check_install/stdout",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/misc.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/common.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/check_install-resource/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/check_install/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/misc.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/common.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/check_install-resource/result.json"
            ]
          },
          {
            "key": "r232",
            "label": "Check release R232",
            "doc": "Mount the complete data package at /refdata and inspect the dependency and reference-check diagnostics.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "db_version"
              }
            ],
            "common": [
              {
                "input": "db_version"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Mount the complete data package at /refdata and inspect the dependency and reference-check diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "db_version"
                    },
                    "value": 232
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-r232",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "db_version"
                  },
                  "value": 232
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/check_install/stdout",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/misc.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/common.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/check_install-resource/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/check_install/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/misc.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/common.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/check_install-resource/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read progress and reports from the captured standard output.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/check_install/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/misc.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/common.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/check_install-resource/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect the captured diagnostic stream and the exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/check_install/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/misc.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/gtdbtk/config/common.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/stage-cases-01/check_install-resource/result.json"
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
      "stderr": "capture.stderr"
    },
    {
      "id": "#translate-taxonomy",
      "class": "CommandLineTool",
      "label": "Translate GTDB assignments to NCBI taxonomy",
      "doc": "Read the classification summaries from a GTDB-Tk run and compute an NCBI taxonomy by majority vote within GTDB species clusters. Select the archaeal metadata, bacterial metadata or both.",
      "baseCommand": [
        "taf-gtdbtk",
        "gtdb_to_ncbi_majority_vote"
      ],
      "inputs": [
        {
          "id": "gtdbtk_output_dir",
          "label": "Classification output root",
          "type": "Directory",
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--gtdbtk_output_dir",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load the classification summary and any available placement trees.\nValue: The run's output root containing its classify subdirectory.\nIf omitted: The translator requires the classification output root.\nConditions: Match the prior filename prefix. If a selected domain summary is absent the translator warns, may exit successfully and can write only the header.\nExample: classified",
          "taffish:cli": {
            "origin": "local",
            "long": "--gtdbtk_output_dir"
          }
        },
        {
          "id": "ar53_metadata_file",
          "label": "Archaeal GTDB metadata",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--ar53_metadata_file",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read GTDB and NCBI taxonomy and the representative genome IDs for the archaeal species clusters.\nValue: A release-matched metadata TSV, plain text or gzip with a .gz suffix.\nIf omitted: Only domains with supplied metadata are processed.\nConditions: At least one domain metadata file is required. Include gtdb_taxonomy, ncbi_taxonomy and gtdb_genome_representative and keep the first column as the accession.\nExample: ar53.tsv",
          "taffish:cli": {
            "origin": "local",
            "long": "--ar53_metadata_file"
          }
        },
        {
          "id": "bac120_metadata_file",
          "label": "Bacterial GTDB metadata",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "prefix": "--bac120_metadata_file",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read GTDB and NCBI taxonomy and the representative genome IDs for the bacterial species clusters.\nValue: A release-matched metadata TSV, plain text or gzip with a .gz suffix.\nIf omitted: Only domains with supplied metadata are processed.\nConditions: At least one domain metadata file is required. Include gtdb_taxonomy, ncbi_taxonomy and gtdb_genome_representative and keep the first column as the accession.\nExample: bac120.tsv",
          "taffish:cli": {
            "origin": "local",
            "long": "--bac120_metadata_file"
          }
        },
        {
          "id": "output_file",
          "label": "Translated TSV filename",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--output_file",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write one classification comparison per retained query genome.\nValue: A relative TSV filename in the working directory.\nIf omitted: The command requires the output filename.\nConditions: Inspect all three columns and the number of returned data rows.\nExample: translated.tsv",
          "taffish:cli": {
            "origin": "local",
            "long": "--output_file"
          }
        },
        {
          "id": "gtdbtk_prefix",
          "label": "Classification filename prefix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--gtdbtk_prefix",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Locate summaries and trees that used a nondefault prefix.\nValue: The prefix originally supplied to classify or classify_wf.\nIf omitted: The native default is gtdbtk.\nConditions: Use the same prefix as the producer of the input directory.\nExample: custom",
          "taffish:cli": {
            "origin": "local",
            "long": "--gtdbtk_prefix"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the command's report from captured standard output.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostics",
          "doc": "Inspect captured diagnostics and the process exit status.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "output_file_result",
          "label": "Translated classification table",
          "type": [
            "null",
            "File"
          ],
          "doc": "Read Genome ID, GTDB classification and Majority vote NCBI classification. A missing summary can yield a header-only file.",
          "outputBinding": {
            "glob": "$(inputs.output_file)"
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
          "doc": "Read the command's report from captured standard output."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect captured diagnostics and the process exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "The translated TSV and captured report streams are returned from the working directory."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/translate/stdout"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "callable",
          "targets": []
        },
        "aliases": [
          "gtdb_to_ncbi_majority_vote.py"
        ],
        "groups": [
          {
            "key": "options",
            "label": "Inputs and options",
            "inputs": [
              {
                "input": "gtdbtk_output_dir"
              },
              {
                "input": "ar53_metadata_file"
              },
              {
                "input": "bac120_metadata_file"
              },
              {
                "input": "output_file"
              },
              {
                "input": "gtdbtk_prefix"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "at-least-one-domain",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "ar53_metadata_file"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "bac120_metadata_file"
                  }
                }
              ]
            },
            "doc": "Select the metadata for at least one domain.",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/translate/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/commands/gtdb_to_ncbi_majority_vote.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/commands/gtdb_to_ncbi_majority_vote",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/helper-cases-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "bacteria",
            "label": "Translate bacterial assignments",
            "doc": "Use release-matched metadata with the completed classification output and read the translated TSV.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "gtdbtk_output_dir"
              },
              {
                "input": "output_file"
              },
              {
                "input": "bac120_metadata_file"
              }
            ],
            "common": [
              {
                "input": "gtdbtk_output_dir"
              },
              {
                "input": "output_file"
              },
              {
                "input": "bac120_metadata_file"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use release-matched metadata with the completed classification output and read the translated TSV.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "gtdbtk_output_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "classified"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_file"
                    },
                    "value": "translated.tsv"
                  },
                  {
                    "ref": {
                      "input": "bac120_metadata_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "bac120.tsv"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-bacteria",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "gtdbtk_output_dir"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "output_file"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "bac120_metadata_file"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "ar53_metadata_file"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/translate/stdout",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/commands/gtdb_to_ncbi_majority_vote.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/commands/gtdb_to_ncbi_majority_vote",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/helper-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "output_file-result"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/translate/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/commands/gtdb_to_ncbi_majority_vote.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/commands/gtdb_to_ncbi_majority_vote",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/helper-cases-01/result.json"
            ]
          },
          {
            "key": "archaea",
            "label": "Translate archaeal assignments",
            "doc": "Use release-matched metadata with the completed classification output and read the translated TSV.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "gtdbtk_output_dir"
              },
              {
                "input": "output_file"
              },
              {
                "input": "ar53_metadata_file"
              }
            ],
            "common": [
              {
                "input": "gtdbtk_output_dir"
              },
              {
                "input": "output_file"
              },
              {
                "input": "ar53_metadata_file"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use release-matched metadata with the completed classification output and read the translated TSV.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "gtdbtk_output_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "classified"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_file"
                    },
                    "value": "translated.tsv"
                  },
                  {
                    "ref": {
                      "input": "ar53_metadata_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "ar53.tsv.gz"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-archaea",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "gtdbtk_output_dir"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "output_file"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ar53_metadata_file"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "bac120_metadata_file"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/translate/stdout",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/commands/gtdb_to_ncbi_majority_vote.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/commands/gtdb_to_ncbi_majority_vote",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/helper-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "output_file-result"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/translate/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/commands/gtdb_to_ncbi_majority_vote.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/commands/gtdb_to_ncbi_majority_vote",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/helper-cases-01/result.json"
            ]
          },
          {
            "key": "combined",
            "label": "Translate both domains with a custom prefix",
            "doc": "Use release-matched metadata with the completed classification output and read the translated TSV.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "gtdbtk_output_dir"
              },
              {
                "input": "output_file"
              },
              {
                "input": "ar53_metadata_file"
              },
              {
                "input": "bac120_metadata_file"
              },
              {
                "input": "gtdbtk_prefix"
              }
            ],
            "common": [
              {
                "input": "gtdbtk_output_dir"
              },
              {
                "input": "output_file"
              },
              {
                "input": "ar53_metadata_file"
              },
              {
                "input": "bac120_metadata_file"
              },
              {
                "input": "gtdbtk_prefix"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use release-matched metadata with the completed classification output and read the translated TSV.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "gtdbtk_output_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "classified"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_file"
                    },
                    "value": "translated.tsv"
                  },
                  {
                    "ref": {
                      "input": "ar53_metadata_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "ar53.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "bac120_metadata_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "bac120.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "gtdbtk_prefix"
                    },
                    "value": "custom"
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
                        "input": "gtdbtk_output_dir"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "output_file"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ar53_metadata_file"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "bac120_metadata_file"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "gtdbtk_prefix"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/translate/stdout",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/commands/gtdb_to_ncbi_majority_vote.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/commands/gtdb_to_ncbi_majority_vote",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/helper-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "output_file-result"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/translate/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/commands/gtdb_to_ncbi_majority_vote.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/commands/gtdb_to_ncbi_majority_vote",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/helper-cases-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the command's report from captured standard output.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/translate/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/commands/gtdb_to_ncbi_majority_vote.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/commands/gtdb_to_ncbi_majority_vote",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/helper-cases-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect captured diagnostics and the process exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/translate/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/commands/gtdb_to_ncbi_majority_vote.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/commands/gtdb_to_ncbi_majority_vote",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/helper-cases-01/result.json"
            ]
          },
          {
            "key": "output_file-result",
            "label": "Translated classification table",
            "doc": "Read Genome ID, GTDB classification and Majority vote NCBI classification. A missing summary can yield a header-only file.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/translate/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/commands/gtdb_to_ncbi_majority_vote.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/installed-source-01/files/commands/gtdb_to_ncbi_majority_vote",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/helper-cases-01/result.json"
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
      "id": "#package-help",
      "class": "CommandLineTool",
      "label": "Read the TAFFISH package help",
      "doc": "Read the report from standard output. No data file or reference library is required.",
      "baseCommand": [
        "taf-gtdbtk",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the command's report from captured standard output.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostics",
          "doc": "Inspect captured diagnostics and the process exit status.",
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
          "doc": "Read the command's report from captured standard output."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect captured diagnostics and the process exit status."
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
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf"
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
            "key": "report",
            "label": "Read the TAFFISH package help",
            "doc": "Read the report from standard output. No data file or reference library is required.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave standard input unused."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/wrapper-01/help/stdout"
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the report from standard output. No data file or reference library is required.",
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
            "doc": "Read the command's report from captured standard output.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/wrapper-01/help/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect captured diagnostics and the process exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/wrapper-01/help/stdout"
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
      "stderr": "capture.stderr"
    },
    {
      "id": "#package-version",
      "class": "CommandLineTool",
      "label": "Read the TAFFISH package version",
      "doc": "Read the report from standard output. No data file or reference library is required.",
      "baseCommand": [
        "taf-gtdbtk",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the command's report from captured standard output.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostics",
          "doc": "Inspect captured diagnostics and the process exit status.",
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
          "doc": "Read the command's report from captured standard output."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect captured diagnostics and the process exit status."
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
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf"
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
            "key": "report",
            "label": "Read the TAFFISH package version",
            "doc": "Read the report from standard output. No data file or reference library is required.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave standard input unused."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/wrapper-01/version/stdout"
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the report from standard output. No data file or reference library is required.",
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
            "doc": "Read the command's report from captured standard output.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/wrapper-01/version/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect captured diagnostics and the process exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/wrapper-01/version/stdout"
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
      "stderr": "capture.stderr"
    },
    {
      "id": "#upstream-version",
      "class": "CommandLineTool",
      "label": "Read the installed GTDB-Tk version",
      "doc": "Read the report from standard output. No data file or reference library is required.",
      "baseCommand": [
        "taf-gtdbtk",
        "gtdbtk",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the command's report from captured standard output.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostics",
          "doc": "Inspect captured diagnostics and the process exit status.",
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
          "doc": "Read the command's report from captured standard output."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect captured diagnostics and the process exit status."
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
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf"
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
            "key": "report",
            "label": "Read the installed GTDB-Tk version",
            "doc": "Read the report from standard output. No data file or reference library is required.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave standard input unused."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/version/stdout"
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the report from standard output. No data file or reference library is required.",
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
            "doc": "Read the command's report from captured standard output.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/version/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect captured diagnostics and the process exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/version/stdout"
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
      "stderr": "capture.stderr"
    },
    {
      "id": "#reference-plan",
      "class": "CommandLineTool",
      "label": "Inspect the fixed R232 plan",
      "doc": "Print JSON describing the official archive, its expected size and MD5, the unpack budget, reserve and destination. This command takes no network or installation step.",
      "baseCommand": [
        "taf-gtdbtk",
        "gtdbtk-download-r232-db",
        "--dry-run"
      ],
      "inputs": [
        {
          "id": "db_root",
          "label": "Reference parent directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--db-root",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the parent containing the prepared r232 directory.\nValue: A path visible in the packaged container. Use . for its working directory, or a host-bound path for persistence.\nIf omitted: The native helper uses its current working directory.\nConditions: Installation requires an existing, physical, writable parent without group or world write permission. Planning only prints the path. Verification opens the existing database read-only.\nExample: reference-store",
          "taffish:cli": {
            "origin": "local",
            "long": "--db-root"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the report and the exit status for the selected operation.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostics",
          "doc": "Read standard error for unmet prerequisites or a failed check.",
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
          "doc": "Read the report and the exit status for the selected operation."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read standard error for unmet prerequisites or a failed check."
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
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/docker/gtdbtk_resources.py"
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
                "input": "db_root"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "default",
            "label": "Plan in the current directory",
            "doc": "Read the resource identity and destination from the JSON report.",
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
                "doc": "Read the resource identity and destination from the JSON report.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ],
            "rules": [
              {
                "key": "select-default",
                "severity": "error",
                "assert": {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "db_root"
                    }
                  }
                },
                "doc": "Leave --db-root unset to plan in the current directory. Use the destination task to choose a different directory.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/docker/gtdbtk_resources.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/resources/stdout",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/utility-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/docker/gtdbtk_resources.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/resources/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/utility-cases-01/result.json"
            ]
          },
          {
            "key": "destination",
            "label": "Plan for a named parent",
            "doc": "Inspect the proposed destination under a named parent without creating it.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "db_root"
              }
            ],
            "common": [
              {
                "input": "db_root"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Inspect the proposed destination under a named parent without creating it.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "db_root"
                    },
                    "value": "reference-store"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-destination",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "db_root"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/docker/gtdbtk_resources.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/resources/stdout",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/utility-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/docker/gtdbtk_resources.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/resources/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/utility-cases-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the report and the exit status for the selected operation.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/docker/gtdbtk_resources.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/resources/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/utility-cases-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read standard error for unmet prerequisites or a failed check.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/docker/gtdbtk_resources.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/resources/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/utility-cases-01/result.json"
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
      "id": "#audit-reference",
      "class": "CommandLineTool",
      "label": "Verify a prepared R232 database",
      "doc": "Recompute the installed file inventory, including SHA-256, and check R232 metadata and the packaging control files. A complete prepared database is required.",
      "baseCommand": [
        "taf-gtdbtk",
        "gtdbtk-download-r232-db",
        "--verify"
      ],
      "inputs": [
        {
          "id": "db_root",
          "label": "Reference parent directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--db-root",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the parent containing the prepared r232 directory.\nValue: A path visible in the packaged container. Use . for its working directory, or a host-bound path for persistence.\nIf omitted: The native helper uses its current working directory.\nConditions: Installation requires an existing, physical, writable parent without group or world write permission. Planning only prints the path. Verification opens the existing database read-only.\nExample: reference-store",
          "taffish:cli": {
            "origin": "local",
            "long": "--db-root"
          }
        },
        {
          "id": "verify_path",
          "label": "Exact prepared directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--verify-path",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Audit this database directory directly.\nValue: The actual prepared r232 directory with its packaging records and data files.\nIf omitted: The helper audits r232 under the selected parent.\nConditions: An explicit verification path takes precedence over the parent. Verification reads the full inventory. Make the directory visible to the container at its staged path.\nExample: prepared",
          "taffish:cli": {
            "origin": "local",
            "long": "--verify-path"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the report and the exit status for the selected operation.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostics",
          "doc": "Read standard error for unmet prerequisites or a failed check.",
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
          "doc": "Read the report and the exit status for the selected operation."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read standard error for unmet prerequisites or a failed check."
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
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/docker/gtdbtk_resources.py"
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
                "input": "db_root"
              },
              {
                "input": "verify_path"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "parent",
            "label": "Audit the database under a parent",
            "doc": "Read the verified path from stdout after a successful audit. An absent database exits with a diagnostic.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "db_root"
              }
            ],
            "common": [
              {
                "input": "db_root"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the verified path from stdout after a successful audit. An absent database exits with a diagnostic.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "db_root"
                    },
                    "value": "reference-store"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-parent",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "db_root"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "verify_path"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/docker/gtdbtk_resources.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/resources/stdout",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/utility-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/docker/gtdbtk_resources.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/resources/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/utility-cases-01/result.json"
            ]
          },
          {
            "key": "exact",
            "label": "Audit a specific prepared directory",
            "doc": "Select the database itself, including its inventory. The example fixture demonstrates the diagnostic for an unprepared directory.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "verify_path"
              }
            ],
            "common": [
              {
                "input": "verify_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select the database itself, including its inventory. The example fixture demonstrates the diagnostic for an unprepared directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "verify_path"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "prepared"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-exact",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "verify_path"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/docker/gtdbtk_resources.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/resources/stdout",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/utility-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/docker/gtdbtk_resources.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/resources/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/utility-cases-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the report and the exit status for the selected operation.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/docker/gtdbtk_resources.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/resources/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/utility-cases-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read standard error for unmet prerequisites or a failed check.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/docker/gtdbtk_resources.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/resources/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/utility-cases-01/result.json"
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
      "id": "#prepare-reference",
      "class": "CommandLineTool",
      "label": "Prepare or reuse the fixed R232 database",
      "doc": "Install into a new r232 directory, validate the official archive and retain the verified cache. An existing r232 database must pass the full audit before it can be reused. Plan first and allow roughly 170 GiB for a new installation.",
      "baseCommand": [
        "taf-gtdbtk",
        "gtdbtk-download-r232-db"
      ],
      "inputs": [
        {
          "id": "db_root",
          "label": "Reference parent directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--db-root",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the parent containing the prepared r232 directory.\nValue: A path visible in the packaged container. Use . for its working directory, or a host-bound path for persistence.\nIf omitted: The native helper uses its current working directory.\nConditions: Installation requires an existing, physical, writable parent without group or world write permission. Planning only prints the path. Verification opens the existing database read-only.\nExample: reference-store",
          "taffish:cli": {
            "origin": "local",
            "long": "--db-root"
          }
        },
        {
          "id": "source_archive",
          "label": "Official R232 archive",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--source-archive",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Import the official compressed release from a local file.\nValue: The full gtdbtk_r232_data.tar.gz file, 60,806,405,195 bytes, with MD5 25a59e0352b1fd150c589f56559767d4.\nIf omitted: The helper reuses a verified cache or retrieves the fixed archive when a new installation is necessary.\nConditions: Bind the file read-only and use an existing writable installation parent. The complete official archive is needed for successful offline import.\nExample: gtdbtk_r232_data.tar.gz",
          "taffish:cli": {
            "origin": "local",
            "long": "--source-archive"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the report and the exit status for the selected operation.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostics",
          "doc": "Read standard error for unmet prerequisites or a failed check.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "prepared_database",
          "type": [
            "null",
            "Directory"
          ],
          "label": "Prepared R232 directory",
          "doc": "A successful install produces the physical r232 directory. CWL can collect r232 in its working directory or one immediate child. For an external mount, use the installed path printed on stdout. The retained private archive cache stays under the installation parent.",
          "outputBinding": {
            "glob": [
              "r232",
              "*/r232"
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
          "doc": "Read the report and the exit status for the selected operation."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read standard error for unmet prerequisites or a failed check."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "External installation directories and the private archive cache must be accessed at their persistent host paths."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/docker/gtdbtk_resources.py"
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
                "input": "db_root"
              },
              {
                "input": "source_archive"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "install",
            "label": "Install or reuse in a writable parent",
            "doc": "Create and bind reference-store before running. An existing verified installation is reused. Consult the printed path and exit status.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "db_root"
              }
            ],
            "common": [
              {
                "input": "db_root"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Create and bind reference-store before running. An existing verified installation is reused. Consult the printed path and exit status.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "db_root"
                    },
                    "value": "reference-store"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-install",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "db_root"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "source_archive"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/docker/gtdbtk_resources.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/resources/stdout",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/utility-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "prepared-database"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/docker/gtdbtk_resources.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/resources/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/utility-cases-01/result.json"
            ]
          },
          {
            "key": "import",
            "label": "Import the official local archive",
            "doc": "Bind the exact release archive and a writable, persistent parent. The offline fixture exercises the missing-parent diagnostic.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "db_root"
              },
              {
                "input": "source_archive"
              }
            ],
            "common": [
              {
                "input": "db_root"
              },
              {
                "input": "source_archive"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Bind the exact release archive and a writable, persistent parent. The offline fixture exercises the missing-parent diagnostic.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "db_root"
                    },
                    "value": "reference-store"
                  },
                  {
                    "ref": {
                      "input": "source_archive"
                    },
                    "value": {
                      "class": "File",
                      "location": "gtdbtk_r232_data.tar.gz"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-import",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "db_root"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "source_archive"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/docker/gtdbtk_resources.py",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/resources/stdout",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/utility-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "prepared-database"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/docker/gtdbtk_resources.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/resources/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/utility-cases-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the report and the exit status for the selected operation.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/docker/gtdbtk_resources.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/resources/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/utility-cases-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read standard error for unmet prerequisites or a failed check.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/docker/gtdbtk_resources.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/resources/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/utility-cases-01/result.json"
            ]
          },
          {
            "key": "prepared-database",
            "label": "Prepared R232 directory",
            "doc": "A successful install produces the physical r232 directory. CWL can collect r232 in its working directory or one immediate child. For an external mount, use the installed path printed on stdout. The retained private archive cache stays under the installation parent.",
            "kind": "directory",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/docker/gtdbtk_resources.py",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/command-help-01/resources/stdout",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/utility-cases-01/result.json"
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
      "id": "#check-package",
      "class": "CommandLineTool",
      "label": "Run a packaged self-check",
      "doc": "Select one maintained packaging probe. Read PASS and the selected name on stdout. The tiny and missing probes use disposable example files; a successful packaging check does not establish full R232 classification.",
      "baseCommand": [
        "taf-gtdbtk",
        "gtdbtk-smoke"
      ],
      "inputs": [
        {
          "id": "mode",
          "label": "Packaging check",
          "type": "string",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the check implemented by the packaged probe.\nValue: One positional word: identity, help, dependencies, tiny or missing.\nIf omitted: This program requires a mode argument.\nConditions: Each mode has its own scope. The missing mode checks expected failures. The tiny mode checks small program outputs.\nExample: identity"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the report and the exit status for the selected operation.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostics",
          "doc": "Read standard error for unmet prerequisites or a failed check.",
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
          "doc": "Read the report and the exit status for the selected operation."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read standard error for unmet prerequisites or a failed check."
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
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/docker/gtdbtk-smoke"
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
                "input": "mode"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "supported-check",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "mode"
                  },
                  "value": "identity"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "mode"
                  },
                  "value": "help"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "mode"
                  },
                  "value": "dependencies"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "mode"
                  },
                  "value": "tiny"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "mode"
                  },
                  "value": "missing"
                }
              ]
            },
            "doc": "Select one of the five packaged checks.",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/docker/gtdbtk-smoke",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/utility-cases-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "identity",
            "label": "Check the packaged version",
            "doc": "Check the GTDB-Tk version and the Python modules required by the package.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "mode"
              }
            ],
            "common": [
              {
                "input": "mode"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Check the GTDB-Tk version and the Python modules required by the package.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "identity"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-identity",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "mode"
                  },
                  "value": "identity"
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/docker/gtdbtk-smoke",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/utility-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/docker/gtdbtk-smoke",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/utility-cases-01/result.json"
            ]
          },
          {
            "key": "help",
            "label": "Check published help routes",
            "doc": "Read the expected command help and the fixed resource plan.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "mode"
              }
            ],
            "common": [
              {
                "input": "mode"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the expected command help and the fixed resource plan.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "help"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-help",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "mode"
                  },
                  "value": "help"
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/docker/gtdbtk-smoke",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/utility-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/docker/gtdbtk-smoke",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/utility-cases-01/result.json"
            ]
          },
          {
            "key": "dependencies",
            "label": "Check bundled dependency versions",
            "doc": "Run the package's own checks for the versions of its command dependencies.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "mode"
              }
            ],
            "common": [
              {
                "input": "mode"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Run the package's own checks for the versions of its command dependencies.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "dependencies"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-dependencies",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "mode"
                  },
                  "value": "dependencies"
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/docker/gtdbtk-smoke",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/utility-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/docker/gtdbtk-smoke",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/utility-cases-01/result.json"
            ]
          },
          {
            "key": "tiny",
            "label": "Check operations on tiny files",
            "doc": "Check tree labels, a small tree inference and a synthetic protein alignment inside a temporary directory.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "mode"
              }
            ],
            "common": [
              {
                "input": "mode"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Check tree labels, a small tree inference and a synthetic protein alignment inside a temporary directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "tiny"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-tiny",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "mode"
                  },
                  "value": "tiny"
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/docker/gtdbtk-smoke",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/utility-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/docker/gtdbtk-smoke",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/utility-cases-01/result.json"
            ]
          },
          {
            "key": "missing",
            "label": "Check diagnostics for missing data",
            "doc": "Check that missing reference data and an unprepared installation fail as expected.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "mode"
              }
            ],
            "common": [
              {
                "input": "mode"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Check that missing reference data and an unprepared installation fail as expected.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "missing"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-missing",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "mode"
                  },
                  "value": "missing"
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/docker/gtdbtk-smoke",
                  "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/utility-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/docker/gtdbtk-smoke",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/utility-cases-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the report and the exit status for the selected operation.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/docker/gtdbtk-smoke",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/utility-cases-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read standard error for unmet prerequisites or a failed check.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/source/package/docker/gtdbtk-smoke",
              "../../../../../../logs/bio/tools/gtdbtk/2.8.0-r1/rev-1/utility-cases-01/result.json"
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
    }
  ]
}
