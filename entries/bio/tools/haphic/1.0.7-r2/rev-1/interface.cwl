{
  "cwlVersion": "v1.2",
  "$namespaces": {
    "taffish": "https://taffish.com/ns/cwl#"
  },
  "taffish:profile": "help-v1-draft5",
  "taffish:revision": 1,
  "taffish:status": "ready",
  "taffish:baseLanguage": "en",
  "taffish:entryCoverage": "partial",
  "taffish:entryBasis": "HapHiC's dispatcher, scaffolding stages, reference ordering, contact plots, bundled HapHiC filters and callable utilities are described here. The companion forms cover group tables, GFA conversion and depth, FASTA/FASTQ summaries, interval reversal, telomere repeats, tour coordinates and PAF chains. The raw help and source identify experimental stage options and separately distributed research scripts under simulation. The allhic route invokes the separate bundled optimizer. The pipeline also describes correction, restriction motifs, removal of allelic links, and phased GFA inputs. Contact plots support selecting and reordering named scaffolds and reusing a matching saved matrix. Six HapHiC conversion scripts read AGP, 3D-DNA assembly or LACHESIS text and produce membership tables or oriented tours. The pipeline and cluster forms accept an additional ultra-long alignment BAM. The other 50 programs under simulation have release-specific help and source records outside these task forms. The R2 launcher has its own help, version and image digest. The shipped HapHiC parsers and command help used for these tasks were checked against this digest.",
  "taffish:app": {
    "repository": "https://github.com/taffish/haphic",
    "name": "haphic",
    "version": "1.0.7-r2",
    "command": "taf-haphic"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a HapHiC task",
      "doc": "HapHiC's dispatcher, scaffolding stages, reference ordering, contact plots, bundled HapHiC filters and callable utilities are described here. The companion forms cover group tables, GFA conversion and depth, FASTA/FASTQ summaries, interval reversal, telomere repeats, tour coordinates and PAF chains. The raw help and source identify experimental stage options and separately distributed research scripts under simulation. The allhic route invokes the separate bundled optimizer. The pipeline also describes correction, restriction motifs, removal of allelic links, and phased GFA inputs. Contact plots support selecting and reordering named scaffolds and reusing a matching saved matrix. Six HapHiC conversion scripts read AGP, 3D-DNA assembly or LACHESIS text and produce membership tables or oriented tours. The pipeline and cluster forms accept an additional ultra-long alignment BAM. The other 50 programs under simulation have release-specific help and source records outside these task forms. The R2 launcher has its own help, version and image digest. The shipped HapHiC parsers and command help used for these tasks were checked against this digest.",
      "baseCommand": [
        "taf-haphic",
        "haphic",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the printed report.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics",
          "doc": "Read standard error and the exit status.",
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
          "doc": "Read the printed report."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read captured diagnostics together with the process exit status."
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
            "Checked the pinned R2 launcher, native help or source attached to this form."
          ],
          "evidence": "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/source/package/src/main.taf"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#reference-order",
            "#mock-agp",
            "#check-dependencies",
            "#juice-guide",
            "#package-help",
            "#package-version",
            "#upstream-version",
            "#pipeline",
            "#cluster",
            "#reassign",
            "#quick-reassign",
            "#sort",
            "#quick-sort",
            "#build",
            "#plot",
            "#filter-rust",
            "#filter-python",
            "#combine-groups",
            "#cluster-table",
            "#rescue-table",
            "#count-n",
            "#length-filter",
            "#rename-gfa",
            "#depth-track",
            "#reverse-bed",
            "#telomeres",
            "#tour-table",
            "#chain-paf",
            "#agp-groups",
            "#agp-tour",
            "#assembly-groups",
            "#assembly-tour",
            "#ordering-tour",
            "#clusters-groups"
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
            "label": "Read the command menu",
            "doc": "Print the installed HapHiC command menu.",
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
                "doc": "Print the installed HapHiC command menu.",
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
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/menu/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the printed report.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/menu/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read captured diagnostics together with the process exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/menu/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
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
      "id": "#reference-order",
      "class": "CommandLineTool",
      "label": "Order and orient scaffolds against a reference",
      "doc": "Read an AGP layout and a PAF with query contigs against reference sequences. Write the reordered AGP to standard output. With a raw assembly FASTA, also reconstruct the scaffold sequences.",
      "baseCommand": [
        "taf-haphic",
        "haphic",
        "refsort"
      ],
      "inputs": [
        {
          "id": "agp",
          "label": "Scaffold layout",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read component, gap and strand information for each input scaffold.\nValue: An AGP file such as scaffolds.raw.agp, with query contig IDs matching the PAF.\nIf omitted: The first positional file is required.\nConditions: Keep component coordinates and orientations consistent with the assembly. Small single-contig groups below 10 Mb are appended after the anchored groups.\nExample: scaffolds.agp"
        },
        {
          "id": "paf",
          "label": "Contig-to-reference alignments",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use alignments to order and orient the assembled scaffolds.\nValue: PAF with the draft contig as query, reference sequence as target and mapping quality in column 12.\nIf omitted: The second positional file is required.\nConditions: The installed parser ignores MAPQ below 1 and query spans shorter than 5,000 bases. A successful run can preserve the input order when the alignments do not qualify.\nExample: asm_to_ref.paf"
        },
        {
          "id": "fasta",
          "label": "Raw assembly FASTA",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "prefix": "--fasta",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Reconstruct scaffold sequences in the AGP order.\nValue: A raw, uncorrected assembly FASTA with every AGP component ID.\nIf omitted: Only the reordered AGP and log are produced.\nConditions: The FASTA is read only when supplied. Each declared component and gap contributes to the output length.\nExample: asm.fa",
          "taffish:cli": {
            "origin": "local",
            "long": "--fasta"
          }
        },
        {
          "id": "max_width",
          "label": "FASTA line width",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--max_width"
          },
          "doc": "Purpose: Wrap each emitted scaffold sequence at this number of bases.\nValue: A positive integer number of bases per line.\nIf omitted: The native default is 60 bases.\nConditions: This setting applies when a FASTA is supplied.\nExample: 80",
          "taffish:cli": {
            "origin": "local",
            "long": "--max_width"
          }
        },
        {
          "id": "fout",
          "label": "Output FASTA name",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--fout",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Name the file containing the reconstructed scaffold sequences.\nValue: A relative output filename in the CWL working directory.\nIf omitted: With FASTA input the native default is scaffolds.refsort.fa.\nConditions: Use a simple .fa, .fasta or .fna filename for automatic collection by this form. The command writes this file only with a FASTA input.\nExample: sorted.fa",
          "taffish:cli": {
            "origin": "local",
            "long": "--fout"
          }
        },
        {
          "id": "ref_order",
          "label": "Reference sequence order",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--ref_order",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Order anchored scaffold groups by the specified target sequence IDs.\nValue: A comma-separated list of target names from the PAF, without spaces.\nIf omitted: The program sorts target sequence IDs.\nConditions: Groups without eligible alignments and other remaining groups are emitted afterward; inspect actual AGP row order.\nExample: chrB,chrA",
          "taffish:cli": {
            "origin": "local",
            "long": "--ref_order"
          }
        }
      ],
      "stdout": "scaffolds.refsort.agp",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the ordered AGP component and gap rows from this file.",
          "outputBinding": {
            "glob": "scaffolds.refsort.agp"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics",
          "doc": "Read standard error and the exit status.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "scaffold_sequences",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Scaffold FASTA",
          "doc": "FASTA from a run supplied with raw assembly sequences; collected for simple .fa, .fasta and .fna names.",
          "outputBinding": {
            "glob": [
              "*.fa",
              "*.fasta",
              "*.fna"
            ]
          }
        },
        {
          "id": "refsort_log",
          "type": "File",
          "label": "Ordering log",
          "doc": "Read parser and ordering messages from the refsort log.",
          "outputBinding": {
            "glob": "HapHiC_refsort.log"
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
          "doc": "Read the ordered AGP component and gap rows from this file."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read captured diagnostics together with the process exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "A custom FASTA name outside the three declared working-directory patterns needs a matching collection path."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Checked the pinned R2 launcher, native help or source attached to this form."
          ],
          "evidence": "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/refsort/stdout"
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
                "input": "agp"
              },
              {
                "input": "paf"
              },
              {
                "input": "fasta"
              },
              {
                "input": "max_width"
              },
              {
                "input": "fout"
              },
              {
                "input": "ref_order"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "layout",
            "label": "Emit the ordered AGP",
            "doc": "Read the AGP from captured stdout and inspect the stage log.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "agp"
              },
              {
                "input": "paf"
              }
            ],
            "common": [
              {
                "input": "agp"
              },
              {
                "input": "paf"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the AGP from captured stdout and inspect the stage log.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "agp"
                    },
                    "value": {
                      "class": "File",
                      "location": "scaffolds.agp"
                    }
                  },
                  {
                    "ref": {
                      "input": "paf"
                    },
                    "value": {
                      "class": "File",
                      "location": "asm_to_ref.paf"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-layout",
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
                            "input": "agp"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "paf"
                          }
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fasta"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/refsort/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_refsort.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/scaffold-cases-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/order-cases-02/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "log"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/refsort/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_refsort.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/scaffold-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/order-cases-02/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "sequences",
            "label": "Reconstruct FASTA from the layout",
            "doc": "Use raw sequences to reconstruct each component and gap. Collect the default FASTA, ordered AGP and log.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "agp"
              },
              {
                "input": "paf"
              },
              {
                "input": "fasta"
              }
            ],
            "common": [
              {
                "input": "agp"
              },
              {
                "input": "paf"
              },
              {
                "input": "fasta"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use raw sequences to reconstruct each component and gap. Collect the default FASTA, ordered AGP and log.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "agp"
                    },
                    "value": {
                      "class": "File",
                      "location": "scaffolds.agp"
                    }
                  },
                  {
                    "ref": {
                      "input": "paf"
                    },
                    "value": {
                      "class": "File",
                      "location": "asm_to_ref.paf"
                    }
                  },
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "asm.fa"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-sequences",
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
                            "input": "agp"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "paf"
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/refsort/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_refsort.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/scaffold-cases-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/order-cases-02/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "scaffolds",
              "log"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/refsort/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_refsort.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/scaffold-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/order-cases-02/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "explicit",
            "label": "Select the reference order and FASTA layout",
            "doc": "Place groups on chrB before those on chrA and write sorted.fa with 80 bases per line.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "agp"
              },
              {
                "input": "paf"
              },
              {
                "input": "fasta"
              },
              {
                "input": "ref_order"
              },
              {
                "input": "max_width"
              },
              {
                "input": "fout"
              }
            ],
            "common": [
              {
                "input": "agp"
              },
              {
                "input": "paf"
              },
              {
                "input": "fasta"
              },
              {
                "input": "ref_order"
              },
              {
                "input": "max_width"
              },
              {
                "input": "fout"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Place groups on chrB before those on chrA and write sorted.fa with 80 bases per line.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "agp"
                    },
                    "value": {
                      "class": "File",
                      "location": "groups.agp"
                    }
                  },
                  {
                    "ref": {
                      "input": "paf"
                    },
                    "value": {
                      "class": "File",
                      "location": "two-refs.paf"
                    }
                  },
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "raw.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "ref_order"
                    },
                    "value": "chrB,chrA"
                  },
                  {
                    "ref": {
                      "input": "max_width"
                    },
                    "value": 80
                  },
                  {
                    "ref": {
                      "input": "fout"
                    },
                    "value": "sorted.fa"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-explicit",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "agp"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "paf"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ref_order"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "max_width"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fout"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/refsort/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_refsort.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/scaffold-cases-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/order-cases-02/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "scaffolds",
              "log"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/refsort/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_refsort.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/scaffold-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/order-cases-02/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the ordered AGP component and gap rows from this file.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/refsort/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_refsort.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/scaffold-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/order-cases-02/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read captured diagnostics together with the process exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/refsort/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_refsort.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/scaffold-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/order-cases-02/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "scaffolds",
            "label": "Scaffold FASTA",
            "doc": "Read the reconstructed scaffold sequences when FASTA input is present.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/refsort/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_refsort.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/scaffold-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/order-cases-02/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "log",
            "label": "Ordering log",
            "doc": "Read stage messages and alignment evidence in HapHiC_refsort.log.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/refsort/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_refsort.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/scaffold-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/order-cases-02/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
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
      "id": "#mock-agp",
      "class": "CommandLineTool",
      "label": "Create a one-component AGP",
      "doc": "Emit one forward-oriented W row per input FASTA record, in input order, with the same object and component ID and the full sequence length.",
      "baseCommand": [
        "taf-haphic",
        "mock_agp_file.py"
      ],
      "inputs": [
        {
          "id": "fasta",
          "label": "Contig FASTA",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read names and sequence lengths.\nValue: A FASTA file with distinct identifiers.\nIf omitted: The positional FASTA is required.\nConditions: The first word of each FASTA header is the AGP object and component ID.\nExample: asm.fa"
        }
      ],
      "stdout": "mock.agp",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the AGP rows from captured stdout.",
          "outputBinding": {
            "glob": "mock.agp"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics",
          "doc": "Read standard error and the exit status.",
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
          "doc": "Read the AGP rows from captured stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read captured diagnostics together with the process exit status."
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
            "Checked the pinned R2 launcher, native help or source attached to this form."
          ],
          "evidence": "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/mock_agp_file.py"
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
                "input": "fasta"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "layout",
            "label": "Make an AGP for the contigs",
            "doc": "Read the generated one-row-per-contig AGP.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              }
            ],
            "common": [
              {
                "input": "fasta"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the generated one-row-per-contig AGP.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "asm.fa"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-layout",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "fasta"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/mock_agp_file.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/scaffold-cases-01/mock-agp/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/mock_agp_file.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/scaffold-cases-01/mock-agp/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the AGP rows from captured stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/mock_agp_file.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/scaffold-cases-01/mock-agp/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read captured diagnostics together with the process exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/mock_agp_file.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/scaffold-cases-01/mock-agp/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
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
      "id": "#check-dependencies",
      "class": "CommandLineTool",
      "label": "Check the HapHiC Python dependencies",
      "doc": "Inspect every reported package line. The dispatcher catches an import failure and can print Failed even when the command exits successfully.",
      "baseCommand": [
        "taf-haphic",
        "haphic",
        "check"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the printed report.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics",
          "doc": "Read standard error and the exit status.",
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
          "doc": "Read the printed report."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read captured diagnostics together with the process exit status."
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
            "Checked the pinned R2 launcher, native help or source attached to this form."
          ],
          "evidence": "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/source/package/src/main.taf"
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
            "label": "Check the HapHiC Python dependencies",
            "doc": "Inspect every reported package line. The dispatcher catches an import failure and can print Failed even when the command exits successfully.",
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
                "doc": "Inspect every reported package line. The dispatcher catches an import failure and can print Failed even when the command exits successfully.",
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
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/check/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the printed report.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/check/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read captured diagnostics together with the process exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/check/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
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
      "id": "#juice-guide",
      "class": "CommandLineTool",
      "label": "Read the Juicebox preparation guide",
      "doc": "Print the bundled instructions for visualization. Read the text; this command does not generate a .hic file or start a GUI.",
      "baseCommand": [
        "taf-haphic",
        "haphic",
        "juicer"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the printed report.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics",
          "doc": "Read standard error and the exit status.",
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
          "doc": "Read the printed report."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read captured diagnostics together with the process exit status."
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
            "Checked the pinned R2 launcher, native help or source attached to this form."
          ],
          "evidence": "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/source/package/src/main.taf"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "callable",
          "targets": []
        },
        "aliases": [
          "haphic juice",
          "haphic juicebox"
        ],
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
            "label": "Read the Juicebox preparation guide",
            "doc": "Print the bundled instructions for visualization. Read the text; this command does not generate a .hic file or start a GUI.",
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
                "doc": "Print the bundled instructions for visualization. Read the text; this command does not generate a .hic file or start a GUI.",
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
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/juice-guide/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the printed report.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/juice-guide/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read captured diagnostics together with the process exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/juice-guide/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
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
      "id": "#package-help",
      "class": "CommandLineTool",
      "label": "Read the TAFFISH package help",
      "doc": "Print the help embedded in this version of the TAFFISH launcher.",
      "baseCommand": [
        "taf-haphic",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the printed report.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics",
          "doc": "Read standard error and the exit status.",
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
          "doc": "Read the printed report."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read captured diagnostics together with the process exit status."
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
            "Checked the pinned R2 launcher, native help or source attached to this form."
          ],
          "evidence": "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/source/package/src/main.taf"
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
            "doc": "Print the help embedded in this version of the TAFFISH launcher.",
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
                "doc": "Print the help embedded in this version of the TAFFISH launcher.",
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
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/wrapper-01/help/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the printed report.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/wrapper-01/help/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read captured diagnostics together with the process exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/wrapper-01/help/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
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
      "label": "Read the package version",
      "doc": "Print the TAFFISH package version, including its release revision.",
      "baseCommand": [
        "taf-haphic",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the printed report.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics",
          "doc": "Read standard error and the exit status.",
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
          "doc": "Read the printed report."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read captured diagnostics together with the process exit status."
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
            "Checked the pinned R2 launcher, native help or source attached to this form."
          ],
          "evidence": "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/source/package/src/main.taf"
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
            "label": "Read the package version",
            "doc": "Print the TAFFISH package version, including its release revision.",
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
                "doc": "Print the TAFFISH package version, including its release revision.",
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
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/wrapper-01/version/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the printed report.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/wrapper-01/version/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read captured diagnostics together with the process exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/wrapper-01/version/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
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
      "label": "Read the HapHiC version",
      "doc": "Print the upstream version from the installed HapHiC dispatcher.",
      "baseCommand": [
        "taf-haphic",
        "haphic",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the printed report.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics",
          "doc": "Read standard error and the exit status.",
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
          "doc": "Read the printed report."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read captured diagnostics together with the process exit status."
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
            "Checked the pinned R2 launcher, native help or source attached to this form."
          ],
          "evidence": "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/source/package/src/main.taf"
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
            "label": "Read the HapHiC version",
            "doc": "Print the upstream version from the installed HapHiC dispatcher.",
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
                "doc": "Print the upstream version from the installed HapHiC dispatcher.",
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
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/version/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the printed report.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/version/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read captured diagnostics together with the process exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/version/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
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
      "id": "#pipeline",
      "class": "CommandLineTool",
      "label": "Scaffold a draft assembly with Hi-C contacts",
      "doc": "Run cluster, reassign, sort and build in sequence. Inspect the stage outputs before using the assembled sequence. Quick view omits ordinary clustering and rescue. A selected contiguous prefix stops after the last requested stage. Single-graph and phased-graph forms document the experimental hifiasm input. In quick view, combining separately mounted haplotype graphs and correction can fail when this version seeks corrected graphs below the original GFA directory.",
      "baseCommand": [
        "taf-haphic",
        "haphic",
        "pipeline"
      ],
      "inputs": [
        {
          "id": "fasta",
          "label": "Assembly FASTA",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the draft sequences and their contig names.\nValue: A FASTA with distinct contig identifiers.\nIf omitted: This positional argument is required.\nConditions: Start with the assembly matching the input contacts. If correction is enabled, this stage creates the corrected FASTA that later stages use. The input here is the original draft.\nExample: contacts.fa"
        },
        {
          "id": "alignments",
          "label": "Filtered Hi-C contacts",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read contacts between contigs for scaffolding.\nValue: A query-name-sorted or unsorted BAM with read pairs, a .pairs file or a block-gzipped .pairs.gz file. Use contig IDs from the draft FASTA.\nIf omitted: This positional argument is required.\nConditions: Coordinate-sorted BAM is rejected by this release during clustering.\nExample: contacts.pairs"
        },
        {
          "id": "nchrs",
          "label": "Expected chromosomes",
          "type": "int",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3
          },
          "doc": "Purpose: Guide selection of a clustering near the expected chromosome count.\nValue: An integer count of chromosomes.\nIf omitted: This positional argument is required.\nConditions: The positional count is required even for quick view, which skips MCL.\nExample: 2"
        },
        {
          "id": "outdir",
          "label": "Stage output directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--outdir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Place numbered stage directories below this directory.\nValue: A relative directory name in the job workspace.\nIf omitted: The stages use the current working directory.\nConditions: A single relative directory such as run is collected by this form.\nExample: run",
          "taffish:cli": {
            "origin": "local",
            "long": "--outdir"
          }
        },
        {
          "id": "steps",
          "label": "Stages to run",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--steps",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Stop after a contiguous prefix of the four stages.\nValue: Comma-separated stage numbers. Common selections are 1, 1,2, 1,2,3 or 1,2,3,4.\nIf omitted: All four stages run.\nConditions: The native reader takes a set. Reordering or repeating numbers gives the same selection; a missing first or intervening stage fails.\nExample: 1,2",
          "taffish:cli": {
            "origin": "local",
            "long": "--steps"
          }
        },
        {
          "id": "quick_view",
          "label": "Quick view",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--quick_view"
          },
          "doc": "Purpose: Build head/tail links and bypass conventional MCL clusters and rescue.\nValue: A switch without a following value.\nIf omitted: The command follows its normal clustering path.\nConditions: With the example FASTA and no GFA, all contigs go into one group.\nExample: Enable --quick_view.",
          "taffish:cli": {
            "origin": "local",
            "long": "--quick_view"
          }
        },
        {
          "id": "nx",
          "label": "Initial contig length cutoff",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--Nx"
          },
          "doc": "Purpose: Control which contigs participate in initial clustering by cumulative length.\nValue: An Nx percentage; 100 includes all contig lengths.\nIf omitted: The native setting is 80.\nConditions: Short contigs omitted from MCL can later be reassigned.\nExample: 100",
          "taffish:cli": {
            "origin": "local",
            "long": "--Nx"
          }
        },
        {
          "id": "min_group_len",
          "label": "Minimum group length",
          "type": [
            "null",
            "float"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--min_group_len"
          },
          "doc": "Purpose: Decide which groups remain eligible during reassignment.\nValue: A length in megabases.\nIf omitted: The native threshold is 5 Mb.\nConditions: The tiny test assembly uses 0 to retain both groups.\nExample: 0",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_group_len"
          }
        },
        {
          "id": "skip_allhic",
          "label": "Use only fast sorting",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--skip_allhic"
          },
          "doc": "Purpose: Skip the entire bundled ALLHiC optimization step.\nValue: A switch without a following value.\nIf omitted: The optimizer can follow fast sorting.\nConditions: Quick view already uses fast sorting.\nExample: Enable --skip_allhic.",
          "taffish:cli": {
            "origin": "local",
            "long": "--skip_allhic"
          }
        },
        {
          "id": "threads",
          "label": "BAM reader threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--threads"
          },
          "doc": "Purpose: Set parallel decompression for BAM input.\nValue: An integer count of reader threads.\nIf omitted: The native default is 8.\nConditions: This option targets BAM input; pairs input is read separately.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--threads"
          }
        },
        {
          "id": "processes",
          "label": "Sorting worker processes",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--processes"
          },
          "doc": "Purpose: Set the worker limit for group sorting.\nValue: An integer number of worker processes.\nIf omitted: The native limit is 8.\nConditions: Actual workers are limited by the number of group files.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--processes"
          }
        },
        {
          "id": "aln_format",
          "label": "Contact file format",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "auto",
                "bam",
                "pairs",
                "bgzipped_pairs"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--aln_format"
          },
          "doc": "Purpose: Choose the reader for the filtered contacts.\nValue: auto, bam, pairs or bgzipped_pairs.\nIf omitted: HapHiC infers the format from the path.\nConditions: Use bgzipped_pairs for a block-gzipped pairs file and a matching contig assembly.\nExample: bgzipped_pairs",
          "taffish:cli": {
            "origin": "local",
            "long": "--aln_format"
          }
        },
        {
          "id": "restriction_sites",
          "label": "Restriction motifs",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--RE",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the sequence sites counted to normalize contacts.\nValue: One DNA motif or a comma-separated string. N expands to A, C, G or T.\nIf omitted: HapHiC counts GATC.\nConditions: The final group table includes a pseudocount of one per contig. Use the sites for the input library.\nExample: GATC,CGNA",
          "taffish:cli": {
            "origin": "local",
            "long": "--RE"
          }
        },
        {
          "id": "correct_nrounds",
          "label": "Correction rounds",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--correct_nrounds"
          },
          "doc": "Purpose: Check misjoined contigs before scaffolding.\nValue: A positive number of rounds to request correction, or zero to disable it.\nIf omitted: Correction is disabled.\nConditions: With no breaks, corrected_asm.fa points to the staged input. For this case use cwltool --leave-tmpdir --copy-outputs. The tested quick-view combination with several separately located GFA inputs fails to locate corrected graphs at reassignment.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "long": "--correct_nrounds"
          }
        },
        {
          "id": "remove_allelic_links",
          "label": "Ploidy for allele-aware link filtering",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--remove_allelic_links"
          },
          "doc": "Purpose: Find putative allelic contig pairs and remove their links before ordinary clustering.\nValue: The release documents the assembly ploidy, at least 2 when enabling the filter. Zero disables it.\nIf omitted: HapHiC leaves this filter off.\nConditions: Quick view disables this filter. If filtering removes every flank link, this release fails during matrix construction. Check whether enough links remain to group your contigs.\nExample: 4",
          "taffish:cli": {
            "origin": "local",
            "long": "--remove_allelic_links"
          }
        },
        {
          "id": "gfa",
          "label": "One matching GFA",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 16,
            "prefix": "--gfa",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply read depth from one hifiasm graph for the assembly.\nValue: A plain GFA with an S row for each FASTA contig. In each S row HapHiC reads the fourth field as contig length and the fifth as integer depth.\nIf omitted: HapHiC uses the assembly and its Hi-C contacts without GFA information.\nConditions: Lengths must match the FASTA. One graph gives a single group in quick view. Use the phased-input form for separate haplotypes.\nExample: combined.gfa",
          "taffish:cli": {
            "origin": "local",
            "long": "--gfa"
          }
        },
        {
          "id": "gfa_paths",
          "label": "Paths to separate haplotype GFAs",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 17,
            "prefix": "--gfa",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Assign the contigs of each phased GFA to a distinct haplotype.\nValue: One comma-separated string of at least two absolute paths readable by the container, one plain GFA per haplotype.\nIf omitted: The multi-graph task requires this list. Other tasks can omit it.\nConditions: Stage or mount the named files at those exact paths. Blanks inside a path are supported by this quoted text binding. A comma always divides paths. The FASTA IDs and lengths must match. Use the single-file form to stage one GFA automatically.\nExample: /graphs/hap A.gfa,/graphs/hapB.gfa",
          "taffish:cli": {
            "origin": "local",
            "long": "--gfa"
          }
        },
        {
          "id": "phasing_weight",
          "label": "Weight of phased GFA information",
          "type": [
            "null",
            "float"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "--phasing_weight"
          },
          "doc": "Purpose: Reduce links between contigs assigned to different haplotypes during ordinary clustering.\nValue: A weight from 0 to 1 in the documented range. Zero preserves these links, 0.5 halves them and 1 removes them.\nIf omitted: The native weight is 1.\nConditions: This setting acts on the links from multiple matched GFAs. Quick view groups directly by GFA membership.\nExample: 0.5",
          "taffish:cli": {
            "origin": "local",
            "long": "--phasing_weight"
          }
        },
        {
          "id": "ul",
          "label": "Additional ultra-long read alignments",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 19,
            "prefix": "--ul",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use long reads spanning pairs of draft contigs as additional evidence for their links.\nValue: A BAM aligned to the same contig IDs as the draft. Keep each primary alignment before its supplementary records with the same read name.\nIf omitted: HapHiC uses the Hi-C contacts alone.\nConditions: The Hi-C alignments remain required. Positive correction rounds disable this input with a warning. In ordinary clustering a qualifying link doubles an existing contact weight. Reads below the support threshold do not change it.\nExample: ul-2.bam",
          "taffish:cli": {
            "origin": "local",
            "long": "--ul"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read captured standard output together with the stage log and the named files.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics",
          "doc": "Read standard error and the exit status.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "cluster_artifacts",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Clustering intermediates",
          "doc": "Clustering intermediates from the stages actually run. The generated shell script is a separate visualization recipe.",
          "outputBinding": {
            "glob": [
              "01.cluster/*.pkl",
              "*/01.cluster/*.pkl",
              "01.cluster/*.clm",
              "*/01.cluster/*.clm",
              "01.cluster/*.bed",
              "*/01.cluster/*.bed",
              "01.cluster/inflation_*/*.clusters.txt",
              "*/01.cluster/inflation_*/*.clusters.txt"
            ]
          }
        },
        {
          "id": "group_tables",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Reassigned groups",
          "doc": "Reassigned groups from the stages actually run. The generated shell script is a separate visualization recipe.",
          "outputBinding": {
            "glob": [
              "02.reassign/final_groups/*.txt",
              "*/02.reassign/final_groups/*.txt"
            ]
          }
        },
        {
          "id": "tours",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Ordered groups",
          "doc": "Ordered groups from the stages actually run. The generated shell script is a separate visualization recipe.",
          "outputBinding": {
            "glob": [
              "03.sort/final_tours/*.tour",
              "*/03.sort/final_tours/*.tour"
            ]
          }
        },
        {
          "id": "assembly_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Scaffold FASTA, layouts and visualization script",
          "doc": "Scaffold FASTA, layouts and visualization script from the stages actually run. The generated shell script is a separate visualization recipe.",
          "outputBinding": {
            "glob": [
              "04.build/*.fa",
              "*/04.build/*.fa",
              "04.build/*.agp",
              "*/04.build/*.agp",
              "04.build/juicebox.sh",
              "*/04.build/juicebox.sh"
            ]
          }
        },
        {
          "id": "step_logs",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Stage logs",
          "doc": "Stage logs from the stages actually run. The generated shell script is a separate visualization recipe.",
          "outputBinding": {
            "glob": [
              "01.cluster/HapHiC_*.log",
              "*/01.cluster/HapHiC_*.log",
              "02.reassign/HapHiC_*.log",
              "*/02.reassign/HapHiC_*.log",
              "03.sort/HapHiC_*.log",
              "*/03.sort/HapHiC_*.log",
              "04.build/HapHiC_*.log",
              "*/04.build/HapHiC_*.log"
            ]
          }
        },
        {
          "id": "corrected_assembly",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Corrected assembly and contig list",
          "doc": "After correction, collect corrected_asm.fa and corrected_ctgs.txt. An empty list accompanies the original sequence when no breaks were found. Use cwltool --leave-tmpdir --copy-outputs in that case.",
          "outputBinding": {
            "glob": [
              "01.cluster/corrected_asm.fa",
              "*/01.cluster/corrected_asm.fa",
              "01.cluster/corrected_ctgs.txt",
              "*/01.cluster/corrected_ctgs.txt"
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
          "doc": "Read captured standard output together with the stage log and the named files."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read captured diagnostics together with the process exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Other native options: --normalize_by_nlinks, --correct_resolution, --median_cov_ratio, --region_len_ratio, --min_region_cutoff, --RE_site_cutoff, --density_lower, --density_upper, --read_depth_upper, --topN, --rank_sum_hard_cutoff, --rank_sum_upper, --concordance_ratio_cutoff, --nwindows, --remove_concentrated_links, --max_read_pairs, --min_read_pairs, --min_ul_mapq, --min_ul_alignment_length, --max_distance_to_end, --max_overlap_ratio, --max_gap_len, --min_ul_support, --bin_size, --flank, --expansion, --min_inflation, --max_inflation, --inflation_step, --max_iter, --pruning, --skip_clustering, --max_ctg_len, --min_RE_sites, --min_links, --min_link_density, --min_density_ratio, --ambiguous_cutoff, --reassign_nrounds, --no_additional_rescue, --skip_fast_sort, --flanking_region, --density_cal_method, --confidence_cutoff, --skipGA, --mutprob, --ngen, --npop, --seed, --Ns, --max_width, --sort_by_input, --keep_letter_case, --prefix, --dense_matrix, --verbose. See this release's pipeline help."
        ],
        "missingOutputs": [
          "Selected stage files and stage logs are collected from the working directory or one named child. Inflation statistics, additional diagnostics and deeper custom output paths are outside these ports."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Checked the pinned R2 launcher, native help or source attached to this form."
          ],
          "evidence": "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/pipeline/stdout"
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
                "input": "fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "nchrs"
              },
              {
                "input": "outdir"
              },
              {
                "input": "steps"
              },
              {
                "input": "quick_view"
              },
              {
                "input": "nx"
              },
              {
                "input": "min_group_len"
              },
              {
                "input": "skip_allhic"
              },
              {
                "input": "threads"
              },
              {
                "input": "processes"
              },
              {
                "input": "aln_format"
              },
              {
                "input": "restriction_sites"
              },
              {
                "input": "correct_nrounds"
              },
              {
                "input": "remove_allelic_links"
              },
              {
                "input": "gfa"
              },
              {
                "input": "gfa_paths"
              },
              {
                "input": "phasing_weight"
              },
              {
                "input": "ul"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "one-gfa-representation",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "gfa"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "gfa_paths"
                    }
                  }
                ]
              }
            },
            "doc": "Select the staged single GFA or the path list. Both fields bind the same native --gfa option.",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/pipeline/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/README.md",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_pipeline.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/pipeline-modes-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/gfa-binding-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "full-pairs",
            "label": "Build four stages from pairs",
            "doc": "Keep short groups from this synthetic assembly, order them by fast sorting, and collect two scaffold sequences. Omit steps or use the standard four-stage spelling.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "nchrs"
              },
              {
                "input": "outdir"
              },
              {
                "input": "nx"
              },
              {
                "input": "min_group_len"
              },
              {
                "input": "skip_allhic"
              },
              {
                "input": "threads"
              },
              {
                "input": "processes"
              },
              {
                "input": "steps"
              },
              {
                "input": "quick_view"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "nchrs"
              },
              {
                "input": "outdir"
              },
              {
                "input": "nx"
              },
              {
                "input": "min_group_len"
              },
              {
                "input": "skip_allhic"
              },
              {
                "input": "threads"
              },
              {
                "input": "processes"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Keep short groups from this synthetic assembly, order them by fast sorting, and collect two scaffold sequences. Omit steps or use the standard four-stage spelling.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.pairs"
                    }
                  },
                  {
                    "ref": {
                      "input": "nchrs"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "run"
                  },
                  {
                    "ref": {
                      "input": "nx"
                    },
                    "value": 100
                  },
                  {
                    "ref": {
                      "input": "min_group_len"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "skip_allhic"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "processes"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-full-pairs",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignments"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "nchrs"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "quick_view"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "steps"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "steps"
                          },
                          "value": "1,2,3,4"
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/pipeline/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_pipeline.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "cluster_artifacts",
              "group_tables",
              "tours",
              "assembly_files",
              "step_logs"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/pipeline/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_pipeline.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "full-bam",
            "label": "Build four stages from BAM",
            "doc": "Use name-sorted BAM and explicitly request all four stages.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "nchrs"
              },
              {
                "input": "outdir"
              },
              {
                "input": "nx"
              },
              {
                "input": "min_group_len"
              },
              {
                "input": "skip_allhic"
              },
              {
                "input": "threads"
              },
              {
                "input": "processes"
              },
              {
                "input": "steps"
              },
              {
                "input": "quick_view"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "nchrs"
              },
              {
                "input": "outdir"
              },
              {
                "input": "nx"
              },
              {
                "input": "min_group_len"
              },
              {
                "input": "skip_allhic"
              },
              {
                "input": "threads"
              },
              {
                "input": "processes"
              },
              {
                "input": "steps"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use name-sorted BAM and explicitly request all four stages.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "nchrs"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "run"
                  },
                  {
                    "ref": {
                      "input": "nx"
                    },
                    "value": 100
                  },
                  {
                    "ref": {
                      "input": "min_group_len"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "skip_allhic"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "processes"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "steps"
                    },
                    "value": "1,2,3,4"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-full-bam",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignments"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "nchrs"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "quick_view"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "steps"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "steps"
                          },
                          "value": "1,2,3,4"
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/pipeline/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_pipeline.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "cluster_artifacts",
              "group_tables",
              "tours",
              "assembly_files",
              "step_logs"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/pipeline/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_pipeline.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "stop-one",
            "label": "Stop after stage 1",
            "doc": "Collect the first 1 stage(s) and their logs.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "nchrs"
              },
              {
                "input": "outdir"
              },
              {
                "input": "nx"
              },
              {
                "input": "min_group_len"
              },
              {
                "input": "skip_allhic"
              },
              {
                "input": "threads"
              },
              {
                "input": "processes"
              },
              {
                "input": "steps"
              },
              {
                "input": "quick_view"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "nchrs"
              },
              {
                "input": "outdir"
              },
              {
                "input": "nx"
              },
              {
                "input": "min_group_len"
              },
              {
                "input": "skip_allhic"
              },
              {
                "input": "threads"
              },
              {
                "input": "processes"
              },
              {
                "input": "steps"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Collect the first 1 stage(s) and their logs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.pairs"
                    }
                  },
                  {
                    "ref": {
                      "input": "nchrs"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "run"
                  },
                  {
                    "ref": {
                      "input": "nx"
                    },
                    "value": 100
                  },
                  {
                    "ref": {
                      "input": "min_group_len"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "skip_allhic"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "processes"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "steps"
                    },
                    "value": "1"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-stop-one",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignments"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "nchrs"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "quick_view"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "steps"
                      },
                      "value": "1"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/pipeline/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_pipeline.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "cluster_artifacts",
              "step_logs"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/pipeline/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_pipeline.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "stop-two",
            "label": "Stop after stage 2",
            "doc": "Collect the first 2 stage(s) and their logs.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "nchrs"
              },
              {
                "input": "outdir"
              },
              {
                "input": "nx"
              },
              {
                "input": "min_group_len"
              },
              {
                "input": "skip_allhic"
              },
              {
                "input": "threads"
              },
              {
                "input": "processes"
              },
              {
                "input": "steps"
              },
              {
                "input": "quick_view"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "nchrs"
              },
              {
                "input": "outdir"
              },
              {
                "input": "nx"
              },
              {
                "input": "min_group_len"
              },
              {
                "input": "skip_allhic"
              },
              {
                "input": "threads"
              },
              {
                "input": "processes"
              },
              {
                "input": "steps"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Collect the first 2 stage(s) and their logs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.pairs"
                    }
                  },
                  {
                    "ref": {
                      "input": "nchrs"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "run"
                  },
                  {
                    "ref": {
                      "input": "nx"
                    },
                    "value": 100
                  },
                  {
                    "ref": {
                      "input": "min_group_len"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "skip_allhic"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "processes"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "steps"
                    },
                    "value": "1,2"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-stop-two",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignments"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "nchrs"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "quick_view"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "steps"
                      },
                      "value": "1,2"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/pipeline/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_pipeline.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "cluster_artifacts",
              "group_tables",
              "step_logs"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/pipeline/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_pipeline.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "stop-three",
            "label": "Stop after stage 3",
            "doc": "Collect the first 3 stage(s) and their logs.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "nchrs"
              },
              {
                "input": "outdir"
              },
              {
                "input": "nx"
              },
              {
                "input": "min_group_len"
              },
              {
                "input": "skip_allhic"
              },
              {
                "input": "threads"
              },
              {
                "input": "processes"
              },
              {
                "input": "steps"
              },
              {
                "input": "quick_view"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "nchrs"
              },
              {
                "input": "outdir"
              },
              {
                "input": "nx"
              },
              {
                "input": "min_group_len"
              },
              {
                "input": "skip_allhic"
              },
              {
                "input": "threads"
              },
              {
                "input": "processes"
              },
              {
                "input": "steps"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Collect the first 3 stage(s) and their logs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.pairs"
                    }
                  },
                  {
                    "ref": {
                      "input": "nchrs"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "run"
                  },
                  {
                    "ref": {
                      "input": "nx"
                    },
                    "value": 100
                  },
                  {
                    "ref": {
                      "input": "min_group_len"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "skip_allhic"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "processes"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "steps"
                    },
                    "value": "1,2,3"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-stop-three",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignments"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "nchrs"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "quick_view"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "steps"
                      },
                      "value": "1,2,3"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/pipeline/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_pipeline.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "cluster_artifacts",
              "group_tables",
              "tours",
              "step_logs"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/pipeline/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_pipeline.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "selected",
            "label": "Choose a native stage selection",
            "doc": "Supply a set of stages beginning at 1 without gaps. The example 2,1,2 runs clustering followed by reassignment. Inspect the files from the stages actually selected.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "nchrs"
              },
              {
                "input": "outdir"
              },
              {
                "input": "nx"
              },
              {
                "input": "min_group_len"
              },
              {
                "input": "skip_allhic"
              },
              {
                "input": "threads"
              },
              {
                "input": "processes"
              },
              {
                "input": "steps"
              },
              {
                "input": "quick_view"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "nchrs"
              },
              {
                "input": "outdir"
              },
              {
                "input": "nx"
              },
              {
                "input": "min_group_len"
              },
              {
                "input": "skip_allhic"
              },
              {
                "input": "threads"
              },
              {
                "input": "processes"
              },
              {
                "input": "steps"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a set of stages beginning at 1 without gaps. The example 2,1,2 runs clustering followed by reassignment. Inspect the files from the stages actually selected.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.pairs"
                    }
                  },
                  {
                    "ref": {
                      "input": "nchrs"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "run"
                  },
                  {
                    "ref": {
                      "input": "nx"
                    },
                    "value": 100
                  },
                  {
                    "ref": {
                      "input": "min_group_len"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "skip_allhic"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "processes"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "steps"
                    },
                    "value": "2,1,2"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-selected",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignments"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "nchrs"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "quick_view"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "steps"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/pipeline/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_pipeline.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "cluster_artifacts",
              "group_tables",
              "tours",
              "assembly_files",
              "step_logs"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/pipeline/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_pipeline.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "quick",
            "label": "View the draft as one group",
            "doc": "Use compressed pairs without a GFA. Fast sorting and building produce a single scaffold for these 12 contigs.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "nchrs"
              },
              {
                "input": "outdir"
              },
              {
                "input": "quick_view"
              },
              {
                "input": "threads"
              },
              {
                "input": "processes"
              },
              {
                "input": "steps"
              },
              {
                "input": "nx"
              },
              {
                "input": "min_group_len"
              },
              {
                "input": "skip_allhic"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "nchrs"
              },
              {
                "input": "outdir"
              },
              {
                "input": "quick_view"
              },
              {
                "input": "threads"
              },
              {
                "input": "processes"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use compressed pairs without a GFA. Fast sorting and building produce a single scaffold for these 12 contigs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.pairs.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "nchrs"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "run"
                  },
                  {
                    "ref": {
                      "input": "quick_view"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "processes"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-quick",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignments"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "nchrs"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "quick_view"
                      },
                      "value": true
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "steps"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "steps"
                          },
                          "value": "1,2,3,4"
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/pipeline/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_pipeline.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "cluster_artifacts",
              "group_tables",
              "tours",
              "assembly_files",
              "step_logs"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/pipeline/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_pipeline.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "restriction-sites",
            "label": "Scaffold using the library's restriction motifs",
            "doc": "Use the motifs appropriate to a library. The example combines GATC with a degenerate motif and checks the per-contig counts in the group tables.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "nchrs"
              },
              {
                "input": "outdir"
              },
              {
                "input": "nx"
              },
              {
                "input": "min_group_len"
              },
              {
                "input": "skip_allhic"
              },
              {
                "input": "threads"
              },
              {
                "input": "processes"
              },
              {
                "input": "aln_format"
              },
              {
                "input": "restriction_sites"
              },
              {
                "input": "steps"
              },
              {
                "input": "quick_view"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "nchrs"
              },
              {
                "input": "outdir"
              },
              {
                "input": "nx"
              },
              {
                "input": "min_group_len"
              },
              {
                "input": "skip_allhic"
              },
              {
                "input": "threads"
              },
              {
                "input": "processes"
              },
              {
                "input": "aln_format"
              },
              {
                "input": "restriction_sites"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the motifs appropriate to a library. The example combines GATC with a degenerate motif and checks the per-contig counts in the group tables.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.pairs"
                    }
                  },
                  {
                    "ref": {
                      "input": "nchrs"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "run"
                  },
                  {
                    "ref": {
                      "input": "nx"
                    },
                    "value": 100
                  },
                  {
                    "ref": {
                      "input": "min_group_len"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "skip_allhic"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "processes"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "aln_format"
                    },
                    "value": "pairs"
                  },
                  {
                    "ref": {
                      "input": "restriction_sites"
                    },
                    "value": "GATC,CGNA"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-restriction-sites",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignments"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "nchrs"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "quick_view"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "steps"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "steps"
                          },
                          "value": "1,2,3,4"
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "restriction_sites"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/pipeline/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/README.md",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_pipeline.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/pipeline-modes-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/gfa-binding-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "cluster_artifacts",
              "group_tables",
              "tours",
              "assembly_files",
              "step_logs"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/pipeline/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/README.md",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_pipeline.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/pipeline-modes-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/gfa-binding-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "correct",
            "label": "Check contigs for breaks and scaffold the result",
            "doc": "Request two correction rounds, then inspect the corrected contig list and both scaffold layouts. With no breaks, copy the returned FASTA before removing staged files.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "nchrs"
              },
              {
                "input": "outdir"
              },
              {
                "input": "nx"
              },
              {
                "input": "min_group_len"
              },
              {
                "input": "skip_allhic"
              },
              {
                "input": "threads"
              },
              {
                "input": "processes"
              },
              {
                "input": "aln_format"
              },
              {
                "input": "correct_nrounds"
              },
              {
                "input": "steps"
              },
              {
                "input": "quick_view"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "nchrs"
              },
              {
                "input": "outdir"
              },
              {
                "input": "nx"
              },
              {
                "input": "min_group_len"
              },
              {
                "input": "skip_allhic"
              },
              {
                "input": "threads"
              },
              {
                "input": "processes"
              },
              {
                "input": "aln_format"
              },
              {
                "input": "correct_nrounds"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Request two correction rounds, then inspect the corrected contig list and both scaffold layouts. With no breaks, copy the returned FASTA before removing staged files.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "nchrs"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "run"
                  },
                  {
                    "ref": {
                      "input": "nx"
                    },
                    "value": 100
                  },
                  {
                    "ref": {
                      "input": "min_group_len"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "skip_allhic"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "processes"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "aln_format"
                    },
                    "value": "bam"
                  },
                  {
                    "ref": {
                      "input": "correct_nrounds"
                    },
                    "value": 2
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-correct",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignments"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "nchrs"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "quick_view"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "steps"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "steps"
                          },
                          "value": "1,2,3,4"
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "correct_nrounds"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "correct_nrounds"
                          },
                          "value": 0
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/pipeline/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/README.md",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_pipeline.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/pipeline-modes-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/gfa-binding-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "cluster_artifacts",
              "group_tables",
              "tours",
              "assembly_files",
              "step_logs",
              "corrected_assembly"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/pipeline/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/README.md",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_pipeline.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/pipeline-modes-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/gfa-binding-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "quick-correct",
            "label": "Check contigs for breaks before a quick view",
            "doc": "Run correction on the original contigs, then use the quick workflow. In the verified no-break example all twelve contigs appear in one scaffold.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "nchrs"
              },
              {
                "input": "outdir"
              },
              {
                "input": "quick_view"
              },
              {
                "input": "threads"
              },
              {
                "input": "processes"
              },
              {
                "input": "correct_nrounds"
              },
              {
                "input": "steps"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "nchrs"
              },
              {
                "input": "outdir"
              },
              {
                "input": "quick_view"
              },
              {
                "input": "threads"
              },
              {
                "input": "processes"
              },
              {
                "input": "correct_nrounds"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Run correction on the original contigs, then use the quick workflow. In the verified no-break example all twelve contigs appear in one scaffold.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.pairs"
                    }
                  },
                  {
                    "ref": {
                      "input": "nchrs"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "run"
                  },
                  {
                    "ref": {
                      "input": "quick_view"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "processes"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "correct_nrounds"
                    },
                    "value": 2
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-quick-correct",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignments"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "nchrs"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "quick_view"
                      },
                      "value": true
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "steps"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "steps"
                          },
                          "value": "1,2,3,4"
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "correct_nrounds"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "correct_nrounds"
                          },
                          "value": 0
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/pipeline/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/README.md",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_pipeline.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/pipeline-modes-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/gfa-binding-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "cluster_artifacts",
              "group_tables",
              "tours",
              "assembly_files",
              "step_logs",
              "corrected_assembly"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/pipeline/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/README.md",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_pipeline.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/pipeline-modes-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/gfa-binding-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "allelic",
            "label": "Filter allelic links before scaffolding",
            "doc": "Use the assembly ploidy to filter links before ordinary clustering. In this example one contig-pair link is removed, two groups remain, and two unplaced contigs are returned as individual sequences. Inspect the group table and final FASTA together.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "nchrs"
              },
              {
                "input": "outdir"
              },
              {
                "input": "nx"
              },
              {
                "input": "min_group_len"
              },
              {
                "input": "skip_allhic"
              },
              {
                "input": "threads"
              },
              {
                "input": "processes"
              },
              {
                "input": "remove_allelic_links"
              },
              {
                "input": "steps"
              },
              {
                "input": "quick_view"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "nchrs"
              },
              {
                "input": "outdir"
              },
              {
                "input": "nx"
              },
              {
                "input": "min_group_len"
              },
              {
                "input": "skip_allhic"
              },
              {
                "input": "threads"
              },
              {
                "input": "processes"
              },
              {
                "input": "remove_allelic_links"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the assembly ploidy to filter links before ordinary clustering. In this example one contig-pair link is removed, two groups remain, and two unplaced contigs are returned as individual sequences. Inspect the group table and final FASTA together.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "partial-allelic.pairs"
                    }
                  },
                  {
                    "ref": {
                      "input": "nchrs"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "run"
                  },
                  {
                    "ref": {
                      "input": "nx"
                    },
                    "value": 100
                  },
                  {
                    "ref": {
                      "input": "min_group_len"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "skip_allhic"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "processes"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "remove_allelic_links"
                    },
                    "value": 4
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-allelic",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignments"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "nchrs"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "quick_view"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "steps"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "steps"
                          },
                          "value": "1,2,3,4"
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "remove_allelic_links"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "remove_allelic_links"
                          },
                          "value": 0
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/pipeline/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/README.md",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_pipeline.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/pipeline-modes-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/gfa-binding-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "cluster_artifacts",
              "group_tables",
              "tours",
              "assembly_files",
              "step_logs"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/pipeline/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/README.md",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_pipeline.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/pipeline-modes-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/gfa-binding-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "graph-depth",
            "label": "Scaffold with read depth from a single GFA",
            "doc": "Stage one GFA matching the FASTA to supply contig read depths. The example uses block-gzipped pairs.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "nchrs"
              },
              {
                "input": "outdir"
              },
              {
                "input": "nx"
              },
              {
                "input": "min_group_len"
              },
              {
                "input": "skip_allhic"
              },
              {
                "input": "threads"
              },
              {
                "input": "processes"
              },
              {
                "input": "aln_format"
              },
              {
                "input": "gfa"
              },
              {
                "input": "steps"
              },
              {
                "input": "quick_view"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "nchrs"
              },
              {
                "input": "outdir"
              },
              {
                "input": "nx"
              },
              {
                "input": "min_group_len"
              },
              {
                "input": "skip_allhic"
              },
              {
                "input": "threads"
              },
              {
                "input": "processes"
              },
              {
                "input": "aln_format"
              },
              {
                "input": "gfa"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Stage one GFA matching the FASTA to supply contig read depths. The example uses block-gzipped pairs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.pairs.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "nchrs"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "run"
                  },
                  {
                    "ref": {
                      "input": "nx"
                    },
                    "value": 100
                  },
                  {
                    "ref": {
                      "input": "min_group_len"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "skip_allhic"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "processes"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "aln_format"
                    },
                    "value": "bgzipped_pairs"
                  },
                  {
                    "ref": {
                      "input": "gfa"
                    },
                    "value": {
                      "class": "File",
                      "location": "combined.gfa"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-graph-depth",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignments"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "nchrs"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "quick_view"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "steps"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "steps"
                          },
                          "value": "1,2,3,4"
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "gfa"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/pipeline/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/README.md",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_pipeline.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/pipeline-modes-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/gfa-binding-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "cluster_artifacts",
              "group_tables",
              "tours",
              "assembly_files",
              "step_logs"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/pipeline/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/README.md",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_pipeline.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/pipeline-modes-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/gfa-binding-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "quick-graph",
            "label": "Build one quick-view scaffold with a single graph",
            "doc": "A single GFA provides read depth and keeps all contigs in a single quick-view group on this dataset.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "nchrs"
              },
              {
                "input": "outdir"
              },
              {
                "input": "quick_view"
              },
              {
                "input": "threads"
              },
              {
                "input": "processes"
              },
              {
                "input": "gfa"
              },
              {
                "input": "steps"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "nchrs"
              },
              {
                "input": "outdir"
              },
              {
                "input": "quick_view"
              },
              {
                "input": "threads"
              },
              {
                "input": "processes"
              },
              {
                "input": "gfa"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "A single GFA provides read depth and keeps all contigs in a single quick-view group on this dataset.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.pairs.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "nchrs"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "run"
                  },
                  {
                    "ref": {
                      "input": "quick_view"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "processes"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "gfa"
                    },
                    "value": {
                      "class": "File",
                      "location": "combined.gfa"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-quick-graph",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignments"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "nchrs"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "quick_view"
                      },
                      "value": true
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "steps"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "steps"
                          },
                          "value": "1,2,3,4"
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "gfa"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/pipeline/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/README.md",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_pipeline.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/pipeline-modes-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/gfa-binding-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "cluster_artifacts",
              "group_tables",
              "tours",
              "assembly_files",
              "step_logs"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/pipeline/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/README.md",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_pipeline.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/pipeline-modes-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/gfa-binding-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "quick-phased",
            "label": "Build one quick-view group per haplotype GFA",
            "doc": "Make the two graphs readable at the supplied paths. HapHiC groups contigs according to their source graph; graph order determines the group numbers.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "nchrs"
              },
              {
                "input": "outdir"
              },
              {
                "input": "quick_view"
              },
              {
                "input": "threads"
              },
              {
                "input": "processes"
              },
              {
                "input": "gfa_paths"
              },
              {
                "input": "steps"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "nchrs"
              },
              {
                "input": "outdir"
              },
              {
                "input": "quick_view"
              },
              {
                "input": "threads"
              },
              {
                "input": "processes"
              },
              {
                "input": "gfa_paths"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Make the two graphs readable at the supplied paths. HapHiC groups contigs according to their source graph; graph order determines the group numbers.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.pairs.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "nchrs"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "run"
                  },
                  {
                    "ref": {
                      "input": "quick_view"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "processes"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "gfa_paths"
                    },
                    "value": "/graphs/hap A.gfa,/graphs/hapB.gfa"
                  }
                ]
              },
              {
                "key": "reversed",
                "doc": "Reverse the inputs and use plain pairs. The contigs formerly in group 2 are now in group 1.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.pairs"
                    }
                  },
                  {
                    "ref": {
                      "input": "nchrs"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "run"
                  },
                  {
                    "ref": {
                      "input": "quick_view"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "processes"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "gfa_paths"
                    },
                    "value": "/graphs/hapB.gfa,/graphs/hap A.gfa"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-quick-phased",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignments"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "nchrs"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "quick_view"
                      },
                      "value": true
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "steps"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "steps"
                          },
                          "value": "1,2,3,4"
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "gfa_paths"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/pipeline/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/README.md",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_pipeline.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/pipeline-modes-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/gfa-binding-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "cluster_artifacts",
              "group_tables",
              "tours",
              "assembly_files",
              "step_logs"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/pipeline/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/README.md",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_pipeline.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/pipeline-modes-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/gfa-binding-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "phase-weights",
            "label": "Adjust cross-haplotype contacts during clustering",
            "doc": "Stop at clustering and inspect full_links.pkl under 01.cluster. This example halves every contact weight between the two sets of contigs.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "nchrs"
              },
              {
                "input": "outdir"
              },
              {
                "input": "steps"
              },
              {
                "input": "nx"
              },
              {
                "input": "threads"
              },
              {
                "input": "processes"
              },
              {
                "input": "gfa_paths"
              },
              {
                "input": "phasing_weight"
              },
              {
                "input": "quick_view"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "nchrs"
              },
              {
                "input": "outdir"
              },
              {
                "input": "steps"
              },
              {
                "input": "nx"
              },
              {
                "input": "threads"
              },
              {
                "input": "processes"
              },
              {
                "input": "gfa_paths"
              },
              {
                "input": "phasing_weight"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Stop at clustering and inspect full_links.pkl under 01.cluster. This example halves every contact weight between the two sets of contigs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.pairs"
                    }
                  },
                  {
                    "ref": {
                      "input": "nchrs"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "run"
                  },
                  {
                    "ref": {
                      "input": "steps"
                    },
                    "value": "1"
                  },
                  {
                    "ref": {
                      "input": "nx"
                    },
                    "value": 100
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "processes"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "gfa_paths"
                    },
                    "value": "/graphs/odd.gfa,/graphs/even.gfa"
                  },
                  {
                    "ref": {
                      "input": "phasing_weight"
                    },
                    "value": 0.5
                  }
                ]
              },
              {
                "key": "ignore",
                "doc": "Keep all cross-haplotype contacts.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.pairs"
                    }
                  },
                  {
                    "ref": {
                      "input": "nchrs"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "run"
                  },
                  {
                    "ref": {
                      "input": "steps"
                    },
                    "value": "1"
                  },
                  {
                    "ref": {
                      "input": "nx"
                    },
                    "value": 100
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "processes"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "gfa_paths"
                    },
                    "value": "/graphs/odd.gfa,/graphs/even.gfa"
                  },
                  {
                    "ref": {
                      "input": "phasing_weight"
                    },
                    "value": 0
                  }
                ]
              },
              {
                "key": "remove",
                "doc": "Remove all cross-haplotype contacts.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.pairs"
                    }
                  },
                  {
                    "ref": {
                      "input": "nchrs"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "run"
                  },
                  {
                    "ref": {
                      "input": "steps"
                    },
                    "value": "1"
                  },
                  {
                    "ref": {
                      "input": "nx"
                    },
                    "value": 100
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "processes"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "gfa_paths"
                    },
                    "value": "/graphs/odd.gfa,/graphs/even.gfa"
                  },
                  {
                    "ref": {
                      "input": "phasing_weight"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-phase-weights",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignments"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "nchrs"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "quick_view"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "steps"
                      },
                      "value": "1"
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "gfa_paths"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "phasing_weight"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/pipeline/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/README.md",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_pipeline.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/pipeline-modes-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/gfa-binding-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "cluster_artifacts",
              "step_logs"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/pipeline/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/README.md",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_pipeline.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/pipeline-modes-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/gfa-binding-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "long-read-links",
            "label": "Check long-read support at the first pipeline stage",
            "doc": "Run clustering with an extra BAM and inspect run/01.cluster/full_links.pkl and the stage log. Two spanning reads increase the A1/A2 contact weight from 46 to 92 in the sample.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "nchrs"
              },
              {
                "input": "outdir"
              },
              {
                "input": "steps"
              },
              {
                "input": "nx"
              },
              {
                "input": "threads"
              },
              {
                "input": "processes"
              },
              {
                "input": "ul"
              },
              {
                "input": "correct_nrounds"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "nchrs"
              },
              {
                "input": "outdir"
              },
              {
                "input": "steps"
              },
              {
                "input": "nx"
              },
              {
                "input": "threads"
              },
              {
                "input": "processes"
              },
              {
                "input": "ul"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Run clustering with an extra BAM and inspect run/01.cluster/full_links.pkl and the stage log. Two spanning reads increase the A1/A2 contact weight from 46 to 92 in the sample.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.pairs"
                    }
                  },
                  {
                    "ref": {
                      "input": "nchrs"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "run"
                  },
                  {
                    "ref": {
                      "input": "steps"
                    },
                    "value": "1"
                  },
                  {
                    "ref": {
                      "input": "nx"
                    },
                    "value": 100
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "processes"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "ul"
                    },
                    "value": {
                      "class": "File",
                      "location": "ul-2.bam"
                    }
                  }
                ]
              },
              {
                "key": "one-read",
                "doc": "A BAM with just one spanning read gives the original A1/A2 weight of 46 at the native support threshold.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.pairs"
                    }
                  },
                  {
                    "ref": {
                      "input": "nchrs"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "run"
                  },
                  {
                    "ref": {
                      "input": "steps"
                    },
                    "value": "1"
                  },
                  {
                    "ref": {
                      "input": "nx"
                    },
                    "value": 100
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "processes"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "ul"
                    },
                    "value": {
                      "class": "File",
                      "location": "ul-1.bam"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-long-read-links",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignments"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "nchrs"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ul"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "quick_view"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "correct_nrounds"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "correct_nrounds"
                          },
                          "value": 0
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "steps"
                      },
                      "value": "1"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/pipeline/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_cluster.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/ul-modes-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "cluster_artifacts",
              "step_logs"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/pipeline/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_cluster.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/ul-modes-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read captured standard output together with the stage log and the named files.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/pipeline/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_pipeline.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read captured diagnostics together with the process exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/pipeline/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_pipeline.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "cluster_artifacts",
            "label": "Clustering intermediates",
            "doc": "Clustering intermediates from the stages actually run. The generated shell script is a separate visualization recipe.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/pipeline/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_pipeline.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "group_tables",
            "label": "Reassigned groups",
            "doc": "Reassigned groups from the stages actually run. The generated shell script is a separate visualization recipe.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/pipeline/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_pipeline.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "tours",
            "label": "Ordered groups",
            "doc": "Ordered groups from the stages actually run. The generated shell script is a separate visualization recipe.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/pipeline/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_pipeline.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "assembly_files",
            "label": "Scaffold FASTA, layouts and visualization script",
            "doc": "Scaffold FASTA, layouts and visualization script from the stages actually run. The generated shell script is a separate visualization recipe.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/pipeline/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_pipeline.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "step_logs",
            "label": "Stage logs",
            "doc": "Stage logs from the stages actually run. The generated shell script is a separate visualization recipe.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/pipeline/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_pipeline.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "corrected_assembly",
            "label": "Corrected assembly and contig list",
            "doc": "After correction, collect corrected_asm.fa and corrected_ctgs.txt. An empty list accompanies the original sequence when no breaks were found. Use cwltool --leave-tmpdir --copy-outputs in that case.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/pipeline/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/README.md",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_pipeline.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/pipeline-modes-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/gfa-binding-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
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
      "id": "#cluster",
      "class": "CommandLineTool",
      "label": "Group contigs from Hi-C contacts",
      "doc": "Generate contact summaries and try MCL inflation values. Read HapHiC_cluster.log for the suggested inflation, then use its .clusters.txt table for reassignment.",
      "baseCommand": [
        "taf-haphic",
        "haphic",
        "cluster"
      ],
      "inputs": [
        {
          "id": "fasta",
          "label": "Assembly FASTA",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the draft sequences and their contig names.\nValue: A FASTA with distinct contig identifiers.\nIf omitted: This positional argument is required.\nConditions: Start with the assembly matching the input contacts. If correction is enabled, this stage creates the corrected FASTA that later stages use. The input here is the original draft.\nExample: contacts.fa"
        },
        {
          "id": "alignments",
          "label": "Filtered Hi-C contacts",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read contacts between contigs for scaffolding.\nValue: A query-name-sorted or unsorted BAM with read pairs, a .pairs file or a block-gzipped .pairs.gz file. Use contig IDs from the draft FASTA.\nIf omitted: This positional argument is required.\nConditions: Coordinate-sorted BAM is rejected by this release during clustering.\nExample: contacts.pairs"
        },
        {
          "id": "nchrs",
          "label": "Expected chromosomes",
          "type": "int",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3
          },
          "doc": "Purpose: Guide selection of a clustering near the expected chromosome count.\nValue: An integer count of chromosomes.\nIf omitted: This positional argument is required.\nConditions: The positional count is required even for quick view, which skips MCL.\nExample: 2"
        },
        {
          "id": "aln_format",
          "label": "Alignment format",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "auto",
                "bam",
                "pairs",
                "bgzipped_pairs"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--aln_format"
          },
          "doc": "Purpose: Select the reader used for the alignment file.\nValue: auto, bam, pairs or bgzipped_pairs.\nIf omitted: The program detects the format from its name.\nConditions: Use bgzipped_pairs for a block-gzipped pairs file.\nExample: bam",
          "taffish:cli": {
            "origin": "local",
            "long": "--aln_format"
          }
        },
        {
          "id": "quick_view",
          "label": "Quick view",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--quick_view"
          },
          "doc": "Purpose: Build head/tail links and bypass conventional MCL clusters and rescue.\nValue: A switch without a following value.\nIf omitted: The command follows its normal clustering path.\nConditions: With the example FASTA and no GFA, all contigs go into one group.\nExample: Enable --quick_view.",
          "taffish:cli": {
            "origin": "local",
            "long": "--quick_view"
          }
        },
        {
          "id": "nx",
          "label": "Initial contig length cutoff",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--Nx"
          },
          "doc": "Purpose: Control which contigs participate in initial clustering by cumulative length.\nValue: An Nx percentage; 100 includes all contig lengths.\nIf omitted: The native setting is 80.\nConditions: Short contigs omitted from MCL can later be reassigned.\nExample: 100",
          "taffish:cli": {
            "origin": "local",
            "long": "--Nx"
          }
        },
        {
          "id": "min_inflation",
          "label": "Lower MCL inflation",
          "type": [
            "null",
            "float"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--min_inflation"
          },
          "doc": "Purpose: Set an endpoint of the MCL inflation scan.\nValue: A numeric MCL inflation value.\nIf omitted: The native endpoint is 1.1.\nConditions: Read the tuning message and inspect inflation directories for the corresponding group files.\nExample: 1.2",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_inflation"
          }
        },
        {
          "id": "max_inflation",
          "label": "Upper MCL inflation",
          "type": [
            "null",
            "float"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--max_inflation"
          },
          "doc": "Purpose: Set an endpoint of the MCL inflation scan.\nValue: A numeric MCL inflation value.\nIf omitted: The native endpoint is 3.0.\nConditions: Read the tuning message and inspect inflation directories for the corresponding group files.\nExample: 1.3",
          "taffish:cli": {
            "origin": "local",
            "long": "--max_inflation"
          }
        },
        {
          "id": "correct_nrounds",
          "label": "Contig correction rounds",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--correct_nrounds"
          },
          "doc": "Purpose: Enable detection and correction of possible contig breaks.\nValue: The maximum integer number of rounds.\nIf omitted: Correction is disabled (zero rounds).\nConditions: If no breaks are found, the native command creates a symlink to the input FASTA and an empty list. With cwltool, use --leave-tmpdir --copy-outputs for this correction job so the FASTA is copied before input staging is cleaned.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--correct_nrounds"
          }
        },
        {
          "id": "threads",
          "label": "BAM reader threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--threads"
          },
          "doc": "Purpose: Set parallel decompression for BAM input.\nValue: An integer count of reader threads.\nIf omitted: The native default is 8.\nConditions: This option targets BAM input; pairs input is read separately.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--threads"
          }
        },
        {
          "id": "ul",
          "label": "Additional ultra-long read alignments",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 11,
            "prefix": "--ul",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use long reads spanning pairs of draft contigs as additional evidence for their links.\nValue: A BAM aligned to the same contig IDs as the draft. Keep each primary alignment before its supplementary records with the same read name.\nIf omitted: HapHiC uses the Hi-C contacts alone.\nConditions: The Hi-C alignments remain required. Positive correction rounds disable this input with a warning. In ordinary clustering a qualifying link doubles an existing contact weight. Reads below the support threshold do not change it.\nExample: ul-2.bam",
          "taffish:cli": {
            "origin": "local",
            "long": "--ul"
          }
        },
        {
          "id": "min_ul_support",
          "label": "Minimum supporting long reads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--min_ul_support"
          },
          "doc": "Purpose: Set the number of spanning reads needed to keep the link between contig ends.\nValue: An integer count of supporting reads.\nIf omitted: The native threshold is 2.\nConditions: The source keeps a link whose support equals the threshold. This setting affects long-read evidence and does not filter the required Hi-C input.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_ul_support"
          }
        },
        {
          "id": "min_ul_mapq",
          "label": "Minimum long-read mapping quality",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--min_ul_mapq"
          },
          "doc": "Purpose: Screen the long-read alignments before building their links.\nValue: An integer BAM mapping quality threshold.\nIf omitted: The native cutoff is 30.\nConditions: An alignment below this value is skipped. Raising the cutoff above all observed qualities can leave the Hi-C weights unchanged.\nExample: 61",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_ul_mapq"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read captured standard output together with the stage log and the named files.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics",
          "doc": "Read standard error and the exit status.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "contact_links",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Contact link intermediates",
          "doc": "Quick view keeps head/tail links. Ordinary clustering also writes full links and a CLM. Pairs input additionally writes alignments.bed.",
          "outputBinding": {
            "glob": [
              "HT_links.pkl",
              "full_links.pkl",
              "paired_links.clm",
              "alignments.bed"
            ]
          }
        },
        {
          "id": "clusters",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "MCL cluster tables",
          "doc": "One .clusters.txt per tested inflation under ordinary clustering.",
          "outputBinding": {
            "glob": [
              "inflation_*/*.clusters.txt"
            ]
          }
        },
        {
          "id": "corrected",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Corrected FASTA and break list",
          "doc": "Read the correction list and FASTA together. For a no-break assembly, cwltool --leave-tmpdir --copy-outputs returns an independent FASTA file.",
          "outputBinding": {
            "glob": [
              "corrected_asm.fa",
              "corrected_ctgs.txt"
            ]
          }
        },
        {
          "id": "stage_log",
          "type": "File",
          "label": "Clustering log",
          "doc": "Read the tested inflation values, clustering suggestions and diagnostics.",
          "outputBinding": {
            "glob": "HapHiC_cluster.log"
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
          "doc": "Read captured standard output together with the stage log and the named files."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read captured diagnostics together with the process exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Other native options: --RE, --gfa, --correct_resolution, --median_cov_ratio, --region_len_ratio, --min_region_cutoff, --RE_site_cutoff, --density_lower, --density_upper, --read_depth_upper, --topN, --rank_sum_hard_cutoff, --rank_sum_upper, --remove_allelic_links, --concordance_ratio_cutoff, --nwindows, --remove_concentrated_links, --max_read_pairs, --min_read_pairs, --phasing_weight, --min_ul_alignment_length, --max_distance_to_end, --max_overlap_ratio, --max_gap_len, --bin_size, --flank, --normalize_by_nlinks, --expansion, --inflation_step, --max_iter, --pruning, --skip_clustering, --dense_matrix, --verbose. See this release's cluster help."
        ],
        "missingOutputs": [
          "Per-inflation group files, threshold statistics, plots and other optional intermediates are produced inside each inflation directory."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Checked the pinned R2 launcher, native help or source attached to this form."
          ],
          "evidence": "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/cluster/stdout"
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
                "input": "fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "nchrs"
              },
              {
                "input": "aln_format"
              },
              {
                "input": "quick_view"
              },
              {
                "input": "nx"
              },
              {
                "input": "min_inflation"
              },
              {
                "input": "max_inflation"
              },
              {
                "input": "correct_nrounds"
              },
              {
                "input": "threads"
              },
              {
                "input": "ul"
              },
              {
                "input": "min_ul_support"
              },
              {
                "input": "min_ul_mapq"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "pairs",
            "label": "Cluster from pairs",
            "doc": "Cluster from pairs. Read the returned stage log and the link files needed by the next step.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "nchrs"
              },
              {
                "input": "nx"
              },
              {
                "input": "min_inflation"
              },
              {
                "input": "max_inflation"
              },
              {
                "input": "threads"
              },
              {
                "input": "aln_format"
              },
              {
                "input": "quick_view"
              },
              {
                "input": "correct_nrounds"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "nchrs"
              },
              {
                "input": "nx"
              },
              {
                "input": "min_inflation"
              },
              {
                "input": "max_inflation"
              },
              {
                "input": "threads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Cluster from pairs. Read the returned stage log and the link files needed by the next step.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.pairs"
                    }
                  },
                  {
                    "ref": {
                      "input": "nchrs"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "nx"
                    },
                    "value": 100
                  },
                  {
                    "ref": {
                      "input": "min_inflation"
                    },
                    "value": 1.2
                  },
                  {
                    "ref": {
                      "input": "max_inflation"
                    },
                    "value": 1.3
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-pairs",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignments"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "nchrs"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "quick_view"
                        },
                        "value": true
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/cluster/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_cluster.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "contact_links",
              "stage_log",
              "clusters"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/cluster/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_cluster.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "bam",
            "label": "Cluster from name-sorted BAM",
            "doc": "Cluster from name-sorted BAM. Read the returned stage log and the link files needed by the next step.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "nchrs"
              },
              {
                "input": "nx"
              },
              {
                "input": "min_inflation"
              },
              {
                "input": "max_inflation"
              },
              {
                "input": "threads"
              },
              {
                "input": "aln_format"
              },
              {
                "input": "quick_view"
              },
              {
                "input": "correct_nrounds"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "nchrs"
              },
              {
                "input": "nx"
              },
              {
                "input": "min_inflation"
              },
              {
                "input": "max_inflation"
              },
              {
                "input": "threads"
              },
              {
                "input": "aln_format"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Cluster from name-sorted BAM. Read the returned stage log and the link files needed by the next step.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "nchrs"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "nx"
                    },
                    "value": 100
                  },
                  {
                    "ref": {
                      "input": "min_inflation"
                    },
                    "value": 1.2
                  },
                  {
                    "ref": {
                      "input": "max_inflation"
                    },
                    "value": 1.3
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "aln_format"
                    },
                    "value": "bam"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-bam",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignments"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "nchrs"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "quick_view"
                        },
                        "value": true
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/cluster/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_cluster.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "contact_links",
              "stage_log",
              "clusters"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/cluster/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_cluster.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "correction",
            "label": "Check contigs for breaks",
            "doc": "Check contigs for breaks. Read the returned stage log and the link files needed by the next step.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "nchrs"
              },
              {
                "input": "nx"
              },
              {
                "input": "min_inflation"
              },
              {
                "input": "max_inflation"
              },
              {
                "input": "threads"
              },
              {
                "input": "correct_nrounds"
              },
              {
                "input": "aln_format"
              },
              {
                "input": "quick_view"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "nchrs"
              },
              {
                "input": "nx"
              },
              {
                "input": "min_inflation"
              },
              {
                "input": "max_inflation"
              },
              {
                "input": "threads"
              },
              {
                "input": "correct_nrounds"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Check contigs for breaks. Read the returned stage log and the link files needed by the next step.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.pairs"
                    }
                  },
                  {
                    "ref": {
                      "input": "nchrs"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "nx"
                    },
                    "value": 100
                  },
                  {
                    "ref": {
                      "input": "min_inflation"
                    },
                    "value": 1.2
                  },
                  {
                    "ref": {
                      "input": "max_inflation"
                    },
                    "value": 1.3
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "correct_nrounds"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-correction",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignments"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "nchrs"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "quick_view"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "correct_nrounds"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/cluster/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_cluster.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "contact_links",
              "stage_log",
              "clusters",
              "corrected"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/cluster/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_cluster.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "quick",
            "label": "Prepare quick-view links",
            "doc": "Prepare quick-view links. Read the returned stage log and the link files needed by the next step.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "nchrs"
              },
              {
                "input": "aln_format"
              },
              {
                "input": "quick_view"
              },
              {
                "input": "threads"
              },
              {
                "input": "nx"
              },
              {
                "input": "min_inflation"
              },
              {
                "input": "max_inflation"
              },
              {
                "input": "correct_nrounds"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "nchrs"
              },
              {
                "input": "aln_format"
              },
              {
                "input": "quick_view"
              },
              {
                "input": "threads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare quick-view links. Read the returned stage log and the link files needed by the next step.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.pairs.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "nchrs"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "aln_format"
                    },
                    "value": "bgzipped_pairs"
                  },
                  {
                    "ref": {
                      "input": "quick_view"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-quick",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignments"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "nchrs"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "quick_view"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/cluster/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_cluster.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "contact_links",
              "stage_log"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/cluster/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_cluster.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "long-read-links",
            "label": "Cluster with supplemental long-read support",
            "doc": "Inspect full_links.pkl, HT_links.pkl, the clustering log and the inflation tables. Two supporting reads satisfy the explicit threshold of two.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "nchrs"
              },
              {
                "input": "nx"
              },
              {
                "input": "min_inflation"
              },
              {
                "input": "max_inflation"
              },
              {
                "input": "threads"
              },
              {
                "input": "ul"
              },
              {
                "input": "min_ul_support"
              },
              {
                "input": "min_ul_mapq"
              },
              {
                "input": "correct_nrounds"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "nchrs"
              },
              {
                "input": "nx"
              },
              {
                "input": "min_inflation"
              },
              {
                "input": "max_inflation"
              },
              {
                "input": "threads"
              },
              {
                "input": "ul"
              },
              {
                "input": "min_ul_support"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Inspect full_links.pkl, HT_links.pkl, the clustering log and the inflation tables. Two supporting reads satisfy the explicit threshold of two.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.pairs"
                    }
                  },
                  {
                    "ref": {
                      "input": "nchrs"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "nx"
                    },
                    "value": 100
                  },
                  {
                    "ref": {
                      "input": "min_inflation"
                    },
                    "value": 1.2
                  },
                  {
                    "ref": {
                      "input": "max_inflation"
                    },
                    "value": 1.3
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "ul"
                    },
                    "value": {
                      "class": "File",
                      "location": "ul-2.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_ul_support"
                    },
                    "value": 2
                  }
                ]
              },
              {
                "key": "three-required",
                "doc": "Require three supporting reads. Only two are present, so the original contact and contig-end weights are retained.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.pairs"
                    }
                  },
                  {
                    "ref": {
                      "input": "nchrs"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "nx"
                    },
                    "value": 100
                  },
                  {
                    "ref": {
                      "input": "min_inflation"
                    },
                    "value": 1.2
                  },
                  {
                    "ref": {
                      "input": "max_inflation"
                    },
                    "value": 1.3
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "ul"
                    },
                    "value": {
                      "class": "File",
                      "location": "ul-2.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_ul_support"
                    },
                    "value": 3
                  }
                ]
              },
              {
                "key": "quality-cutoff",
                "doc": "The supplied long-read alignments have MAPQ 60. A threshold of 61 excludes them.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.pairs"
                    }
                  },
                  {
                    "ref": {
                      "input": "nchrs"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "nx"
                    },
                    "value": 100
                  },
                  {
                    "ref": {
                      "input": "min_inflation"
                    },
                    "value": 1.2
                  },
                  {
                    "ref": {
                      "input": "max_inflation"
                    },
                    "value": 1.3
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "ul"
                    },
                    "value": {
                      "class": "File",
                      "location": "ul-2.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_ul_mapq"
                    },
                    "value": 61
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-long-read-links",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignments"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "nchrs"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ul"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "quick_view"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "correct_nrounds"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "correct_nrounds"
                          },
                          "value": 0
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/cluster/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_cluster.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/ul-modes-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "contact_links",
              "stage_log",
              "clusters"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/cluster/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_cluster.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/ul-modes-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read captured standard output together with the stage log and the named files.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/cluster/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_cluster.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read captured diagnostics together with the process exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/cluster/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_cluster.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "contact_links",
            "label": "Contact link intermediates",
            "doc": "Quick view keeps head/tail links. Ordinary clustering also writes full links and a CLM. Pairs input additionally writes alignments.bed.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/cluster/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_cluster.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "clusters",
            "label": "MCL cluster tables",
            "doc": "One .clusters.txt per tested inflation under ordinary clustering.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/cluster/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_cluster.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "corrected",
            "label": "Corrected FASTA and break list",
            "doc": "Read the correction list and FASTA together. For a no-break assembly, cwltool --leave-tmpdir --copy-outputs returns an independent FASTA file.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/cluster/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_cluster.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "stage_log",
            "label": "Clustering log",
            "doc": "Read the tested inflation values, clustering suggestions and diagnostics.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/cluster/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_cluster.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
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
      "id": "#reassign",
      "class": "CommandLineTool",
      "label": "Reassign contigs to initial groups",
      "doc": "Use full_links.pkl from ordinary clustering. The documented BAM, .pairs and .pairs.gz alternatives for this positional argument fail on this release with a missing parser argument. Supply the cluster table or an assembly-format grouping plus the paired CLM to generate per-group inputs for sorting.",
      "baseCommand": [
        "taf-haphic",
        "haphic",
        "reassign"
      ],
      "inputs": [
        {
          "id": "fasta",
          "label": "Assembly FASTA",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the draft sequences and their contig names.\nValue: A FASTA with distinct contig identifiers.\nIf omitted: This positional argument is required.\nConditions: Use the matching corrected assembly from cluster when correction was enabled.\nExample: contacts.fa"
        },
        {
          "id": "links",
          "label": "Full contact links",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the contact weights used for rescue.\nValue: full_links.pkl from the matching clustering run.\nIf omitted: This positional argument is required.\nConditions: The BAM and pairs readers in this release fail during reassignment. Use the pickle made by cluster.\nExample: full_links.pkl"
        },
        {
          "id": "clusters",
          "label": "Initial groups",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Provide the initial contig-to-group assignments.\nValue: A .clusters.txt table from a selected inflation or a .assembly file.\nIf omitted: This positional argument is required.\nConditions: Contig identifiers must match the FASTA.\nExample: mcl_inflation_1.1.clusters.txt"
        },
        {
          "id": "clm",
          "label": "Paired-link CLM",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Split the contact lists into per-group CLM files.\nValue: paired_links.clm from ordinary clustering.\nIf omitted: This positional argument is required.\nConditions: Keep this CLM with the FASTA and contact links from the same assembly.\nExample: paired_links.clm"
        },
        {
          "id": "min_group_len",
          "label": "Minimum group length",
          "type": [
            "null",
            "float"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--min_group_len"
          },
          "doc": "Purpose: Decide which groups remain eligible during reassignment.\nValue: A length in megabases.\nIf omitted: The native threshold is 5 Mb.\nConditions: The tiny test assembly uses 0 to retain both groups.\nExample: 0",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_group_len"
          }
        },
        {
          "id": "nclusters",
          "label": "Target number of groups",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--nclusters"
          },
          "doc": "Purpose: Optionally join groups after reassignment and rescue.\nValue: An integer count.\nIf omitted: Zero disables hierarchical joining.\nConditions: For this two-group example the target is 2.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "long": "--nclusters"
          }
        },
        {
          "id": "threads",
          "label": "BAM reader threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--threads"
          },
          "doc": "Purpose: Set parallel decompression for BAM input.\nValue: An integer count of reader threads.\nIf omitted: The native default is 8.\nConditions: This option targets BAM input; pairs input is read separately.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--threads"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read captured standard output together with the stage log and the named files.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics",
          "doc": "Read standard error and the exit status.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "group_tables",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Group membership and summary",
          "doc": "Read the final_clusters.txt summary and one group*.txt file per group.",
          "outputBinding": {
            "glob": "final_groups/*.txt"
          }
        },
        {
          "id": "stage_log",
          "type": "File",
          "label": "Reassignment log",
          "doc": "Inspect the reassignment or quick-view messages.",
          "outputBinding": {
            "glob": "HapHiC_reassign.log"
          }
        },
        {
          "id": "split_clms",
          "type": "Directory",
          "label": "Per-group contact lists",
          "doc": "Use this directory with the group text files when sorting.",
          "outputBinding": {
            "glob": "split_clms"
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
          "doc": "Read captured standard output together with the stage log and the named files."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read captured diagnostics together with the process exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Other native options: --RE, --gfa, --max_ctg_len, --min_RE_sites, --min_links, --min_link_density, --min_density_ratio, --ambiguous_cutoff, --reassign_nrounds, --normalize_by_nlinks, --no_additional_rescue, --remove_allelic_links, --concordance_ratio_cutoff, --nwindows, --max_read_pairs, --min_read_pairs, --verbose. See this release's reassign help."
        ],
        "missingOutputs": [
          "The named ports expose the final groups and split CLMs. Intermediate reassignment or hierarchical group directories have separate native paths."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Checked the pinned R2 launcher, native help or source attached to this form."
          ],
          "evidence": "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/reassign/stdout"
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
                "input": "fasta"
              },
              {
                "input": "links"
              },
              {
                "input": "clusters"
              },
              {
                "input": "clm"
              },
              {
                "input": "min_group_len"
              },
              {
                "input": "nclusters"
              },
              {
                "input": "threads"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "cluster-table",
            "label": "Reassign from an MCL table",
            "doc": "Use the full contact links and initial groups, then pass the split contacts to sort.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              },
              {
                "input": "links"
              },
              {
                "input": "clusters"
              },
              {
                "input": "clm"
              },
              {
                "input": "min_group_len"
              },
              {
                "input": "nclusters"
              },
              {
                "input": "threads"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "links"
              },
              {
                "input": "clusters"
              },
              {
                "input": "clm"
              },
              {
                "input": "min_group_len"
              },
              {
                "input": "nclusters"
              },
              {
                "input": "threads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the full contact links and initial groups, then pass the split contacts to sort.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "links"
                    },
                    "value": {
                      "class": "File",
                      "location": "full_links.pkl"
                    }
                  },
                  {
                    "ref": {
                      "input": "clusters"
                    },
                    "value": {
                      "class": "File",
                      "location": "mcl_inflation_1.1.clusters.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "clm"
                    },
                    "value": {
                      "class": "File",
                      "location": "paired_links.clm"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_group_len"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "nclusters"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-cluster-table",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "links"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "clusters"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "clm"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/reassign/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_reassign.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "group_tables",
              "split_clms",
              "stage_log"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/reassign/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_reassign.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "assembly-file",
            "label": "Reassign from an assembly file",
            "doc": "Use the full contact links and initial groups, then pass the split contacts to sort.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              },
              {
                "input": "links"
              },
              {
                "input": "clusters"
              },
              {
                "input": "clm"
              },
              {
                "input": "min_group_len"
              },
              {
                "input": "nclusters"
              },
              {
                "input": "threads"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "links"
              },
              {
                "input": "clusters"
              },
              {
                "input": "clm"
              },
              {
                "input": "min_group_len"
              },
              {
                "input": "nclusters"
              },
              {
                "input": "threads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the full contact links and initial groups, then pass the split contacts to sort.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "links"
                    },
                    "value": {
                      "class": "File",
                      "location": "full_links.pkl"
                    }
                  },
                  {
                    "ref": {
                      "input": "clusters"
                    },
                    "value": {
                      "class": "File",
                      "location": "seed.assembly"
                    }
                  },
                  {
                    "ref": {
                      "input": "clm"
                    },
                    "value": {
                      "class": "File",
                      "location": "paired_links.clm"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_group_len"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "nclusters"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-assembly-file",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "links"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "clusters"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "clm"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/reassign/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_reassign.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "group_tables",
              "split_clms",
              "stage_log"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/reassign/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_reassign.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read captured standard output together with the stage log and the named files.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/reassign/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_reassign.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read captured diagnostics together with the process exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/reassign/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_reassign.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "group_tables",
            "label": "Group membership and summary",
            "doc": "Read the final_clusters.txt summary and one group*.txt file per group.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/reassign/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_reassign.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "stage_log",
            "label": "Reassignment log",
            "doc": "Inspect the reassignment or quick-view messages.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/reassign/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_reassign.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "split_clms",
            "label": "Per-group contact lists",
            "doc": "Use this directory with the group text files when sorting.",
            "kind": "directory",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/reassign/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_reassign.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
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
      "id": "#quick-reassign",
      "class": "CommandLineTool",
      "label": "Prepare a quick-view group without MCL files",
      "doc": "Quick view can emit a group directly from the FASTA. The release still parses four positional words and checks two suffixes before skipping the ordinary contact and group inputs.",
      "baseCommand": [
        "taf-haphic",
        "haphic",
        "reassign",
        "--quick_view"
      ],
      "inputs": [
        {
          "id": "fasta",
          "label": "Assembly FASTA",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the draft sequences and their contig names.\nValue: A FASTA with distinct contig identifiers.\nIf omitted: This positional argument is required.\nConditions: Use the matching corrected assembly from cluster when correction was enabled.\nExample: contacts.fa"
        },
        {
          "id": "links_marker",
          "label": "Link placeholder",
          "type": "string",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Supply the positional word required by this quick-view parser.\nValue: A literal string, for example unused.pkl.\nIf omitted: This positional argument is required.\nConditions: Use a .pkl suffix to pass the positional format check. No file is read for this field.\nExample: unused.pkl"
        },
        {
          "id": "clusters_marker",
          "label": "Cluster placeholder",
          "type": "string",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Supply the positional word required by this quick-view parser.\nValue: A literal string, for example unused.clusters.txt.\nIf omitted: This positional argument is required.\nConditions: Use a .clusters.txt suffix to pass the grouping format check. No file is read for this field.\nExample: unused.clusters.txt"
        },
        {
          "id": "clm_marker",
          "label": "CLM placeholder",
          "type": "string",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Supply the positional word required by this quick-view parser.\nValue: A literal string, for example -.\nIf omitted: This positional argument is required.\nConditions: A literal dash is accepted for this unused positional word. No file is read for this field.\nExample: -"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read captured standard output together with the stage log and the named files.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics",
          "doc": "Read standard error and the exit status.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "group_tables",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Group membership and summary",
          "doc": "Read the final_clusters.txt summary and one group*.txt file per group.",
          "outputBinding": {
            "glob": "final_groups/*.txt"
          }
        },
        {
          "id": "stage_log",
          "type": "File",
          "label": "Reassignment log",
          "doc": "Inspect the reassignment or quick-view messages.",
          "outputBinding": {
            "glob": "HapHiC_reassign.log"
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
          "doc": "Read captured standard output together with the stage log and the named files."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read captured diagnostics together with the process exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Other native options: --RE, --gfa, --min_group_len, --max_ctg_len, --min_RE_sites, --min_links, --min_link_density, --min_density_ratio, --ambiguous_cutoff, --reassign_nrounds, --normalize_by_nlinks, --nclusters, --no_additional_rescue, --remove_allelic_links, --concordance_ratio_cutoff, --nwindows, --max_read_pairs, --min_read_pairs, --threads, --verbose. See this release's reassign help."
        ],
        "missingOutputs": [
          "The quick-view example uses a single FASTA without optional haplotype GFA files."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Checked the pinned R2 launcher, native help or source attached to this form."
          ],
          "evidence": "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/reassign/stdout"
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
                "input": "fasta"
              },
              {
                "input": "links_marker"
              },
              {
                "input": "clusters_marker"
              },
              {
                "input": "clm_marker"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "single",
            "label": "Keep all contigs together",
            "doc": "Use the three literal placeholders. Only the FASTA is opened for this grouping.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              },
              {
                "input": "links_marker"
              },
              {
                "input": "clusters_marker"
              },
              {
                "input": "clm_marker"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "links_marker"
              },
              {
                "input": "clusters_marker"
              },
              {
                "input": "clm_marker"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the three literal placeholders. Only the FASTA is opened for this grouping.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "links_marker"
                    },
                    "value": "unused.pkl"
                  },
                  {
                    "ref": {
                      "input": "clusters_marker"
                    },
                    "value": "unused.clusters.txt"
                  },
                  {
                    "ref": {
                      "input": "clm_marker"
                    },
                    "value": "-"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-single",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "links_marker"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "clusters_marker"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "clm_marker"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/reassign/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_reassign.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "group_tables",
              "stage_log"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/reassign/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_reassign.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read captured standard output together with the stage log and the named files.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/reassign/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_reassign.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read captured diagnostics together with the process exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/reassign/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_reassign.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "group_tables",
            "label": "Group membership and summary",
            "doc": "Read the final_clusters.txt summary and one group*.txt file per group.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/reassign/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_reassign.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "stage_log",
            "label": "Reassignment log",
            "doc": "Inspect the reassignment or quick-view messages.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/reassign/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_reassign.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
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
      "id": "#sort",
      "class": "CommandLineTool",
      "label": "Order and orient contigs in each group",
      "doc": "Read the group membership, head/tail links and matching split CLMs. Pass the resulting signed .tour files to build.",
      "baseCommand": [
        "taf-haphic",
        "haphic",
        "sort"
      ],
      "inputs": [
        {
          "id": "fasta",
          "label": "Assembly FASTA",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the draft sequences and their contig names.\nValue: A FASTA with distinct contig identifiers.\nIf omitted: This positional argument is required.\nConditions: Use the matching corrected assembly from cluster when correction was enabled.\nExample: contacts.fa"
        },
        {
          "id": "ht_links",
          "label": "Head/tail contacts",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read contact weights used to order contig ends.\nValue: HT_links.pkl from cluster.\nIf omitted: This positional argument is required.\nConditions: The head/tail links must refer to the same contigs as the group file.\nExample: HT_links.pkl"
        },
        {
          "id": "clm_dir",
          "label": "Directory of group CLMs",
          "type": "Directory",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Match each input group to its own CLM.\nValue: The split_clms directory emitted by reassign.\nIf omitted: This positional argument is required.\nConditions: Keep group*.txt and its corresponding group*.clm basename aligned.\nExample: split_clms"
        },
        {
          "id": "groups",
          "label": "Group files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Order and orient each supplied group.\nValue: One or more group*.txt files from final_groups, each a separate argument.\nIf omitted: This positional argument is required.\nConditions: Use all desired groups from the matching reassign run.\nExample: group1_123720bp.txt, group2_121560bp.txt"
        },
        {
          "id": "skip_allhic",
          "label": "Use only fast sorting",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--skip_allhic"
          },
          "doc": "Purpose: Skip the entire bundled ALLHiC optimization step.\nValue: A switch without a following value.\nIf omitted: The optimizer can follow fast sorting.\nConditions: Quick view already uses fast sorting.\nExample: Enable --skip_allhic.",
          "taffish:cli": {
            "origin": "local",
            "long": "--skip_allhic"
          }
        },
        {
          "id": "skip_ga",
          "label": "Skip genetic-algorithm optimization",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--skipGA"
          },
          "doc": "Purpose: Run the remaining optimizer without its genetic-algorithm pass.\nValue: A switch without a following value.\nIf omitted: The optimizer may include the genetic algorithm.\nConditions: Use this with native optimization enabled.\nExample: Enable --skipGA.",
          "taffish:cli": {
            "origin": "local",
            "long": "--skipGA"
          }
        },
        {
          "id": "processes",
          "label": "Sorting worker processes",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--processes"
          },
          "doc": "Purpose: Set the worker limit for group sorting.\nValue: An integer number of worker processes.\nIf omitted: The native limit is 8.\nConditions: Actual workers are limited by the number of group files.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--processes"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read captured standard output together with the stage log and the named files.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics",
          "doc": "Read standard error and the exit status.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "tours",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Signed contig tours",
          "doc": "Read the ordered contig IDs and strands from each final .tour file.",
          "outputBinding": {
            "glob": "final_tours/*.tour"
          }
        },
        {
          "id": "stage_log",
          "type": "File",
          "label": "Sorting log",
          "doc": "Read ordering and optimization messages.",
          "outputBinding": {
            "glob": "HapHiC_sort.log"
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
          "doc": "Read captured standard output together with the stage log and the named files."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read captured diagnostics together with the process exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Other native options: --skip_fast_sort, --flanking_region, --density_cal_method, --confidence_cutoff, --mutprob, --ngen, --npop, --seed, --verbose. See this release's sort help."
        ],
        "missingOutputs": [
          "Surviving optimizer backups and step-specific logs outside final_tours are not returned."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Checked the pinned R2 launcher, native help or source attached to this form."
          ],
          "evidence": "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/sort/stdout"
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
                "input": "fasta"
              },
              {
                "input": "ht_links"
              },
              {
                "input": "clm_dir"
              },
              {
                "input": "groups"
              },
              {
                "input": "skip_allhic"
              },
              {
                "input": "skip_ga"
              },
              {
                "input": "processes"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "nonempty-groups",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "groups"
              },
              "min": 1
            },
            "doc": "Supply at least one file in native argument order.",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/sort/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_sort.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "fast",
            "label": "Sort without the optimizer",
            "doc": "Skip ALLHiC and collect the two group tours.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              },
              {
                "input": "ht_links"
              },
              {
                "input": "clm_dir"
              },
              {
                "input": "groups"
              },
              {
                "input": "processes"
              },
              {
                "input": "skip_allhic"
              },
              {
                "input": "skip_ga"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "ht_links"
              },
              {
                "input": "clm_dir"
              },
              {
                "input": "groups"
              },
              {
                "input": "processes"
              },
              {
                "input": "skip_allhic"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Skip ALLHiC and collect the two group tours.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "ht_links"
                    },
                    "value": {
                      "class": "File",
                      "location": "HT_links.pkl"
                    }
                  },
                  {
                    "ref": {
                      "input": "clm_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "split_clms"
                    }
                  },
                  {
                    "ref": {
                      "input": "groups"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "group1_123720bp.txt"
                      },
                      {
                        "class": "File",
                        "location": "group2_121560bp.txt"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "processes"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "skip_allhic"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-fast",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ht_links"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "clm_dir"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "groups"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "skip_allhic"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/sort/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_sort.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "tours",
              "stage_log"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/sort/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_sort.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "optimize",
            "label": "Optimize the fast-sort order",
            "doc": "Use the packaged optimization stage while skipping its genetic algorithm.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              },
              {
                "input": "ht_links"
              },
              {
                "input": "clm_dir"
              },
              {
                "input": "groups"
              },
              {
                "input": "processes"
              },
              {
                "input": "skip_ga"
              },
              {
                "input": "skip_allhic"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "ht_links"
              },
              {
                "input": "clm_dir"
              },
              {
                "input": "groups"
              },
              {
                "input": "processes"
              },
              {
                "input": "skip_ga"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the packaged optimization stage while skipping its genetic algorithm.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "ht_links"
                    },
                    "value": {
                      "class": "File",
                      "location": "HT_links.pkl"
                    }
                  },
                  {
                    "ref": {
                      "input": "clm_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "split_clms"
                    }
                  },
                  {
                    "ref": {
                      "input": "groups"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "group1_123720bp.txt"
                      },
                      {
                        "class": "File",
                        "location": "group2_121560bp.txt"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "processes"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "skip_ga"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-optimize",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ht_links"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "clm_dir"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "groups"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "skip_ga"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "skip_allhic"
                        },
                        "value": true
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/sort/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_sort.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "tours",
              "stage_log"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/sort/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_sort.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read captured standard output together with the stage log and the named files.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/sort/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_sort.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read captured diagnostics together with the process exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/sort/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_sort.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "tours",
            "label": "Signed contig tours",
            "doc": "Read the ordered contig IDs and strands from each final .tour file.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/sort/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_sort.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "stage_log",
            "label": "Sorting log",
            "doc": "Read ordering and optimization messages.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/sort/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_sort.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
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
      "id": "#quick-sort",
      "class": "CommandLineTool",
      "label": "Fast-sort a quick-view group",
      "doc": "Use head/tail links and the quick-view group file; supply a literal dot for the unused split-CLM argument.",
      "baseCommand": [
        "taf-haphic",
        "haphic",
        "sort",
        "--quick_view"
      ],
      "inputs": [
        {
          "id": "fasta",
          "label": "Assembly FASTA",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the draft sequences and their contig names.\nValue: A FASTA with distinct contig identifiers.\nIf omitted: This positional argument is required.\nConditions: Use the matching corrected assembly from cluster when correction was enabled.\nExample: contacts.fa"
        },
        {
          "id": "ht_links",
          "label": "Head/tail contacts",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read contact weights used to order contig ends.\nValue: HT_links.pkl from cluster.\nIf omitted: This positional argument is required.\nConditions: The head/tail links must refer to the same contigs as the group file.\nExample: HT_links.pkl"
        },
        {
          "id": "clm_marker",
          "label": "CLM directory placeholder",
          "type": "string",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Fill the required third position in quick view.\nValue: A literal dot.\nIf omitted: This positional argument is required.\nConditions: The quick sorting path does not need split CLM files.\nExample: ."
        },
        {
          "id": "groups",
          "label": "Group files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Order and orient each supplied group.\nValue: One or more group*.txt files from final_groups, each a separate argument.\nIf omitted: This positional argument is required.\nConditions: Use all desired groups from the matching reassign run.\nExample: group1_123720bp.txt, group2_121560bp.txt"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read captured standard output together with the stage log and the named files.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics",
          "doc": "Read standard error and the exit status.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "tours",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Signed contig tours",
          "doc": "Read the ordered contig IDs and strands from each final .tour file.",
          "outputBinding": {
            "glob": "final_tours/*.tour"
          }
        },
        {
          "id": "stage_log",
          "type": "File",
          "label": "Sorting log",
          "doc": "Read ordering and optimization messages.",
          "outputBinding": {
            "glob": "HapHiC_sort.log"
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
          "doc": "Read captured standard output together with the stage log and the named files."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read captured diagnostics together with the process exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "Other native options: --skip_fast_sort, --flanking_region, --density_cal_method, --confidence_cutoff, --skip_allhic, --skipGA, --mutprob, --ngen, --npop, --seed, --processes, --verbose. See this release's sort help."
        ],
        "missingOutputs": [],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Checked the pinned R2 launcher, native help or source attached to this form."
          ],
          "evidence": "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/sort/stdout"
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
                "input": "fasta"
              },
              {
                "input": "ht_links"
              },
              {
                "input": "clm_marker"
              },
              {
                "input": "groups"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "nonempty-groups",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "groups"
              },
              "min": 1
            },
            "doc": "Supply at least one file in native argument order.",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/sort/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_sort.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "single",
            "label": "Order the quick-view group",
            "doc": "Pass the single group and the actual HT links, then collect its signed tour.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              },
              {
                "input": "ht_links"
              },
              {
                "input": "clm_marker"
              },
              {
                "input": "groups"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "ht_links"
              },
              {
                "input": "clm_marker"
              },
              {
                "input": "groups"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Pass the single group and the actual HT links, then collect its signed tour.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "ht_links"
                    },
                    "value": {
                      "class": "File",
                      "location": "HT_links.pkl"
                    }
                  },
                  {
                    "ref": {
                      "input": "clm_marker"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "groups"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "group1_245280bp.txt"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-single",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ht_links"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "clm_marker"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "groups"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/sort/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_sort.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "tours",
              "stage_log"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/sort/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_sort.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read captured standard output together with the stage log and the named files.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/sort/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_sort.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read captured diagnostics together with the process exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/sort/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_sort.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "tours",
            "label": "Signed contig tours",
            "doc": "Read the ordered contig IDs and strands from each final .tour file.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/sort/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_sort.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "stage_log",
            "label": "Sorting log",
            "doc": "Read ordering and optimization messages.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/sort/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_sort.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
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
      "id": "#build",
      "class": "CommandLineTool",
      "label": "Build scaffold FASTA and AGP layouts",
      "doc": "Combine ordered and oriented tours with the draft sequences. With no correction, use the very same FASTA file twice. After correction, supply the corrected FASTA first, the original FASTA second, and the matching corrected-contig list.",
      "baseCommand": [
        "taf-haphic",
        "haphic",
        "build"
      ],
      "inputs": [
        {
          "id": "fasta",
          "label": "Assembly FASTA",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the draft sequences and their contig names.\nValue: A FASTA with distinct contig identifiers.\nIf omitted: This positional argument is required.\nConditions: Use the matching corrected assembly from cluster when correction was enabled.\nExample: contacts.fa"
        },
        {
          "id": "raw_fasta",
          "label": "Original draft FASTA",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Preserve the original contig coordinates for the raw AGP and visualization script.\nValue: The uncorrected FASTA.\nIf omitted: This positional argument is required.\nConditions: When no correction list is supplied the native command requires the two FASTA paths to be identical.\nExample: contacts.fa"
        },
        {
          "id": "alignments",
          "label": "Visualization alignments",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use the alignment location when writing the visualization recipe.\nValue: A BAM file or the alignments.bed emitted by cluster for pairs input.\nIf omitted: This positional argument is required.\nConditions: The generated recipe is a separate step; this form returns the script.\nExample: alignments.bed"
        },
        {
          "id": "tours",
          "label": "Signed tour files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Build each scaffold in the signed contig order.\nValue: One or more .tour files from final_tours.\nIf omitted: This positional argument is required.\nConditions: Each contig can occur once. A repeated contig in the tours causes build to fail.\nExample: group1_123720bp.tour, group2_121560bp.tour"
        },
        {
          "id": "corrected_ctgs",
          "label": "Corrected contig list",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--corrected_ctgs",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Map the corrected FASTA back to original coordinates.\nValue: The corrected_ctgs.txt produced by the same correction run.\nIf omitted: The native command requires the same FASTA path for both positional inputs.\nConditions: Supply this file when the FASTA paths differ, including when a correction run found no breaks and the list is empty.\nExample: corrected_ctgs.txt",
          "taffish:cli": {
            "origin": "local",
            "long": "--corrected_ctgs"
          }
        },
        {
          "id": "gap",
          "label": "Gap length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--Ns"
          },
          "doc": "Purpose: Insert this many N bases between adjacent tour entries.\nValue: An integer number of bases.\nIf omitted: Each default gap has 100 bases.\nConditions: The selected length is used in the AGP and the FASTA.\nExample: 7",
          "taffish:cli": {
            "origin": "local",
            "long": "--Ns"
          }
        },
        {
          "id": "max_width",
          "label": "FASTA line width",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--max_width"
          },
          "doc": "Purpose: Wrap scaffold sequence at this many bases per line.\nValue: A positive integer number of bases.\nIf omitted: The native line width is 60.\nConditions: This affects FASTA line breaks only.\nExample: 64",
          "taffish:cli": {
            "origin": "local",
            "long": "--max_width"
          }
        },
        {
          "id": "sort_by_input",
          "label": "Keep tour argument order",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--sort_by_input"
          },
          "doc": "Purpose: Use the order of the input tours for output scaffolds.\nValue: A switch without a following value.\nIf omitted: Scaffolds are ordered by length.\nConditions: Keep the File array in the desired order.\nExample: Enable --sort_by_input.",
          "taffish:cli": {
            "origin": "local",
            "long": "--sort_by_input"
          }
        },
        {
          "id": "keep_letter_case",
          "label": "Preserve sequence letter case",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--keep_letter_case"
          },
          "doc": "Purpose: Retain the original uppercase or lowercase bases in the sequence.\nValue: A switch without a following value.\nIf omitted: The native writer uses uppercase.\nConditions: This matters for soft-masked sequences.\nExample: Enable --keep_letter_case.",
          "taffish:cli": {
            "origin": "local",
            "long": "--keep_letter_case"
          }
        },
        {
          "id": "prefix",
          "label": "Assembly filename prefix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--prefix",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Name the processed and raw AGP layouts and their FASTA.\nValue: A relative prefix in the working directory.\nIf omitted: The native prefix is scaffolds.\nConditions: Use a simple prefix so the outputs match the collected paths.\nExample: ordered",
          "taffish:cli": {
            "origin": "local",
            "long": "--prefix"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read captured standard output together with the stage log and the named files.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics",
          "doc": "Read standard error and the exit status.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "layouts",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Assembly layouts",
          "doc": "The .agp uses assembly coordinates and .raw.agp retains the original coordinates.",
          "outputBinding": {
            "glob": "*.agp"
          }
        },
        {
          "id": "sequences",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Scaffold FASTA",
          "doc": "Scaffold sequences reconstructed from tours with the requested gap size.",
          "outputBinding": {
            "glob": "*.fa"
          }
        },
        {
          "id": "recipe",
          "type": "File",
          "label": "Visualization recipe",
          "doc": "Generated shell script for separate Juicebox preparation. Its paths refer to the native run environment.",
          "outputBinding": {
            "glob": "juicebox.sh"
          }
        },
        {
          "id": "stage_log",
          "type": "File",
          "label": "Assembly log",
          "doc": "Read FASTA and AGP generation messages.",
          "outputBinding": {
            "glob": "HapHiC_build.log"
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
          "doc": "Read captured standard output together with the stage log and the named files."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read captured diagnostics together with the process exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "FASTA and AGP patterns collect simple prefixes in the working directory. The application also accepts prefixes with directory components."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Checked the pinned R2 launcher, native help or source attached to this form."
          ],
          "evidence": "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/build/stdout"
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
                "input": "fasta"
              },
              {
                "input": "raw_fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "tours"
              },
              {
                "input": "corrected_ctgs"
              },
              {
                "input": "gap"
              },
              {
                "input": "max_width"
              },
              {
                "input": "sort_by_input"
              },
              {
                "input": "keep_letter_case"
              },
              {
                "input": "prefix"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "nonempty-tours",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "tours"
              },
              "min": 1
            },
            "doc": "Supply at least one file in native argument order.",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/build/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_build.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "raw",
            "label": "Build from the original assembly",
            "doc": "Supply the same FASTA twice and one tour per group.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              },
              {
                "input": "raw_fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "tours"
              },
              {
                "input": "corrected_ctgs"
              },
              {
                "input": "gap"
              },
              {
                "input": "max_width"
              },
              {
                "input": "sort_by_input"
              },
              {
                "input": "keep_letter_case"
              },
              {
                "input": "prefix"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "raw_fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "tours"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the same FASTA twice and one tour per group.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "raw_fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "tours"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "group1_123720bp.tour"
                      },
                      {
                        "class": "File",
                        "location": "group2_121560bp.tour"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-raw",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "raw_fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignments"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tours"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "corrected_ctgs"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/build/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_build.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "layouts",
              "sequences",
              "recipe",
              "stage_log"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/build/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_build.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "ordered",
            "label": "Choose scaffold order and gap length",
            "doc": "Use the groups in reverse input order and collect ordered.fa with 7-base gaps and 64-base lines.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              },
              {
                "input": "raw_fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "tours"
              },
              {
                "input": "gap"
              },
              {
                "input": "max_width"
              },
              {
                "input": "sort_by_input"
              },
              {
                "input": "prefix"
              },
              {
                "input": "corrected_ctgs"
              },
              {
                "input": "keep_letter_case"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "raw_fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "tours"
              },
              {
                "input": "gap"
              },
              {
                "input": "max_width"
              },
              {
                "input": "sort_by_input"
              },
              {
                "input": "prefix"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the groups in reverse input order and collect ordered.fa with 7-base gaps and 64-base lines.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "raw_fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "alignments.bed"
                    }
                  },
                  {
                    "ref": {
                      "input": "tours"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "group2_121560bp.tour"
                      },
                      {
                        "class": "File",
                        "location": "group1_123720bp.tour"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "gap"
                    },
                    "value": 7
                  },
                  {
                    "ref": {
                      "input": "max_width"
                    },
                    "value": 64
                  },
                  {
                    "ref": {
                      "input": "sort_by_input"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "ordered"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-ordered",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "raw_fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignments"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tours"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "sort_by_input"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "corrected_ctgs"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/build/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_build.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "layouts",
              "sequences",
              "recipe",
              "stage_log"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/build/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_build.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "corrected",
            "label": "Build after contig correction",
            "doc": "Supply the corrected assembly, the distinct original path and the correction list from the same run.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              },
              {
                "input": "raw_fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "tours"
              },
              {
                "input": "corrected_ctgs"
              },
              {
                "input": "gap"
              },
              {
                "input": "max_width"
              },
              {
                "input": "sort_by_input"
              },
              {
                "input": "keep_letter_case"
              },
              {
                "input": "prefix"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "raw_fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "tours"
              },
              {
                "input": "corrected_ctgs"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the corrected assembly, the distinct original path and the correction list from the same run.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "corrected_asm.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "raw_fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "tours"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "group1_123720bp.tour"
                      },
                      {
                        "class": "File",
                        "location": "group2_121560bp.tour"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "corrected_ctgs"
                    },
                    "value": {
                      "class": "File",
                      "location": "corrected_ctgs.txt"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-corrected",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "raw_fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignments"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tours"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "corrected_ctgs"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/build/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_build.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "layouts",
              "sequences",
              "recipe",
              "stage_log"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/build/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_build.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "softmask",
            "label": "Preserve soft-masked bases",
            "doc": "Use a mixed-case FASTA in both positions and retain its lowercase bases in the scaffold sequence.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              },
              {
                "input": "raw_fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "tours"
              },
              {
                "input": "keep_letter_case"
              },
              {
                "input": "corrected_ctgs"
              },
              {
                "input": "gap"
              },
              {
                "input": "max_width"
              },
              {
                "input": "sort_by_input"
              },
              {
                "input": "prefix"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "raw_fasta"
              },
              {
                "input": "alignments"
              },
              {
                "input": "tours"
              },
              {
                "input": "keep_letter_case"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a mixed-case FASTA in both positions and retain its lowercase bases in the scaffold sequence.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "masked.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "raw_fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "masked.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "tours"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "group1_123720bp.tour"
                      },
                      {
                        "class": "File",
                        "location": "group2_121560bp.tour"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "keep_letter_case"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-softmask",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "raw_fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignments"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tours"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "keep_letter_case"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "corrected_ctgs"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/build/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_build.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "layouts",
              "sequences",
              "recipe",
              "stage_log"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/build/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_build.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read captured standard output together with the stage log and the named files.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/build/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_build.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read captured diagnostics together with the process exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/build/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_build.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "layouts",
            "label": "Assembly layouts",
            "doc": "The .agp uses assembly coordinates and .raw.agp retains the original coordinates.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/build/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_build.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "sequences",
            "label": "Scaffold FASTA",
            "doc": "Scaffold sequences reconstructed from tours with the requested gap size.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/build/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_build.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "recipe",
            "label": "Visualization recipe",
            "doc": "Generated shell script for separate Juicebox preparation. Its paths refer to the native run environment.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/build/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_build.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "stage_log",
            "label": "Assembly log",
            "doc": "Read FASTA and AGP generation messages.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/build/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_build.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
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
      "id": "#plot",
      "class": "CommandLineTool",
      "label": "Draw a scaffold contact map",
      "doc": "Project Hi-C contacts onto the raw AGP. Read a BAM, pairs file or a matrix saved by a previous run on the same layout. When reusing a matrix, keep the original bin size, minimum scaffold length and scaffold selection.",
      "baseCommand": [
        "taf-haphic",
        "haphic",
        "plot"
      ],
      "inputs": [
        {
          "id": "agp",
          "label": "Scaffold layout",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Project the input contigs into their scaffold coordinates.\nValue: The matching scaffolds.raw.agp with component IDs found in the contacts.\nIf omitted: This positional argument is required.\nConditions: For matrix reuse retain the same layout and selection.\nExample: scaffolds.raw.agp"
        },
        {
          "id": "alignments",
          "label": "Contacts or saved matrix",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply raw contacts or redraw a previously computed map.\nValue: A .bam, .pairs, .pairs.gz, or this release's own contact_matrix.pkl.\nIf omitted: This positional argument is required.\nConditions: A changed bin size, minimum length or selection is rejected for a saved matrix.\nExample: contacts.pairs"
        },
        {
          "id": "bin_size",
          "label": "Contact bin size",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--bin_size"
          },
          "doc": "Purpose: Set the number of kilobases represented by each matrix bin.\nValue: An integer number of kilobases.\nIf omitted: The native size is 500 kbp.\nConditions: Match the previous value when reusing a saved matrix.\nExample: 10",
          "taffish:cli": {
            "origin": "local",
            "long": "--bin_size"
          }
        },
        {
          "id": "min_len",
          "label": "Minimum scaffold length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--min_len"
          },
          "doc": "Purpose: Limit the plot to scaffolds at least this long.\nValue: An integer number of megabases.\nIf omitted: The native minimum is 1 Mb.\nConditions: Use zero for the small test scaffolds. An explicit scaffold selection overrides this cutoff for raw input.\nExample: 0",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_len"
          }
        },
        {
          "id": "normalization",
          "label": "Map normalization",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "KR",
                "log10",
                "none"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--normalization"
          },
          "doc": "Purpose: Transform contact counts for display.\nValue: KR, log10 or none.\nIf omitted: The native method is KR.\nConditions: Changing the visualization transform permits reuse of the same raw matrix.\nExample: none",
          "taffish:cli": {
            "origin": "local",
            "long": "--normalization"
          }
        },
        {
          "id": "origin",
          "label": "Heatmap origin",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "bottom_left",
                "top_left",
                "bottom_right",
                "top_right"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--origin"
          },
          "doc": "Purpose: Select the corner used as the coordinate origin.\nValue: One of the four named corners.\nIf omitted: The native origin is bottom_left.\nConditions: This affects the visualization orientation.\nExample: top_right",
          "taffish:cli": {
            "origin": "local",
            "long": "--origin"
          }
        },
        {
          "id": "separate_plots",
          "label": "Add per-scaffold plots",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--separate_plots"
          },
          "doc": "Purpose: Write a second figure showing each scaffold separately.\nValue: A switch without a following value.\nIf omitted: Only the combined contact map is drawn.\nConditions: Set ncols to arrange the individual panels.\nExample: Enable --separate_plots.",
          "taffish:cli": {
            "origin": "local",
            "long": "--separate_plots"
          }
        },
        {
          "id": "ncols",
          "label": "Separate plot columns",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--ncols"
          },
          "doc": "Purpose: Choose how many per-scaffold panels appear in a row.\nValue: An integer count of columns.\nIf omitted: The native count is 5.\nConditions: This setting applies to per-scaffold plots.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "long": "--ncols"
          }
        },
        {
          "id": "output_format",
          "label": "Figure format",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "tiff",
                "svg",
                "jpg",
                "png",
                "jpeg",
                "pdf"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--output_format"
          },
          "doc": "Purpose: Write the contact map in the selected format.\nValue: tiff, svg, jpg, png, jpeg or pdf.\nIf omitted: The default is PDF.\nConditions: Both combined and separate figures use this format.\nExample: png",
          "taffish:cli": {
            "origin": "local",
            "long": "--output_format"
          }
        },
        {
          "id": "prefix",
          "label": "Figure filename prefix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--prefix",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Prepend text to the contact map and per-scaffold plot filenames.\nValue: A relative filename prefix.\nIf omitted: The native names start with contact_map and separate_plots.\nConditions: The matrix has the fixed name contact_matrix.pkl.\nExample: demo_",
          "taffish:cli": {
            "origin": "local",
            "long": "--prefix"
          }
        },
        {
          "id": "threads",
          "label": "BAM reader threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--threads"
          },
          "doc": "Purpose: Set parallel decompression for BAM input.\nValue: An integer count of reader threads.\nIf omitted: The native default is 8.\nConditions: This option targets BAM input; pairs input is read separately.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--threads"
          }
        },
        {
          "id": "specified_scaffolds",
          "label": "Scaffolds to plot, in display order",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--specified_scaffolds",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Draw the selected scaffolds in the order supplied.\nValue: One scaffold ID, or several AGP object IDs separated by commas.\nIf omitted: HapHiC follows AGP order and uses the minimum length setting.\nConditions: Use exact IDs from the AGP. Explicit selection bypasses the length filter when constructing a matrix. When loading a saved matrix, the selection text, bin size and minimum length must match the settings used to create it.\nExample: group2,group1",
          "taffish:cli": {
            "origin": "local",
            "long": "--specified_scaffolds"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read captured standard output together with the stage log and the named files.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics",
          "doc": "Read standard error and the exit status.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "figures",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Contact maps",
          "doc": "Combined heatmap plus the per-scaffold figure if requested.",
          "outputBinding": {
            "glob": [
              "*contact_map.pdf",
              "*contact_map.png",
              "*contact_map.jpg",
              "*contact_map.jpeg",
              "*contact_map.svg",
              "*contact_map.tiff",
              "*separate_plots.pdf",
              "*separate_plots.png",
              "*separate_plots.jpg",
              "*separate_plots.jpeg",
              "*separate_plots.svg",
              "*separate_plots.tiff"
            ]
          }
        },
        {
          "id": "matrix",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Raw contact matrix",
          "doc": "Raw contacts produce contact_matrix.pkl. Reusing a saved matrix produces figures without a new matrix.",
          "outputBinding": {
            "glob": "contact_matrix.pkl"
          }
        },
        {
          "id": "stage_log",
          "type": "File",
          "label": "Plot log",
          "doc": "Read the AGP parsing, matrix and plotting messages.",
          "outputBinding": {
            "glob": "HapHiC_plot.log"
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
          "doc": "Read captured standard output together with the stage log and the named files."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read captured diagnostics together with the process exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Other native options: --data_type, --cmap, --vmax_coef, --manual_vmax, --border_style, --gridline_color, --gridline_style, --gridline_width, --outline_color, --outline_style, --outline_width, --figure_width, --figure_height, --tick_label_size, --title_size, --tick_label_size_separate_plots, --title_size_separate_plots. See this release's plot help."
        ],
        "missingOutputs": [
          "Custom prefixes containing a directory need a separate figure collection path."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Checked the pinned R2 launcher, native help or source attached to this form."
          ],
          "evidence": "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/plot/stdout"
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
                "input": "agp"
              },
              {
                "input": "alignments"
              },
              {
                "input": "bin_size"
              },
              {
                "input": "min_len"
              },
              {
                "input": "normalization"
              },
              {
                "input": "origin"
              },
              {
                "input": "separate_plots"
              },
              {
                "input": "ncols"
              },
              {
                "input": "output_format"
              },
              {
                "input": "prefix"
              },
              {
                "input": "threads"
              },
              {
                "input": "specified_scaffolds"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "pairs",
            "label": "Plot pairs and individual scaffolds",
            "doc": "Plot pairs and individual scaffolds. Retain the matching assembly and matrix settings.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "agp"
              },
              {
                "input": "alignments"
              },
              {
                "input": "min_len"
              },
              {
                "input": "bin_size"
              },
              {
                "input": "normalization"
              },
              {
                "input": "threads"
              },
              {
                "input": "prefix"
              },
              {
                "input": "separate_plots"
              },
              {
                "input": "output_format"
              },
              {
                "input": "ncols"
              },
              {
                "input": "origin"
              }
            ],
            "common": [
              {
                "input": "agp"
              },
              {
                "input": "alignments"
              },
              {
                "input": "min_len"
              },
              {
                "input": "bin_size"
              },
              {
                "input": "normalization"
              },
              {
                "input": "threads"
              },
              {
                "input": "prefix"
              },
              {
                "input": "separate_plots"
              },
              {
                "input": "output_format"
              },
              {
                "input": "ncols"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Plot pairs and individual scaffolds. Retain the matching assembly and matrix settings.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "agp"
                    },
                    "value": {
                      "class": "File",
                      "location": "scaffolds.raw.agp"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.pairs"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_len"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "bin_size"
                    },
                    "value": 10
                  },
                  {
                    "ref": {
                      "input": "normalization"
                    },
                    "value": "none"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "demo_"
                  },
                  {
                    "ref": {
                      "input": "separate_plots"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "output_format"
                    },
                    "value": "png"
                  },
                  {
                    "ref": {
                      "input": "ncols"
                    },
                    "value": 2
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-pairs",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "agp"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignments"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "separate_plots"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/plot/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_plot.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "figures",
              "matrix",
              "stage_log"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/plot/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_plot.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "bam",
            "label": "Plot contacts from BAM",
            "doc": "Plot contacts from BAM. Retain the matching assembly and matrix settings.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "agp"
              },
              {
                "input": "alignments"
              },
              {
                "input": "min_len"
              },
              {
                "input": "bin_size"
              },
              {
                "input": "normalization"
              },
              {
                "input": "threads"
              },
              {
                "input": "origin"
              },
              {
                "input": "separate_plots"
              },
              {
                "input": "ncols"
              },
              {
                "input": "output_format"
              },
              {
                "input": "prefix"
              }
            ],
            "common": [
              {
                "input": "agp"
              },
              {
                "input": "alignments"
              },
              {
                "input": "min_len"
              },
              {
                "input": "bin_size"
              },
              {
                "input": "normalization"
              },
              {
                "input": "threads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Plot contacts from BAM. Retain the matching assembly and matrix settings.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "agp"
                    },
                    "value": {
                      "class": "File",
                      "location": "scaffolds.raw.agp"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_len"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "bin_size"
                    },
                    "value": 10
                  },
                  {
                    "ref": {
                      "input": "normalization"
                    },
                    "value": "none"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-bam",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "agp"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignments"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/plot/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_plot.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "figures",
              "matrix",
              "stage_log"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/plot/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_plot.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "compressed",
            "label": "Plot compressed pairs",
            "doc": "Plot compressed pairs. Retain the matching assembly and matrix settings.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "agp"
              },
              {
                "input": "alignments"
              },
              {
                "input": "min_len"
              },
              {
                "input": "bin_size"
              },
              {
                "input": "normalization"
              },
              {
                "input": "threads"
              },
              {
                "input": "output_format"
              },
              {
                "input": "prefix"
              },
              {
                "input": "origin"
              },
              {
                "input": "separate_plots"
              },
              {
                "input": "ncols"
              }
            ],
            "common": [
              {
                "input": "agp"
              },
              {
                "input": "alignments"
              },
              {
                "input": "min_len"
              },
              {
                "input": "bin_size"
              },
              {
                "input": "normalization"
              },
              {
                "input": "threads"
              },
              {
                "input": "output_format"
              },
              {
                "input": "prefix"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Plot compressed pairs. Retain the matching assembly and matrix settings.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "agp"
                    },
                    "value": {
                      "class": "File",
                      "location": "scaffolds.raw.agp"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.pairs.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_len"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "bin_size"
                    },
                    "value": 10
                  },
                  {
                    "ref": {
                      "input": "normalization"
                    },
                    "value": "none"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "output_format"
                    },
                    "value": "svg"
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "compressed_"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-compressed",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "agp"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignments"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/plot/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_plot.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "figures",
              "matrix",
              "stage_log"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/plot/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_plot.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "saved",
            "label": "Redraw a saved matrix",
            "doc": "Redraw a saved matrix. Retain the matching assembly and matrix settings.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "agp"
              },
              {
                "input": "alignments"
              },
              {
                "input": "min_len"
              },
              {
                "input": "bin_size"
              },
              {
                "input": "normalization"
              },
              {
                "input": "origin"
              },
              {
                "input": "prefix"
              },
              {
                "input": "output_format"
              },
              {
                "input": "separate_plots"
              },
              {
                "input": "ncols"
              },
              {
                "input": "threads"
              }
            ],
            "common": [
              {
                "input": "agp"
              },
              {
                "input": "alignments"
              },
              {
                "input": "min_len"
              },
              {
                "input": "bin_size"
              },
              {
                "input": "normalization"
              },
              {
                "input": "origin"
              },
              {
                "input": "prefix"
              },
              {
                "input": "output_format"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Redraw a saved matrix. Retain the matching assembly and matrix settings.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "agp"
                    },
                    "value": {
                      "class": "File",
                      "location": "scaffolds.raw.agp"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "contact_matrix.pkl"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_len"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "bin_size"
                    },
                    "value": 10
                  },
                  {
                    "ref": {
                      "input": "normalization"
                    },
                    "value": "log10"
                  },
                  {
                    "ref": {
                      "input": "origin"
                    },
                    "value": "top_right"
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "cached_"
                  },
                  {
                    "ref": {
                      "input": "output_format"
                    },
                    "value": "svg"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-saved",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "agp"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignments"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/plot/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_plot.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "figures",
              "stage_log"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/plot/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_plot.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "select",
            "label": "Plot named scaffolds from raw contacts",
            "doc": "Read the AGP object names and the original pairs, choose one scaffold, and read its selected raw matrix and heatmap. The small example still includes group2 with a 10 Mb minimum because an explicit selection overrides length filtering.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "agp"
              },
              {
                "input": "alignments"
              },
              {
                "input": "bin_size"
              },
              {
                "input": "min_len"
              },
              {
                "input": "normalization"
              },
              {
                "input": "output_format"
              },
              {
                "input": "prefix"
              },
              {
                "input": "threads"
              },
              {
                "input": "specified_scaffolds"
              }
            ],
            "common": [
              {
                "input": "agp"
              },
              {
                "input": "alignments"
              },
              {
                "input": "bin_size"
              },
              {
                "input": "min_len"
              },
              {
                "input": "normalization"
              },
              {
                "input": "output_format"
              },
              {
                "input": "prefix"
              },
              {
                "input": "threads"
              },
              {
                "input": "specified_scaffolds"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the AGP object names and the original pairs, choose one scaffold, and read its selected raw matrix and heatmap. The small example still includes group2 with a 10 Mb minimum because an explicit selection overrides length filtering.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "agp"
                    },
                    "value": {
                      "class": "File",
                      "location": "scaffolds.raw.agp"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.pairs"
                    }
                  },
                  {
                    "ref": {
                      "input": "bin_size"
                    },
                    "value": 10
                  },
                  {
                    "ref": {
                      "input": "min_len"
                    },
                    "value": 10
                  },
                  {
                    "ref": {
                      "input": "normalization"
                    },
                    "value": "none"
                  },
                  {
                    "ref": {
                      "input": "output_format"
                    },
                    "value": "svg"
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "view_"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "specified_scaffolds"
                    },
                    "value": "group2"
                  }
                ]
              },
              {
                "key": "reverse",
                "doc": "List group2 before group1 to plot both in that order.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "agp"
                    },
                    "value": {
                      "class": "File",
                      "location": "scaffolds.raw.agp"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "contacts.pairs"
                    }
                  },
                  {
                    "ref": {
                      "input": "bin_size"
                    },
                    "value": 10
                  },
                  {
                    "ref": {
                      "input": "min_len"
                    },
                    "value": 10
                  },
                  {
                    "ref": {
                      "input": "normalization"
                    },
                    "value": "none"
                  },
                  {
                    "ref": {
                      "input": "output_format"
                    },
                    "value": "svg"
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "view_"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "specified_scaffolds"
                    },
                    "value": "group2,group1"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-select",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "agp"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignments"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "specified_scaffolds"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/plot/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_plot.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/plot-selection-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "figures",
              "matrix",
              "stage_log"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/plot/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_plot.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/plot-selection-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "redraw-selection",
            "label": "Redraw a saved selection",
            "doc": "Use the matrix generated from group2 in the preceding selection example. Match the original selection, minimum length and bin size. Read the new heatmap and log. The matrix remains in its original file.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "agp"
              },
              {
                "input": "alignments"
              },
              {
                "input": "bin_size"
              },
              {
                "input": "min_len"
              },
              {
                "input": "normalization"
              },
              {
                "input": "output_format"
              },
              {
                "input": "prefix"
              },
              {
                "input": "threads"
              },
              {
                "input": "specified_scaffolds"
              }
            ],
            "common": [
              {
                "input": "agp"
              },
              {
                "input": "alignments"
              },
              {
                "input": "bin_size"
              },
              {
                "input": "min_len"
              },
              {
                "input": "normalization"
              },
              {
                "input": "output_format"
              },
              {
                "input": "prefix"
              },
              {
                "input": "threads"
              },
              {
                "input": "specified_scaffolds"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the matrix generated from group2 in the preceding selection example. Match the original selection, minimum length and bin size. Read the new heatmap and log. The matrix remains in its original file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "agp"
                    },
                    "value": {
                      "class": "File",
                      "location": "scaffolds.raw.agp"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "selected.contacts.pkl"
                    }
                  },
                  {
                    "ref": {
                      "input": "bin_size"
                    },
                    "value": 10
                  },
                  {
                    "ref": {
                      "input": "min_len"
                    },
                    "value": 10
                  },
                  {
                    "ref": {
                      "input": "normalization"
                    },
                    "value": "none"
                  },
                  {
                    "ref": {
                      "input": "output_format"
                    },
                    "value": "svg"
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "view_"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "specified_scaffolds"
                    },
                    "value": "group2"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-redraw-selection",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "agp"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignments"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "specified_scaffolds"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/plot/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_plot.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/plot-selection-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "figures",
              "stage_log"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/plot/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_plot.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/plot-selection-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read captured standard output together with the stage log and the named files.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/plot/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_plot.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read captured diagnostics together with the process exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/plot/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_plot.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "figures",
            "label": "Contact maps",
            "doc": "Combined heatmap plus the per-scaffold figure if requested.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/plot/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_plot.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "matrix",
            "label": "Raw contact matrix",
            "doc": "Raw contacts produce contact_matrix.pkl. Reusing a saved matrix produces figures without a new matrix.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/plot/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_plot.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "stage_log",
            "label": "Plot log",
            "doc": "Read the AGP parsing, matrix and plotting messages.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/menu/plot/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/scripts/HapHiC_plot.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/stage-readback-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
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
      "id": "#filter-rust",
      "class": "CommandLineTool",
      "label": "Filter paired alignments with filter_bam",
      "doc": "Read adjacent mates from a BAM and return the surviving pairs as SAM on standard output. The Rust and Python implementations have different option spellings.",
      "baseCommand": [
        "taf-haphic",
        "filter_bam"
      ],
      "inputs": [
        {
          "id": "bam",
          "label": "Paired alignments",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read neighbouring records belonging to the same pair.\nValue: A name-sorted BAM or a BAM already arranged by read pair.\nIf omitted: This positional argument is required.\nConditions: Do not use coordinate order. The singleton example has one unpaired read between complete pairs.\nExample: filter-example.bam"
        },
        {
          "id": "mapq",
          "label": "Minimum mapping quality",
          "type": "int",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2
          },
          "doc": "Purpose: Set the inclusive MAPQ cutoff for the pair.\nValue: An integer mapping-quality value.\nIf omitted: This positional argument is required.\nConditions: By default both mates must reach this value. Enabling the one-end switch admits a pair when either mate qualifies.\nExample: 30"
        },
        {
          "id": "either",
          "label": "Allow either mate to qualify",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--single-end-mapq-filtering"
          },
          "doc": "Purpose: Keep a pair when at least one mate reaches the mapping-quality threshold.\nValue: A switch without a following value.\nIf omitted: Both mates must reach the threshold.\nConditions: With a threshold of 30 a pair scoring 29 and 50 passes in this mode.\nExample: Enable --single-end-mapq-filtering.",
          "taffish:cli": {
            "origin": "local",
            "long": "--single-end-mapq-filtering"
          }
        },
        {
          "id": "nm",
          "label": "Edit-distance cutoff",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--nm"
          },
          "doc": "Purpose: Remove pairs with an NM tag meeting or exceeding the selected positive cutoff on either mate.\nValue: An integer edit-distance cutoff.\nIf omitted: The edit-distance filter is disabled.\nConditions: For cutoff 3 the test retains NM 2 and removes NM 3. Supply BAM alignments carrying integer NM tags.\nExample: 3",
          "taffish:cli": {
            "origin": "local",
            "long": "--nm"
          }
        },
        {
          "id": "duplicates",
          "label": "Remove marked duplicates",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--remove-dup"
          },
          "doc": "Purpose: Exclude alignments marked as PCR duplicates.\nValue: A switch without a following value.\nIf omitted: Marked duplicates can pass the other filters.\nConditions: Input records must already carry the duplicate flag; the tool does not discover duplicates.\nExample: Enable --remove-dup.",
          "taffish:cli": {
            "origin": "local",
            "long": "--remove-dup"
          }
        },
        {
          "id": "singletons",
          "label": "Skip unpaired records",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--remove-singletons"
          },
          "doc": "Purpose: Pass over orphan records between complete pairs.\nValue: A switch without a following value.\nIf omitted: An internal orphan encountered between pairs causes an error.\nConditions: Complete name-adjacent pairs continue through the quality filter.\nExample: Enable --remove-singletons.",
          "taffish:cli": {
            "origin": "local",
            "long": "--remove-singletons"
          }
        },
        {
          "id": "threads",
          "label": "Reader threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--threads"
          },
          "doc": "Purpose: Set the number of BAM reader threads.\nValue: An integer thread count.\nIf omitted: The native reader requests 8 threads.\nConditions: This changes decompression parallelism.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--threads"
          }
        }
      ],
      "stdout": "filtered.sam",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "SAM header and alignment records for pairs passing the selected filters.",
          "outputBinding": {
            "glob": "filtered.sam"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics",
          "doc": "Read standard error and the exit status.",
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
          "doc": "SAM header and alignment records for pairs passing the selected filters."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read captured diagnostics together with the process exit status."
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
            "Checked the pinned R2 launcher, native help or source attached to this form."
          ],
          "evidence": "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/filter/filter_bam/stdout"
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
                "input": "bam"
              },
              {
                "input": "mapq"
              },
              {
                "input": "either"
              },
              {
                "input": "nm"
              },
              {
                "input": "duplicates"
              },
              {
                "input": "singletons"
              },
              {
                "input": "threads"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "both",
            "label": "Require both mates to qualify",
            "doc": "Use the inclusive threshold on both mates. Read the retained pair records in filtered.sam.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "bam"
              },
              {
                "input": "mapq"
              },
              {
                "input": "threads"
              },
              {
                "input": "either"
              },
              {
                "input": "nm"
              },
              {
                "input": "duplicates"
              },
              {
                "input": "singletons"
              }
            ],
            "common": [
              {
                "input": "bam"
              },
              {
                "input": "mapq"
              },
              {
                "input": "threads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the inclusive threshold on both mates. Read the retained pair records in filtered.sam.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": {
                      "class": "File",
                      "location": "filter-example.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "mapq"
                    },
                    "value": 30
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-both",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "bam"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "mapq"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "either"
                        },
                        "value": true
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/filter/filter_bam/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/filter_bam.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/filter-cases-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/filter/filter_bam/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/filter_bam.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/filter-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "either",
            "label": "Allow a single qualifying mate",
            "doc": "A pair scoring 29 and 50 passes the threshold of 30. Read the retained pair records in filtered.sam.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "bam"
              },
              {
                "input": "mapq"
              },
              {
                "input": "threads"
              },
              {
                "input": "either"
              },
              {
                "input": "nm"
              },
              {
                "input": "duplicates"
              },
              {
                "input": "singletons"
              }
            ],
            "common": [
              {
                "input": "bam"
              },
              {
                "input": "mapq"
              },
              {
                "input": "threads"
              },
              {
                "input": "either"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "A pair scoring 29 and 50 passes the threshold of 30. Read the retained pair records in filtered.sam.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": {
                      "class": "File",
                      "location": "filter-example.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "mapq"
                    },
                    "value": 30
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "either"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-either",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "bam"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "mapq"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "either"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/filter/filter_bam/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/filter_bam.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/filter-cases-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/filter/filter_bam/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/filter_bam.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/filter-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "edit",
            "label": "Filter by edit distance",
            "doc": "Keep NM values below 3 on both mates. Read the retained pair records in filtered.sam.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "bam"
              },
              {
                "input": "mapq"
              },
              {
                "input": "threads"
              },
              {
                "input": "nm"
              },
              {
                "input": "either"
              },
              {
                "input": "duplicates"
              },
              {
                "input": "singletons"
              }
            ],
            "common": [
              {
                "input": "bam"
              },
              {
                "input": "mapq"
              },
              {
                "input": "threads"
              },
              {
                "input": "nm"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Keep NM values below 3 on both mates. Read the retained pair records in filtered.sam.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": {
                      "class": "File",
                      "location": "filter-example.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "mapq"
                    },
                    "value": 30
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "nm"
                    },
                    "value": 3
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-edit",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "bam"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "mapq"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "nm"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/filter/filter_bam/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/filter_bam.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/filter-cases-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/filter/filter_bam/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/filter_bam.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/filter-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "duplicates",
            "label": "Exclude marked pairs",
            "doc": "Discard pairs carrying the duplicate flag. Read the retained pair records in filtered.sam.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "bam"
              },
              {
                "input": "mapq"
              },
              {
                "input": "threads"
              },
              {
                "input": "duplicates"
              },
              {
                "input": "either"
              },
              {
                "input": "nm"
              },
              {
                "input": "singletons"
              }
            ],
            "common": [
              {
                "input": "bam"
              },
              {
                "input": "mapq"
              },
              {
                "input": "threads"
              },
              {
                "input": "duplicates"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Discard pairs carrying the duplicate flag. Read the retained pair records in filtered.sam.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": {
                      "class": "File",
                      "location": "filter-example.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "mapq"
                    },
                    "value": 30
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "duplicates"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-duplicates",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "bam"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "mapq"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "duplicates"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/filter/filter_bam/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/filter_bam.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/filter-cases-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/filter/filter_bam/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/filter_bam.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/filter-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "combined",
            "label": "Combine quality, edit and duplicate filters",
            "doc": "Require either mate to meet MAPQ, filter both NM tags and exclude marked duplicates. Read the retained pair records in filtered.sam.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "bam"
              },
              {
                "input": "mapq"
              },
              {
                "input": "threads"
              },
              {
                "input": "either"
              },
              {
                "input": "nm"
              },
              {
                "input": "duplicates"
              },
              {
                "input": "singletons"
              }
            ],
            "common": [
              {
                "input": "bam"
              },
              {
                "input": "mapq"
              },
              {
                "input": "threads"
              },
              {
                "input": "either"
              },
              {
                "input": "nm"
              },
              {
                "input": "duplicates"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Require either mate to meet MAPQ, filter both NM tags and exclude marked duplicates. Read the retained pair records in filtered.sam.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": {
                      "class": "File",
                      "location": "filter-example.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "mapq"
                    },
                    "value": 30
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "either"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "nm"
                    },
                    "value": 3
                  },
                  {
                    "ref": {
                      "input": "duplicates"
                    },
                    "value": true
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
                        "input": "bam"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "mapq"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "either"
                      },
                      "value": true
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "nm"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "duplicates"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/filter/filter_bam/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/filter_bam.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/filter-cases-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/filter/filter_bam/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/filter_bam.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/filter-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "singleton",
            "label": "Skip an internal orphan",
            "doc": "Discard the unpaired record and continue with the remaining complete pairs. Read the retained pair records in filtered.sam.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "bam"
              },
              {
                "input": "mapq"
              },
              {
                "input": "threads"
              },
              {
                "input": "singletons"
              },
              {
                "input": "either"
              },
              {
                "input": "nm"
              },
              {
                "input": "duplicates"
              }
            ],
            "common": [
              {
                "input": "bam"
              },
              {
                "input": "mapq"
              },
              {
                "input": "threads"
              },
              {
                "input": "singletons"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Discard the unpaired record and continue with the remaining complete pairs. Read the retained pair records in filtered.sam.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": {
                      "class": "File",
                      "location": "filter-orphan.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "mapq"
                    },
                    "value": 30
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "singletons"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-singleton",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "bam"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "mapq"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "singletons"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/filter/filter_bam/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/filter_bam.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/filter-cases-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/filter/filter_bam/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/filter_bam.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/filter-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "SAM header and alignment records for pairs passing the selected filters.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/filter/filter_bam/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/filter_bam.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/filter-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read captured diagnostics together with the process exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/filter/filter_bam/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/filter_bam.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/filter-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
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
      "id": "#filter-python",
      "class": "CommandLineTool",
      "label": "Filter paired alignments with filter_bam.py",
      "doc": "Read adjacent mates from a BAM and return the surviving pairs as SAM on standard output. The Rust and Python implementations have different option spellings.",
      "baseCommand": [
        "taf-haphic",
        "filter_bam.py"
      ],
      "inputs": [
        {
          "id": "bam",
          "label": "Paired alignments",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read neighbouring records belonging to the same pair.\nValue: A name-sorted BAM or a BAM already arranged by read pair.\nIf omitted: This positional argument is required.\nConditions: Do not use coordinate order. The singleton example has one unpaired read between complete pairs.\nExample: filter-example.bam"
        },
        {
          "id": "mapq",
          "label": "Minimum mapping quality",
          "type": "int",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2
          },
          "doc": "Purpose: Set the inclusive MAPQ cutoff for the pair.\nValue: An integer mapping-quality value.\nIf omitted: This positional argument is required.\nConditions: By default both mates must reach this value. Enabling the one-end switch admits a pair when either mate qualifies.\nExample: 30"
        },
        {
          "id": "either",
          "label": "Allow either mate to qualify",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--single_end_mapq_filtering"
          },
          "doc": "Purpose: Keep a pair when at least one mate reaches the mapping-quality threshold.\nValue: A switch without a following value.\nIf omitted: Both mates must reach the threshold.\nConditions: With a threshold of 30 a pair scoring 29 and 50 passes in this mode.\nExample: Enable --single_end_mapq_filtering.",
          "taffish:cli": {
            "origin": "local",
            "long": "--single_end_mapq_filtering"
          }
        },
        {
          "id": "nm",
          "label": "Edit-distance cutoff",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--NM"
          },
          "doc": "Purpose: Remove pairs with an NM tag meeting or exceeding the selected positive cutoff on either mate.\nValue: An integer edit-distance cutoff.\nIf omitted: The edit-distance filter is disabled.\nConditions: For cutoff 3 the test retains NM 2 and removes NM 3. Supply BAM alignments carrying integer NM tags.\nExample: 3",
          "taffish:cli": {
            "origin": "local",
            "long": "--NM"
          }
        },
        {
          "id": "duplicates",
          "label": "Remove marked duplicates",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--remove_dup"
          },
          "doc": "Purpose: Exclude alignments marked as PCR duplicates.\nValue: A switch without a following value.\nIf omitted: Marked duplicates can pass the other filters.\nConditions: Input records must already carry the duplicate flag; the tool does not discover duplicates.\nExample: Enable --remove_dup.",
          "taffish:cli": {
            "origin": "local",
            "long": "--remove_dup"
          }
        },
        {
          "id": "singletons",
          "label": "Skip unpaired records",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--remove_singletons"
          },
          "doc": "Purpose: Pass over orphan records between complete pairs.\nValue: A switch without a following value.\nIf omitted: An internal orphan encountered between pairs causes an error.\nConditions: Complete name-adjacent pairs continue through the quality filter.\nExample: Enable --remove_singletons.",
          "taffish:cli": {
            "origin": "local",
            "long": "--remove_singletons"
          }
        },
        {
          "id": "threads",
          "label": "Reader threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--threads"
          },
          "doc": "Purpose: Set the number of BAM reader threads.\nValue: An integer thread count.\nIf omitted: The native reader requests 8 threads.\nConditions: This changes decompression parallelism.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--threads"
          }
        }
      ],
      "stdout": "filtered.sam",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "SAM header and alignment records for pairs passing the selected filters.",
          "outputBinding": {
            "glob": "filtered.sam"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics",
          "doc": "Read standard error and the exit status.",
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
          "doc": "SAM header and alignment records for pairs passing the selected filters."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read captured diagnostics together with the process exit status."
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
            "Checked the pinned R2 launcher, native help or source attached to this form."
          ],
          "evidence": "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/filter/filter_bam.py/stdout"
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
                "input": "bam"
              },
              {
                "input": "mapq"
              },
              {
                "input": "either"
              },
              {
                "input": "nm"
              },
              {
                "input": "duplicates"
              },
              {
                "input": "singletons"
              },
              {
                "input": "threads"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "both",
            "label": "Require both mates to qualify",
            "doc": "Use the inclusive threshold on both mates. Read the retained pair records in filtered.sam.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "bam"
              },
              {
                "input": "mapq"
              },
              {
                "input": "threads"
              },
              {
                "input": "either"
              },
              {
                "input": "nm"
              },
              {
                "input": "duplicates"
              },
              {
                "input": "singletons"
              }
            ],
            "common": [
              {
                "input": "bam"
              },
              {
                "input": "mapq"
              },
              {
                "input": "threads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the inclusive threshold on both mates. Read the retained pair records in filtered.sam.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": {
                      "class": "File",
                      "location": "filter-example.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "mapq"
                    },
                    "value": 30
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-both",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "bam"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "mapq"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "either"
                        },
                        "value": true
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/filter/filter_bam.py/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/filter_bam.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/filter-cases-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/filter/filter_bam.py/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/filter_bam.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/filter-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "either",
            "label": "Allow a single qualifying mate",
            "doc": "A pair scoring 29 and 50 passes the threshold of 30. Read the retained pair records in filtered.sam.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "bam"
              },
              {
                "input": "mapq"
              },
              {
                "input": "threads"
              },
              {
                "input": "either"
              },
              {
                "input": "nm"
              },
              {
                "input": "duplicates"
              },
              {
                "input": "singletons"
              }
            ],
            "common": [
              {
                "input": "bam"
              },
              {
                "input": "mapq"
              },
              {
                "input": "threads"
              },
              {
                "input": "either"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "A pair scoring 29 and 50 passes the threshold of 30. Read the retained pair records in filtered.sam.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": {
                      "class": "File",
                      "location": "filter-example.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "mapq"
                    },
                    "value": 30
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "either"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-either",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "bam"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "mapq"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "either"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/filter/filter_bam.py/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/filter_bam.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/filter-cases-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/filter/filter_bam.py/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/filter_bam.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/filter-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "edit",
            "label": "Filter by edit distance",
            "doc": "Keep NM values below 3 on both mates. Read the retained pair records in filtered.sam.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "bam"
              },
              {
                "input": "mapq"
              },
              {
                "input": "threads"
              },
              {
                "input": "nm"
              },
              {
                "input": "either"
              },
              {
                "input": "duplicates"
              },
              {
                "input": "singletons"
              }
            ],
            "common": [
              {
                "input": "bam"
              },
              {
                "input": "mapq"
              },
              {
                "input": "threads"
              },
              {
                "input": "nm"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Keep NM values below 3 on both mates. Read the retained pair records in filtered.sam.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": {
                      "class": "File",
                      "location": "filter-example.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "mapq"
                    },
                    "value": 30
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "nm"
                    },
                    "value": 3
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-edit",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "bam"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "mapq"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "nm"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/filter/filter_bam.py/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/filter_bam.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/filter-cases-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/filter/filter_bam.py/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/filter_bam.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/filter-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "duplicates",
            "label": "Exclude marked pairs",
            "doc": "Discard pairs carrying the duplicate flag. Read the retained pair records in filtered.sam.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "bam"
              },
              {
                "input": "mapq"
              },
              {
                "input": "threads"
              },
              {
                "input": "duplicates"
              },
              {
                "input": "either"
              },
              {
                "input": "nm"
              },
              {
                "input": "singletons"
              }
            ],
            "common": [
              {
                "input": "bam"
              },
              {
                "input": "mapq"
              },
              {
                "input": "threads"
              },
              {
                "input": "duplicates"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Discard pairs carrying the duplicate flag. Read the retained pair records in filtered.sam.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": {
                      "class": "File",
                      "location": "filter-example.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "mapq"
                    },
                    "value": 30
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "duplicates"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-duplicates",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "bam"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "mapq"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "duplicates"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/filter/filter_bam.py/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/filter_bam.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/filter-cases-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/filter/filter_bam.py/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/filter_bam.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/filter-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "combined",
            "label": "Combine quality, edit and duplicate filters",
            "doc": "Require either mate to meet MAPQ, filter both NM tags and exclude marked duplicates. Read the retained pair records in filtered.sam.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "bam"
              },
              {
                "input": "mapq"
              },
              {
                "input": "threads"
              },
              {
                "input": "either"
              },
              {
                "input": "nm"
              },
              {
                "input": "duplicates"
              },
              {
                "input": "singletons"
              }
            ],
            "common": [
              {
                "input": "bam"
              },
              {
                "input": "mapq"
              },
              {
                "input": "threads"
              },
              {
                "input": "either"
              },
              {
                "input": "nm"
              },
              {
                "input": "duplicates"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Require either mate to meet MAPQ, filter both NM tags and exclude marked duplicates. Read the retained pair records in filtered.sam.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": {
                      "class": "File",
                      "location": "filter-example.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "mapq"
                    },
                    "value": 30
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "either"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "nm"
                    },
                    "value": 3
                  },
                  {
                    "ref": {
                      "input": "duplicates"
                    },
                    "value": true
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
                        "input": "bam"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "mapq"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "either"
                      },
                      "value": true
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "nm"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "duplicates"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/filter/filter_bam.py/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/filter_bam.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/filter-cases-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/filter/filter_bam.py/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/filter_bam.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/filter-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "singleton",
            "label": "Skip an internal orphan",
            "doc": "Discard the unpaired record and continue with the remaining complete pairs. Read the retained pair records in filtered.sam.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "bam"
              },
              {
                "input": "mapq"
              },
              {
                "input": "threads"
              },
              {
                "input": "singletons"
              },
              {
                "input": "either"
              },
              {
                "input": "nm"
              },
              {
                "input": "duplicates"
              }
            ],
            "common": [
              {
                "input": "bam"
              },
              {
                "input": "mapq"
              },
              {
                "input": "threads"
              },
              {
                "input": "singletons"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Discard the unpaired record and continue with the remaining complete pairs. Read the retained pair records in filtered.sam.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": {
                      "class": "File",
                      "location": "filter-orphan.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "mapq"
                    },
                    "value": 30
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "singletons"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-singleton",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "bam"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "mapq"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "singletons"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/filter/filter_bam.py/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/filter_bam.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/filter-cases-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/filter/filter_bam.py/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/filter_bam.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/filter-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "SAM header and alignment records for pairs passing the selected filters.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/filter/filter_bam.py/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/filter_bam.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/filter-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read captured diagnostics together with the process exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/filter/filter_bam.py/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/filter_bam.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/filter-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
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
      "id": "#combine-groups",
      "class": "CommandLineTool",
      "label": "Combine group files listed in a manifest",
      "doc": "Read a text list of group-file paths and print a membership table. The group name is the full path text before its first dot. Use one readable path per line. A relative path is resolved from the running process's working directory. This CWL form stages the list itself; arrange for any paths named inside to be readable by the container at those exact locations.",
      "baseCommand": [
        "taf-haphic",
        "combine_groups.py"
      ],
      "inputs": [
        {
          "id": "manifest",
          "label": "List of group paths",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the listed group files in order.\nValue: A plain file with one path per line, including any required directory prefix.\nIf omitted: This positional argument is required.\nConditions: Use existing paths mounted read-only at the same container locations. Blank lines are treated as filenames. Matching prefixes before the first dot merge into one group.\nExample: group-paths.txt"
        }
      ],
      "stdout": "combined.clusters.txt",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "A table of group names, member counts and contig IDs on standard output.",
          "outputBinding": {
            "glob": "combined.clusters.txt"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics",
          "doc": "Read standard error and the exit status.",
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
          "doc": "A table of group names, member counts and contig IDs on standard output."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read captured diagnostics together with the process exit status."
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
            "Checked the pinned R2 launcher, native help or source attached to this form."
          ],
          "evidence": "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/combine_groups.py"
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
                "input": "manifest"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "combine",
            "label": "Keep names from the group-file paths",
            "doc": "The sample manifest lists /groupfiles/alpha.txt and /groupfiles/beta.txt. Mount the directory containing those two files at /groupfiles. Each member is the first field of a non-comment group row.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "manifest"
              }
            ],
            "common": [
              {
                "input": "manifest"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The sample manifest lists /groupfiles/alpha.txt and /groupfiles/beta.txt. Mount the directory containing those two files at /groupfiles. Each member is the first field of a non-comment group row.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "manifest"
                    },
                    "value": {
                      "class": "File",
                      "location": "group-paths.txt"
                    }
                  }
                ]
              },
              {
                "key": "shared-stem",
                "doc": "one.a.txt and one.b.txt share a stem and produce a single group.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "manifest"
                    },
                    "value": {
                      "class": "File",
                      "location": "shared-stem.txt"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-combine",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "manifest"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/combine_groups.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/combine-groups/stderr",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/combine_groups.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/combine-groups/stderr",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "A table of group names, member counts and contig IDs on standard output.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/combine_groups.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/combine-groups/stderr",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read captured diagnostics together with the process exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/combine_groups.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/combine-groups/stderr",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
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
      "id": "#cluster-table",
      "class": "CommandLineTool",
      "label": "Renumber supplied groups in file order",
      "doc": "Read each group's member IDs and write all.clusters.txt. The first input is group1, the second group2 and so on. Empty files contribute no members but keep their number.",
      "baseCommand": [
        "taf-haphic",
        "groups_to_clusters.py"
      ],
      "inputs": [
        {
          "id": "groups",
          "label": "Group files in desired order",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Read the first field of each non-comment row.\nValue: One or more group membership text files, passed as separate arguments.\nIf omitted: This positional argument is required.\nConditions: The argument order determines the new group IDs.\nExample: alpha.txt, beta.txt"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Inspect the captured console output alongside the named files.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics",
          "doc": "Read standard error and the exit status.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "cluster_table",
          "type": "File",
          "label": "Renumbered cluster table",
          "doc": "Tab-separated group ID, number of contigs and their names, written to all.clusters.txt.",
          "outputBinding": {
            "glob": "all.clusters.txt"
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
          "doc": "Inspect the captured console output alongside the named files."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read captured diagnostics together with the process exit status."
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
            "Checked the pinned R2 launcher, native help or source attached to this form."
          ],
          "evidence": "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/groups_to_clusters.py"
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
                "input": "groups"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "nonempty-groups",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "groups"
              },
              "min": 1
            },
            "doc": "Supply at least one file in native argument order.",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/groups_to_clusters.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/cluster-table/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "renumber",
            "label": "Build one table from group files",
            "doc": "Pass the files in the desired numbering order.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "groups"
              }
            ],
            "common": [
              {
                "input": "groups"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Pass the files in the desired numbering order.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "groups"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "alpha.txt"
                      },
                      {
                        "class": "File",
                        "location": "beta.txt"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "empty-first",
                "doc": "The first file has only a header. The populated second file is still group2.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "groups"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "empty-group.txt"
                      },
                      {
                        "class": "File",
                        "location": "alpha.txt"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-renumber",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "groups"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/groups_to_clusters.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/cluster-table/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "cluster_table"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/groups_to_clusters.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/cluster-table/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Inspect the captured console output alongside the named files.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/groups_to_clusters.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/cluster-table/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read captured diagnostics together with the process exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/groups_to_clusters.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/cluster-table/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "cluster_table",
            "label": "Renumbered cluster table",
            "doc": "Tab-separated group ID, number of contigs and their names, written to all.clusters.txt.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/groups_to_clusters.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/cluster-table/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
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
      "id": "#rescue-table",
      "class": "CommandLineTool",
      "label": "Collect rescue groups from a results tree",
      "doc": "Find directories named 03.rescue or 05.rescue_manual below the supplied tree. Use group-prefixed files from the selected directories to write user-prepared.clusters.txt.",
      "baseCommand": [
        "taf-haphic",
        "prepare_clusters.py"
      ],
      "inputs": [
        {
          "id": "tree",
          "label": "Results tree",
          "type": "Directory",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Recursively find the selected rescue-stage directories.\nValue: An existing directory containing per-run 03.rescue or 05.rescue_manual subdirectories.\nIf omitted: This positional argument is required.\nConditions: Each output group name combines the parent directory and the group filename stem. A tree without matching folders yields only the header.\nExample: rescues"
        },
        {
          "id": "manual",
          "label": "Use manual rescue groups",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--for_manual"
          },
          "doc": "Purpose: Collect group files under 05.rescue_manual.\nValue: A switch without a following value.\nIf omitted: The program searches for 03.rescue.\nConditions: Only the chosen directory convention is used during one run.\nExample: Enable --for_manual.",
          "taffish:cli": {
            "origin": "local",
            "long": "--for_manual"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Inspect the captured console output alongside the named files.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics",
          "doc": "Read standard error and the exit status.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "cluster_table",
          "type": "File",
          "label": "Combined rescue table",
          "doc": "Read the fixed user-prepared.clusters.txt from the working directory.",
          "outputBinding": {
            "glob": "user-prepared.clusters.txt"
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
          "doc": "Inspect the captured console output alongside the named files."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read captured diagnostics together with the process exit status."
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
            "Checked the pinned R2 launcher, native help or source attached to this form."
          ],
          "evidence": "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/prepare_clusters.py"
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
                "input": "tree"
              },
              {
                "input": "manual"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "auto",
            "label": "Collect automatic rescue groups",
            "doc": "Use the 03.rescue results from all runs within the tree.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "tree"
              },
              {
                "input": "manual"
              }
            ],
            "common": [
              {
                "input": "tree"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the 03.rescue results from all runs within the tree.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tree"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "rescues"
                    }
                  }
                ]
              },
              {
                "key": "empty-tree",
                "doc": "A directory with no matching rescue tree produces a header-only table.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tree"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "other-tree"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-auto",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tree"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "manual"
                        },
                        "value": true
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/prepare_clusters.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/rescue-table/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "cluster_table"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/prepare_clusters.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/rescue-table/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "manual",
            "label": "Collect manual rescue groups",
            "doc": "Use the selected 05.rescue_manual folders.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "tree"
              },
              {
                "input": "manual"
              }
            ],
            "common": [
              {
                "input": "tree"
              },
              {
                "input": "manual"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the selected 05.rescue_manual folders.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tree"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "rescues"
                    }
                  },
                  {
                    "ref": {
                      "input": "manual"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-manual",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tree"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "manual"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/prepare_clusters.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/rescue-table/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "cluster_table"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/prepare_clusters.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/rescue-table/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Inspect the captured console output alongside the named files.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/prepare_clusters.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/rescue-table/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read captured diagnostics together with the process exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/prepare_clusters.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/rescue-table/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "cluster_table",
            "label": "Combined rescue table",
            "doc": "Read the fixed user-prepared.clusters.txt from the working directory.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/prepare_clusters.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/rescue-table/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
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
      "id": "#count-n",
      "class": "CommandLineTool",
      "label": "Count uppercase N runs in a FASTA",
      "doc": "Count runs of consecutive uppercase N separately on each sequence line. A run crossing a physical line break is split; lowercase n is ignored. The final line reports the total number of uppercase N bases.",
      "baseCommand": [
        "taf-haphic",
        "fasta_count_N.py"
      ],
      "inputs": [
        {
          "id": "fasta",
          "label": "Input FASTA",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Count ambiguous uppercase N bases and their run lengths.\nValue: Plain FASTA text. Headers and blank lines are ignored.\nIf omitted: This positional argument is required.\nConditions: Preserve the source line breaks if comparing run counts.\nExample: ns.fa"
        }
      ],
      "stdout": "n-counts.txt",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The first line shows run strings and their occurrence counts. The second line reports total_Ns.",
          "outputBinding": {
            "glob": "n-counts.txt"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics",
          "doc": "Read standard error and the exit status.",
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
          "doc": "The first line shows run strings and their occurrence counts. The second line reports total_Ns."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read captured diagnostics together with the process exit status."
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
            "Checked the pinned R2 launcher, native help or source attached to this form."
          ],
          "evidence": "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/fasta_count_N.py"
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
                "input": "fasta"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "count",
            "label": "Read N runs and their total",
            "doc": "Count runs line by line, then read total_Ns.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              }
            ],
            "common": [
              {
                "input": "fasta"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Count runs line by line, then read total_Ns.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "ns.fa"
                    }
                  }
                ]
              },
              {
                "key": "none",
                "doc": "A FASTA containing only lowercase n has a total of zero.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "no-N.fa"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-count",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "fasta"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/fasta_count_N.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/count-n/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/fasta_count_N.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/count-n/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The first line shows run strings and their occurrence counts. The second line reports total_Ns.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/fasta_count_N.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/count-n/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read captured diagnostics together with the process exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/fasta_count_N.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/count-n/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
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
      "id": "#length-filter",
      "class": "CommandLineTool",
      "label": "Keep long reads from one or more gzip FASTQs",
      "doc": "Read valid four-line FASTQ records in input file order, keeping sequence lengths at or above the threshold. Write one gzip stream to the chosen output name.",
      "baseCommand": [
        "taf-haphic",
        "fastq_length_filtering.py"
      ],
      "inputs": [
        {
          "id": "out_name",
          "label": "Output FASTQ name",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Create the single compressed output file.\nValue: A new relative filename in the working directory. The program writes gzip at any extension.\nIf omitted: The first positional argument is required.\nConditions: Choose a distinct output filename. The native writer opens this path for replacement.\nExample: kept.fastq.gz"
        },
        {
          "id": "reads",
          "label": "Gzip FASTQs",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Read the compressed FASTQ files in the order supplied.\nValue: One or more gzip FASTQs, with four lines per record.\nIf omitted: This positional argument is required.\nConditions: Both sequence and quality lines are copied without editing. Plain FASTQ fails to decompress.\nExample: short.fastq.gz, extra.fastq.gz"
        },
        {
          "id": "length",
          "label": "Minimum read length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--length"
          },
          "doc": "Purpose: Retain a record when the sequence line has at least this many bases.\nValue: An integer number of bases, inclusive.\nIf omitted: The native cutoff is 50,000 bases.\nConditions: A zero cutoff retains all valid reads in the tested file.\nExample: 5",
          "taffish:cli": {
            "origin": "local",
            "long": "--length"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Inspect the captured console output alongside the named files.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics",
          "doc": "Read standard error and the exit status.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "filtered",
          "type": "File",
          "label": "Compressed filtered FASTQ",
          "doc": "Read the gzip file with the supplied output name. Empty selections yield a valid gzip stream containing no records.",
          "outputBinding": {
            "glob": "$(inputs.out_name)"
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
          "doc": "Inspect the captured console output alongside the named files."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read captured diagnostics together with the process exit status."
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
            "Checked the pinned R2 launcher, native help or source attached to this form."
          ],
          "evidence": "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/fastq_length_filtering.py"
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
                "input": "out_name"
              },
              {
                "input": "reads"
              },
              {
                "input": "length"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "nonempty-reads",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "reads"
              },
              "min": 1
            },
            "doc": "Supply at least one file in native argument order.",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/fastq_length_filtering.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/length-filter/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "single",
            "label": "Filter one FASTQ",
            "doc": "Use the default 50,000-base cutoff and keep the records at or above the boundary.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "out_name"
              },
              {
                "input": "reads"
              },
              {
                "input": "length"
              }
            ],
            "common": [
              {
                "input": "out_name"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the default 50,000-base cutoff and keep the records at or above the boundary.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "out_name"
                    },
                    "value": "kept.fastq.gz"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "boundary.fastq.gz"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "no-survivors",
                "doc": "A cutoff above every read length retains zero records.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "out_name"
                    },
                    "value": "empty.filtered.gz"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "short.fastq.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "length"
                    },
                    "value": 50
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-single",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "out_name"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "reads"
                      },
                      "min": 1,
                      "max": 1
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/fastq_length_filtering.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/length-filter/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "filtered"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/fastq_length_filtering.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/length-filter/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "pool",
            "label": "Pool several FASTQs after filtering",
            "doc": "Concatenate the qualifying records from each compressed input in argument order.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "out_name"
              },
              {
                "input": "reads"
              },
              {
                "input": "length"
              }
            ],
            "common": [
              {
                "input": "out_name"
              },
              {
                "input": "reads"
              },
              {
                "input": "length"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Concatenate the qualifying records from each compressed input in argument order.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "out_name"
                    },
                    "value": "pooled.fq.gz"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "short.fastq.gz"
                      },
                      {
                        "class": "File",
                        "location": "extra.fastq.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "length"
                    },
                    "value": 5
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-pool",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "out_name"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "reads"
                      },
                      "min": 2
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/fastq_length_filtering.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/length-filter/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "filtered"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/fastq_length_filtering.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/length-filter/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Inspect the captured console output alongside the named files.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/fastq_length_filtering.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/length-filter/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read captured diagnostics together with the process exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/fastq_length_filtering.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/length-filter/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "filtered",
            "label": "Compressed filtered FASTQ",
            "doc": "Read the gzip file with the supplied output name. Empty selections yield a valid gzip stream containing no records.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/fastq_length_filtering.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/length-filter/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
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
      "id": "#rename-gfa",
      "class": "CommandLineTool",
      "label": "Replace GFA IDs using a liftover AGP",
      "doc": "Rename segments in S, A and L records using W components of the liftover AGP. If an old segment maps to multiple objects, join their IDs with underscores in ascending component-start order. The installed reader accepts these three GFA record types; an H header fails.",
      "baseCommand": [
        "taf-haphic",
        "convert_gfa_ids.py"
      ],
      "inputs": [
        {
          "id": "gfa",
          "label": "Assembly graph",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read segment, alignment and link records.\nValue: Plain GFA or gzip GFA with a .gz name.\nIf omitted: This positional argument is required.\nConditions: Every segment ID used by the supported records must occur in a W row of the mapping.\nExample: segments.gfa"
        },
        {
          "id": "liftover",
          "label": "Liftover AGP",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Map each old component ID to its current object names.\nValue: Plain liftover AGP. W rows use object ID in column 1, old component ID in column 6 and component start in column 7.\nIf omitted: This positional argument is required.\nConditions: The group order for one-to-many mappings is determined by the numeric component starts.\nExample: liftover.agp"
        }
      ],
      "stdout": "converted.gfa",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The rewritten GFA with other fields retained, written to standard output.",
          "outputBinding": {
            "glob": "converted.gfa"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics",
          "doc": "Read standard error and the exit status.",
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
          "doc": "The rewritten GFA with other fields retained, written to standard output."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read captured diagnostics together with the process exit status."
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
            "Checked the pinned R2 launcher, native help or source attached to this form."
          ],
          "evidence": "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/convert_gfa_ids.py"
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
                "input": "gfa"
              },
              {
                "input": "liftover"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "convert",
            "label": "Rename graph segments and links",
            "doc": "Use the liftover AGP for all S, A and L records.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "gfa"
              },
              {
                "input": "liftover"
              }
            ],
            "common": [
              {
                "input": "gfa"
              },
              {
                "input": "liftover"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the liftover AGP for all S, A and L records.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "gfa"
                    },
                    "value": {
                      "class": "File",
                      "location": "segments.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "liftover"
                    },
                    "value": {
                      "class": "File",
                      "location": "liftover.agp"
                    }
                  }
                ]
              },
              {
                "key": "gzip",
                "doc": "Read the gzip-compressed file using the same mapping.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "gfa"
                    },
                    "value": {
                      "class": "File",
                      "location": "segments.gfa.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "liftover"
                    },
                    "value": {
                      "class": "File",
                      "location": "liftover.agp"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-convert",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "gfa"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "liftover"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/convert_gfa_ids.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/rename-gfa/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/convert_gfa_ids.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/rename-gfa/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The rewritten GFA with other fields retained, written to standard output.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/convert_gfa_ids.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/rename-gfa/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read captured diagnostics together with the process exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/convert_gfa_ids.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/rename-gfa/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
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
      "id": "#depth-track",
      "class": "CommandLineTool",
      "label": "Write an assembly depth track from GFA and AGP",
      "doc": "Read GFA segment depths and concatenate W component spans in AGP order, omitting gaps. Write one track sequence named assembly. The native writer adds one to each integer depth before writing the bins.",
      "baseCommand": [
        "taf-haphic",
        "gfa_depth_to_bedGraph.py"
      ],
      "inputs": [
        {
          "id": "agp",
          "label": "Scaffold AGP",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply component IDs and spans in output order.\nValue: An AGP with W rows for the segments to visualize.\nIf omitted: This positional argument is required.\nConditions: The script accumulates W spans and does not add AGP gap lengths.\nExample: depth.agp"
        },
        {
          "id": "graphs",
          "label": "GFA files with depths",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Read per-segment depth tags from one or more GFA files.\nValue: Plain GFA or .gz GFA, each an individual argument.\nIf omitted: This positional argument is required.\nConditions: Every selected component needs a tagged segment. Later GFA definitions for the same segment replace earlier ones.\nExample: segments.gfa"
        },
        {
          "id": "bin_size",
          "label": "Track bin length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--bin_size"
          },
          "doc": "Purpose: Split each component into bins no longer than this length.\nValue: A positive integer number of original assembly bases.\nIf omitted: Bins span at most 10,000 bases.\nConditions: Zero causes a division error; short terminal bins end exactly at the component boundary.\nExample: 4",
          "taffish:cli": {
            "origin": "local",
            "long": "--bin_size"
          }
        },
        {
          "id": "depth_tag",
          "label": "Depth tag name",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--depth_tag",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the GFA tag that supplies read depth.\nValue: A tag such as rd or dp carrying an integer value.\nIf omitted: The native tag is rd.\nConditions: The parser recognizes i and f tag types but converts the text with int(). A fractional value such as 2.5 fails.\nExample: dp",
          "taffish:cli": {
            "origin": "local",
            "long": "--depth_tag"
          }
        },
        {
          "id": "scale",
          "label": "Coordinate scale",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--scale"
          },
          "doc": "Purpose: Divide interval endpoints and the assembly size by this factor using integer division.\nValue: A positive integer scale.\nIf omitted: The script estimates 1 + total W-component bases divided by 2,100,000,000, rounded down.\nConditions: Zero raises a division error. An explicit scale different from the estimate produces a warning; coarse scaling can collapse short intervals.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "long": "--scale"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Inspect the captured console output alongside the named files.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics",
          "doc": "Read standard error and the exit status.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "bedgraph",
          "type": "File",
          "label": "BedGraph depth track",
          "doc": "Read binned depth on the concatenated assembly from in.bedGraph.",
          "outputBinding": {
            "glob": "in.bedGraph"
          }
        },
        {
          "id": "sizes",
          "type": "File",
          "label": "Track sequence size",
          "doc": "chrom.sizes records assembly and the total included length after scaling.",
          "outputBinding": {
            "glob": "chrom.sizes"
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
          "doc": "Inspect the captured console output alongside the named files."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read captured diagnostics together with the process exit status."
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
            "Checked the pinned R2 launcher, native help or source attached to this form."
          ],
          "evidence": "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/gfa_depth_to_bedGraph.py"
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
                "input": "agp"
              },
              {
                "input": "graphs"
              },
              {
                "input": "bin_size"
              },
              {
                "input": "depth_tag"
              },
              {
                "input": "scale"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "nonempty-graphs",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "graphs"
              },
              "min": 1
            },
            "doc": "Supply at least one file in native argument order.",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/gfa_depth_to_bedGraph.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/depth-track/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "nonzero-bin_size",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "bin_size"
              },
              "value": 0
            },
            "doc": "The native calculation divides by this value.",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/gfa_depth_to_bedGraph.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/depth-track/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "bin_size"
              }
            }
          },
          {
            "key": "nonzero-scale",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "scale"
              },
              "value": 0
            },
            "doc": "The native calculation divides by this value.",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/gfa_depth_to_bedGraph.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/depth-track/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "scale"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "default",
            "label": "Build the default depth track",
            "doc": "Use the rd tag, default bin length and estimated scale.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "agp"
              },
              {
                "input": "graphs"
              },
              {
                "input": "bin_size"
              },
              {
                "input": "depth_tag"
              },
              {
                "input": "scale"
              }
            ],
            "common": [
              {
                "input": "agp"
              },
              {
                "input": "graphs"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the rd tag, default bin length and estimated scale.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "agp"
                    },
                    "value": {
                      "class": "File",
                      "location": "depth.agp"
                    }
                  },
                  {
                    "ref": {
                      "input": "graphs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "segments.gfa"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-default",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "agp"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "graphs"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/gfa_depth_to_bedGraph.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/depth-track/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "bedgraph",
              "sizes"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/gfa_depth_to_bedGraph.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/depth-track/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "scaled",
            "label": "Set the depth tag and coordinate scale",
            "doc": "Use two GFA files, 4-base bins, the dp tag and explicit scale 2.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "agp"
              },
              {
                "input": "graphs"
              },
              {
                "input": "bin_size"
              },
              {
                "input": "depth_tag"
              },
              {
                "input": "scale"
              }
            ],
            "common": [
              {
                "input": "agp"
              },
              {
                "input": "graphs"
              },
              {
                "input": "bin_size"
              },
              {
                "input": "depth_tag"
              },
              {
                "input": "scale"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use two GFA files, 4-base bins, the dp tag and explicit scale 2.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "agp"
                    },
                    "value": {
                      "class": "File",
                      "location": "depth.agp"
                    }
                  },
                  {
                    "ref": {
                      "input": "graphs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "depth-a.gfa"
                      },
                      {
                        "class": "File",
                        "location": "depth-b.gfa.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "bin_size"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "depth_tag"
                    },
                    "value": "dp"
                  },
                  {
                    "ref": {
                      "input": "scale"
                    },
                    "value": 2
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-scaled",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "agp"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "graphs"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "scale"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/gfa_depth_to_bedGraph.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/depth-track/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "bedgraph",
              "sizes"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/gfa_depth_to_bedGraph.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/depth-track/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Inspect the captured console output alongside the named files.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/gfa_depth_to_bedGraph.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/depth-track/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read captured diagnostics together with the process exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/gfa_depth_to_bedGraph.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/depth-track/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "bedgraph",
            "label": "BedGraph depth track",
            "doc": "Read binned depth on the concatenated assembly from in.bedGraph.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/gfa_depth_to_bedGraph.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/depth-track/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "sizes",
            "label": "Track sequence size",
            "doc": "chrom.sizes records assembly and the total included length after scaling.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/gfa_depth_to_bedGraph.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/depth-track/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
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
      "id": "#reverse-bed",
      "class": "CommandLineTool",
      "label": "Reverse BED intervals relative to sequence lengths",
      "doc": "For each interval write length minus end and length minus start. Reverse + and -, retain . for unknown strand, and sort each sequence's rows by the new start.",
      "baseCommand": [
        "taf-haphic",
        "reverse_bed.py"
      ],
      "inputs": [
        {
          "id": "bed",
          "label": "BED intervals",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply zero-based half-open start and end, name, score and strand.\nValue: A BED with at least six fields per row.\nIf omitted: This positional argument is required.\nConditions: The strand field must be +, - or . and every sequence must occur in the FASTA. Use data rows without a track header.\nExample: regions.bed"
        },
        {
          "id": "genome",
          "label": "Sequence lengths",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Measure lengths for conversion of BED coordinates.\nValue: Plain FASTA with IDs matching the BED.\nIf omitted: This positional argument is required.\nConditions: The first whitespace-delimited word after each FASTA header marker is the sequence ID.\nExample: region.fa"
        }
      ],
      "stdout": "reversed.bed",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "A six-column BED on standard output. Sequences appear in first-seen BED order; columns after the sixth are dropped.",
          "outputBinding": {
            "glob": "reversed.bed"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics",
          "doc": "Read standard error and the exit status.",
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
          "doc": "A six-column BED on standard output. Sequences appear in first-seen BED order; columns after the sixth are dropped."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read captured diagnostics together with the process exit status."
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
            "Checked the pinned R2 launcher, native help or source attached to this form."
          ],
          "evidence": "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/reverse_bed.py"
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
                "input": "bed"
              },
              {
                "input": "genome"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "reverse",
            "label": "Convert BED coordinates and strand",
            "doc": "Keep the names and scores while calculating coordinates on the reverse axis.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "bed"
              },
              {
                "input": "genome"
              }
            ],
            "common": [
              {
                "input": "bed"
              },
              {
                "input": "genome"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Keep the names and scores while calculating coordinates on the reverse axis.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bed"
                    },
                    "value": {
                      "class": "File",
                      "location": "regions.bed"
                    }
                  },
                  {
                    "ref": {
                      "input": "genome"
                    },
                    "value": {
                      "class": "File",
                      "location": "region.fa"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-reverse",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "bed"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "genome"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/reverse_bed.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/reverse-bed/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/reverse_bed.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/reverse-bed/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "A six-column BED on standard output. Sequences appear in first-seen BED order; columns after the sixth are dropped.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/reverse_bed.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/reverse-bed/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read captured diagnostics together with the process exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/reverse_bed.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/reverse-bed/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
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
      "id": "#telomeres",
      "class": "CommandLineTool",
      "label": "Summarize tandem telomere motifs in a FASTA",
      "doc": "Count non-overlapping tandem copies of the chosen motif and its reverse complement. Each pattern is the motif repeated twice. The forward position is a 1-based start. The reverse position is the zero-based last base of the rightmost reverse tandem match. NA marks missing matches.",
      "baseCommand": [
        "taf-haphic",
        "find_telomeres.py"
      ],
      "inputs": [
        {
          "id": "genome",
          "label": "Contig FASTA",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read contig sequences for repeat counting.\nValue: A plain FASTA file with distinct sequence IDs.\nIf omitted: This positional argument is required.\nConditions: The implementation converts sequences to uppercase.\nExample: tel.fa"
        },
        {
          "id": "repeat",
          "label": "Repeat unit",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--repeat",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the motif used to construct forward and reverse tandem patterns.\nValue: A DNA motif, for example GCA.\nIf omitted: The native repeat is CCCTAAA.\nConditions: Supply the unit once. Lowercase is converted to uppercase.\nExample: gca",
          "taffish:cli": {
            "origin": "local",
            "long": "--repeat"
          }
        },
        {
          "id": "contigs",
          "label": "Contig IDs in report order",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--contigs",
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Limit the table to selected contigs and use their given order.\nValue: One or more FASTA IDs as separate words.\nIf omitted: All contigs are reported in FASTA order.\nConditions: Every requested ID must exist. The option requires at least one ID.\nExample: right, empty",
          "taffish:cli": {
            "origin": "local",
            "long": "--contigs"
          }
        },
        {
          "id": "chart",
          "label": "Request per-contig terminal plots",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--show_uplot"
          },
          "doc": "Purpose: Attempt forward and reverse terminal plots after writing the table.\nValue: A switch without a following value.\nIf omitted: Only the repeat table is requested.\nConditions: The distributed image lacks uplot; in this version the table is returned, stderr reports the missing program and exit status remains zero.\nExample: Enable --show_uplot.",
          "taffish:cli": {
            "origin": "local",
            "long": "--show_uplot"
          }
        }
      ],
      "stdout": "repeat-summary.tsv",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The table reports contig length, tandem counts, counts per million bases, end positions and positions divided by contig length.",
          "outputBinding": {
            "glob": "repeat-summary.tsv"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics",
          "doc": "Read standard error and the exit status.",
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
          "doc": "The table reports contig length, tandem counts, counts per million bases, end positions and positions divided by contig length."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read captured diagnostics together with the process exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "The optional terminal plot requires uplot, which is absent in the pinned image."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Checked the pinned R2 launcher, native help or source attached to this form."
          ],
          "evidence": "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/find_telomeres.py"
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
                "input": "genome"
              },
              {
                "input": "repeat"
              },
              {
                "input": "contigs"
              },
              {
                "input": "chart"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "selected-contigs",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "contigs"
              },
              "min": 1
            },
            "doc": "At least one ID follows --contigs.",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/find_telomeres.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/telomeres/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "contigs"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "all",
            "label": "Summarize all contigs",
            "doc": "Run with the default repeat across the whole FASTA.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "genome"
              },
              {
                "input": "repeat"
              },
              {
                "input": "contigs"
              },
              {
                "input": "chart"
              }
            ],
            "common": [
              {
                "input": "genome"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Run with the default repeat across the whole FASTA.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genome"
                    },
                    "value": {
                      "class": "File",
                      "location": "tel.fa"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-all",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "genome"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "contigs"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "chart"
                        },
                        "value": true
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/find_telomeres.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/telomeres/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/find_telomeres.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/telomeres/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "selected",
            "label": "Choose contigs and repeat",
            "doc": "Report the selected contigs in input order with a different motif.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "genome"
              },
              {
                "input": "repeat"
              },
              {
                "input": "contigs"
              },
              {
                "input": "chart"
              }
            ],
            "common": [
              {
                "input": "genome"
              },
              {
                "input": "repeat"
              },
              {
                "input": "contigs"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Report the selected contigs in input order with a different motif.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genome"
                    },
                    "value": {
                      "class": "File",
                      "location": "tel.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "repeat"
                    },
                    "value": "gca"
                  },
                  {
                    "ref": {
                      "input": "contigs"
                    },
                    "value": [
                      "right",
                      "empty"
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-selected",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "genome"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "contigs"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "chart"
                        },
                        "value": true
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/find_telomeres.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/telomeres/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/find_telomeres.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/telomeres/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "chart-request",
            "label": "Read the table and plot diagnostics",
            "doc": "Request the optional plot. This image produces the table and reports uplot as unavailable.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "genome"
              },
              {
                "input": "contigs"
              },
              {
                "input": "chart"
              },
              {
                "input": "repeat"
              }
            ],
            "common": [
              {
                "input": "genome"
              },
              {
                "input": "contigs"
              },
              {
                "input": "chart"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Request the optional plot. This image produces the table and reports uplot as unavailable.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genome"
                    },
                    "value": {
                      "class": "File",
                      "location": "tel.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "contigs"
                    },
                    "value": [
                      "left"
                    ]
                  },
                  {
                    "ref": {
                      "input": "chart"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-chart-request",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "genome"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "chart"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/find_telomeres.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/telomeres/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/find_telomeres.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/telomeres/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The table reports contig length, tandem counts, counts per million bases, end positions and positions divided by contig length.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/find_telomeres.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/telomeres/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read captured diagnostics together with the process exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/find_telomeres.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/telomeres/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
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
      "id": "#tour-table",
      "class": "CommandLineTool",
      "label": "Build a plotting table from origin-encoded tour names",
      "doc": "Use the original chromosome and coordinates encoded in each tour token. For the chromosome with the greatest total tour length, write a 12-column plotting table and two size files. The release next tries JCVI plotting; its unavailable module leaves the table and sizes on disk with exit status zero.",
      "baseCommand": [
        "taf-haphic",
        "mock_blast_file.py"
      ],
      "inputs": [
        {
          "id": "fasta",
          "label": "Origin FASTA",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Sum sequence lengths by the header prefix before the first underscore.\nValue: A FASTA whose sequence names identify their source chromosomes.\nIf omitted: This positional argument is required.\nConditions: The selected chromosome prefix determines subject.sizes.\nExample: origin.fa"
        },
        {
          "id": "tour",
          "label": "Tour with encoded coordinates",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the final line of the tour and infer query order, original intervals and orientation.\nValue: A .tour with signed tokens such as chrA_seg_2_6_+_5+. This format encodes source chromosome, bounds, original strand, length and tour orientation.\nIf omitted: This positional argument is required.\nConditions: Standard contig names without this information fail. The tour filename stem is used as the query ID.\nExample: example.tour"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Inspect the captured console output alongside the named files.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics",
          "doc": "Read standard error and the exit status.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "table",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Twelve-column plotting table",
          "doc": "blast_<tour>_<dominant chromosome>.out contains rows for that chromosome. Other contigs still contribute to query offsets.",
          "outputBinding": {
            "glob": "blast_*.out"
          }
        },
        {
          "id": "query_size",
          "type": "File",
          "label": "Tour size",
          "doc": "Read the total length of all tour tokens from query.sizes.",
          "outputBinding": {
            "glob": "query.sizes"
          }
        },
        {
          "id": "subject_size",
          "type": "File",
          "label": "Reference category size",
          "doc": "Read the summed FASTA length for the selected source chromosome from subject.sizes.",
          "outputBinding": {
            "glob": "subject.sizes"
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
          "doc": "Inspect the captured console output alongside the named files."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read captured diagnostics together with the process exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "The auxiliary JCVI figure is unavailable in the pinned release. The coordinate table and size files were verified."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Checked the pinned R2 launcher, native help or source attached to this form."
          ],
          "evidence": "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/mock_blast_file.py"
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
                "input": "fasta"
              },
              {
                "input": "tour"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "coordinates",
            "label": "Derive the plotting table and sizes",
            "doc": "Read the three returned data files. The table represents the name-encoded layout; the utility does not align reads.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              },
              {
                "input": "tour"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "tour"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the three returned data files. The table represents the name-encoded layout; the utility does not align reads.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "origin.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "tour"
                    },
                    "value": {
                      "class": "File",
                      "location": "example.tour"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-coordinates",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tour"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/mock_blast_file.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/tour-table/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "table",
              "query_size",
              "subject_size"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/mock_blast_file.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/tour-table/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Inspect the captured console output alongside the named files.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/mock_blast_file.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/tour-table/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read captured diagnostics together with the process exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/mock_blast_file.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/tour-table/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "table",
            "label": "Twelve-column plotting table",
            "doc": "blast_<tour>_<dominant chromosome>.out contains rows for that chromosome. Other contigs still contribute to query offsets.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/mock_blast_file.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/tour-table/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "query_size",
            "label": "Tour size",
            "doc": "Read the total length of all tour tokens from query.sizes.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/mock_blast_file.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/tour-table/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "subject_size",
            "label": "Reference category size",
            "doc": "Read the summed FASTA length for the selected source chromosome from subject.sizes.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/mock_blast_file.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/tour-table/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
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
      "id": "#chain-paf",
      "class": "CommandLineTool",
      "label": "Chain PAF alignments and report sequence pairs",
      "doc": "Select collinear PAF blocks and choose the better orientation by summed block span. Read all_chained.paf for retained rows and standard error for accepted query/reference summaries. The identity threshold is applied after the all-chains row selection, so a low-identity pair can remain in that file while being omitted from the summary and clustering.",
      "baseCommand": [
        "taf-haphic",
        "global_chaining.py"
      ],
      "inputs": [
        {
          "id": "paf",
          "label": "Input PAF",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read query/reference lengths, coordinates, strand, matching bases and divergence.\nValue: Plain PAF with the selected floating-point de or dv tag on rows to consider.\nIf omitted: This positional argument is required.\nConditions: A row lacking the selected divergence tag is skipped. Keep the original row order and names; matches are copied from this input.\nExample: blocks.paf"
        },
        {
          "id": "mapq",
          "label": "Minimum mapping quality",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--mapq"
          },
          "doc": "Purpose: Filter out alignments with smaller PAF mapping quality.\nValue: An integer MAPQ.\nIf omitted: The native cutoff is 0.\nConditions: Equality passes the filter.\nExample: 30",
          "taffish:cli": {
            "origin": "local",
            "long": "--mapq"
          }
        },
        {
          "id": "min_len",
          "label": "Minimum sequence length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--min_len"
          },
          "doc": "Purpose: Discard a pair when either query or reference is shorter than this length.\nValue: An integer number of bases.\nIf omitted: Both sequences must reach 100,000 bases by default.\nConditions: The small-block example uses zero to include short sequences.\nExample: 0",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_len"
          }
        },
        {
          "id": "min_aln_len",
          "label": "Minimum reference span",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--min_aln_len"
          },
          "doc": "Purpose: Require reference end minus start to reach this threshold.\nValue: An integer number of bases.\nIf omitted: The native minimum is 10,000 bases.\nConditions: The later chain score uses span plus one per retained block.\nExample: 100",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_aln_len"
          }
        },
        {
          "id": "div",
          "label": "Divergence tag",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "de",
                "dv"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--div"
          },
          "doc": "Purpose: Select the PAF floating-point tag used for gap-compressed identity.\nValue: de or dv.\nIf omitted: The native tag is de.\nConditions: Only rows with the selected tag are used; retaining a different tag can change the rows and reported identities.\nExample: dv",
          "taffish:cli": {
            "origin": "local",
            "long": "--div"
          }
        },
        {
          "id": "min_identity",
          "label": "Minimum gap-compressed identity",
          "type": [
            "null",
            "float"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--min_identity"
          },
          "doc": "Purpose: Apply an identity threshold to stderr summaries and the graph used to write cluster files.\nValue: A percentage.\nIf omitted: The native value is 90.\nConditions: Rows already collected for all_chained.paf can remain below the summary threshold.\nExample: 95",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_identity"
          }
        },
        {
          "id": "min_cov_ratio",
          "label": "Minimum covered fraction",
          "type": [
            "null",
            "float"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--min_cov_ratio"
          },
          "doc": "Purpose: Require alignment span divided by the shorter sequence length to reach this fraction.\nValue: A numeric fraction.\nIf omitted: The native value is 0.\nConditions: The program checks both the initial alignments and the selected chain.\nExample: 0.05",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_cov_ratio"
          }
        },
        {
          "id": "min_sb_ratio",
          "label": "Minimum secondary-to-best ratio",
          "type": [
            "null",
            "float"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--min_sb_ratio"
          },
          "doc": "Purpose: Retain secondary chains scoring at least this fraction of the best chain.\nValue: A numeric ratio.\nIf omitted: The native value is 0.2.\nConditions: A higher ratio can remove a weaker competing reference from the all-chains file.\nExample: 0.9",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_sb_ratio"
          }
        },
        {
          "id": "cluster",
          "label": "Write connected-component PAFs",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--perform_clustering"
          },
          "doc": "Purpose: Group accepted query/reference pairs into connected components and emit one PAF per component.\nValue: A switch without a following value.\nIf omitted: Only all_chained.paf and the stderr summary are produced.\nConditions: Only pairs that pass the summary identity cutoff enter the graph.\nExample: Enable --perform_clustering.",
          "taffish:cli": {
            "origin": "local",
            "long": "--perform_clustering"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Inspect the captured console output alongside the named files.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics",
          "doc": "Read the tab-separated chain summary and any diagnostics.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "all_chains",
          "type": "File",
          "label": "All chained PAF rows",
          "doc": "all_chained.paf retains original records in their original file order. It can be empty.",
          "outputBinding": {
            "glob": "all_chained.paf"
          }
        },
        {
          "id": "components",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Per-component PAFs",
          "doc": "cluster<N>_chained.paf files written for connected components when clustering is requested.",
          "outputBinding": {
            "glob": "cluster*_chained.paf"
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
          "doc": "Inspect the captured console output alongside the named files."
        },
        "stderr": {
          "role": "mixed",
          "doc": "Read the tab-separated query/reference summary, orientation, total span, number of blocks and identities here, along with any diagnostics."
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
            "Checked the pinned R2 launcher, native help or source attached to this form."
          ],
          "evidence": "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/global_chaining.py"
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
                "input": "paf"
              },
              {
                "input": "mapq"
              },
              {
                "input": "min_len"
              },
              {
                "input": "min_aln_len"
              },
              {
                "input": "div"
              },
              {
                "input": "min_identity"
              },
              {
                "input": "min_cov_ratio"
              },
              {
                "input": "min_sb_ratio"
              },
              {
                "input": "cluster"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "all",
            "label": "Select chains and inspect the pair summary",
            "doc": "Use the default divergence tag and collect all chained rows.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "paf"
              },
              {
                "input": "mapq"
              },
              {
                "input": "min_len"
              },
              {
                "input": "min_aln_len"
              },
              {
                "input": "div"
              },
              {
                "input": "min_identity"
              },
              {
                "input": "min_cov_ratio"
              },
              {
                "input": "min_sb_ratio"
              },
              {
                "input": "cluster"
              }
            ],
            "common": [
              {
                "input": "paf"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the default divergence tag and collect all chained rows.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "paf"
                    },
                    "value": {
                      "class": "File",
                      "location": "blocks.paf"
                    }
                  }
                ]
              },
              {
                "key": "short-blocks",
                "doc": "Use the dv tag and relaxed length cutoffs to include short alignments.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "paf"
                    },
                    "value": {
                      "class": "File",
                      "location": "blocks.paf"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_len"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "min_aln_len"
                    },
                    "value": 100
                  },
                  {
                    "ref": {
                      "input": "div"
                    },
                    "value": "dv"
                  },
                  {
                    "ref": {
                      "input": "min_identity"
                    },
                    "value": 95
                  },
                  {
                    "ref": {
                      "input": "min_sb_ratio"
                    },
                    "value": 0.9
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-all",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "paf"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "cluster"
                        },
                        "value": true
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/global_chaining.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/chain-paf/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "all_chains"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/global_chaining.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/chain-paf/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "components",
            "label": "Collect a PAF per connected component",
            "doc": "Apply the selected thresholds and write per-component PAFs.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "paf"
              },
              {
                "input": "mapq"
              },
              {
                "input": "min_len"
              },
              {
                "input": "min_aln_len"
              },
              {
                "input": "div"
              },
              {
                "input": "min_identity"
              },
              {
                "input": "min_cov_ratio"
              },
              {
                "input": "min_sb_ratio"
              },
              {
                "input": "cluster"
              }
            ],
            "common": [
              {
                "input": "paf"
              },
              {
                "input": "mapq"
              },
              {
                "input": "min_len"
              },
              {
                "input": "min_aln_len"
              },
              {
                "input": "div"
              },
              {
                "input": "min_identity"
              },
              {
                "input": "min_cov_ratio"
              },
              {
                "input": "min_sb_ratio"
              },
              {
                "input": "cluster"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Apply the selected thresholds and write per-component PAFs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "paf"
                    },
                    "value": {
                      "class": "File",
                      "location": "blocks.paf"
                    }
                  },
                  {
                    "ref": {
                      "input": "mapq"
                    },
                    "value": 30
                  },
                  {
                    "ref": {
                      "input": "min_len"
                    },
                    "value": 100000
                  },
                  {
                    "ref": {
                      "input": "min_aln_len"
                    },
                    "value": 10000
                  },
                  {
                    "ref": {
                      "input": "div"
                    },
                    "value": "de"
                  },
                  {
                    "ref": {
                      "input": "min_identity"
                    },
                    "value": 90
                  },
                  {
                    "ref": {
                      "input": "min_cov_ratio"
                    },
                    "value": 0.05
                  },
                  {
                    "ref": {
                      "input": "min_sb_ratio"
                    },
                    "value": 0.2
                  },
                  {
                    "ref": {
                      "input": "cluster"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "empty",
                "doc": "With MAPQ 61 no input rows survive. The all-chains file is empty and no component files are produced.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "paf"
                    },
                    "value": {
                      "class": "File",
                      "location": "blocks.paf"
                    }
                  },
                  {
                    "ref": {
                      "input": "mapq"
                    },
                    "value": 61
                  },
                  {
                    "ref": {
                      "input": "cluster"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-components",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "paf"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "cluster"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/global_chaining.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/chain-paf/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "all_chains",
              "components"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/global_chaining.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/chain-paf/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Inspect the captured console output alongside the named files.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/global_chaining.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/chain-paf/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read captured diagnostics together with the process exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/global_chaining.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/chain-paf/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "all_chains",
            "label": "All chained PAF rows",
            "doc": "all_chained.paf retains original records in their original file order. It can be empty.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/global_chaining.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/chain-paf/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "components",
            "label": "Per-component PAFs",
            "doc": "cluster<N>_chained.paf files written for connected components when clustering is requested.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/utils/global_chaining.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/utility/chain-paf/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/utility-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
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
      "id": "#agp-groups",
      "class": "CommandLineTool",
      "label": "Build group tables from an AGP",
      "doc": "Group W component rows by their scaffold in encounter order. A scaffold with fewer than two component rows is skipped. Number repeated occurrences of each component globally, including occurrences on skipped scaffolds.",
      "baseCommand": [
        "taf-haphic",
        "convert_agp_to_groups.py"
      ],
      "inputs": [
        {
          "id": "agp",
          "label": "Scaffold AGP",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read scaffold names, component identifiers and inclusive component spans.\nValue: A whitespace-delimited AGP with ordinary W component rows and optional gap rows.\nIf omitted: This positional argument is required.\nConditions: Blank lines are skipped. Remove comment headers before using this converter. A short comment triggers an index error.\nExample: layout.agp"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "This converter writes its data to named files. The tested successful runs have empty standard output.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics",
          "doc": "Read standard error and the exit status.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "groups",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Numbered group tables",
          "doc": "IDs carry _seg1, _seg2 and subsequent occurrence numbers. Length is component end minus start plus one. Each row contains an ID, NA and a length in bases. Read group1.txt, group2.txt and so on in the job directory. A fresh directory avoids mixing files from different runs.",
          "outputBinding": {
            "glob": "group*.txt"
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
          "doc": "This converter writes its data to named files. The tested successful runs have empty standard output."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read captured diagnostics together with the process exit status."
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
            "Checked the pinned R2 launcher, native help or source attached to this form."
          ],
          "evidence": "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/simulation/convert_agp_to_groups.py"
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
                "input": "agp"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "group",
            "label": "Group assembled components",
            "doc": "Read the two tables in scaffold order. Component c first occurs on a skipped singleton and appears as c_seg2 in group2.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "agp"
              }
            ],
            "common": [
              {
                "input": "agp"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the two tables in scaffold order. Component c first occurs on a skipped singleton and appears as c_seg2 in group2.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "agp"
                    },
                    "value": {
                      "class": "File",
                      "location": "layout.agp"
                    }
                  }
                ]
              },
              {
                "key": "singleton",
                "doc": "A single component produces no group file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "agp"
                    },
                    "value": {
                      "class": "File",
                      "location": "singleton.agp"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-group",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "agp"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/simulation/convert_agp_to_groups.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/research/convert_agp_to_groups/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/conversion-cases-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "groups"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/simulation/convert_agp_to_groups.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/research/convert_agp_to_groups/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/conversion-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "This converter writes its data to named files. The tested successful runs have empty standard output.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/simulation/convert_agp_to_groups.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/research/convert_agp_to_groups/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/conversion-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read captured diagnostics together with the process exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/simulation/convert_agp_to_groups.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/research/convert_agp_to_groups/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/conversion-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "groups",
            "label": "Numbered group tables",
            "doc": "IDs carry _seg1, _seg2 and subsequent occurrence numbers. Length is component end minus start plus one. Each row contains an ID, NA and a length in bases. Read group1.txt, group2.txt and so on in the job directory. A fresh directory avoids mixing files from different runs.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/simulation/convert_agp_to_groups.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/research/convert_agp_to_groups/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/conversion-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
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
      "id": "#agp-tour",
      "class": "CommandLineTool",
      "label": "Write one oriented tour from an AGP",
      "doc": "Collect W rows across all scaffolds in file order. Append the strand from each row to its component ID, retaining repeats.",
      "baseCommand": [
        "taf-haphic",
        "convert_agp_to_tour.py"
      ],
      "inputs": [
        {
          "id": "agp",
          "label": "AGP with component orientations",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read component names and their orientation from each W row.\nValue: An AGP whose sixth and ninth fields on W rows hold the component ID and orientation.\nIf omitted: This positional argument is required.\nConditions: Lines starting with #, blank lines and non-W rows are skipped. An AGP without components yields an empty ordering.\nExample: header.agp"
        },
        {
          "id": "prefix",
          "label": "Tour filename prefix",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 2,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Name the tour produced by this conversion.\nValue: A filename prefix such as ordered. The program appends .tour.\nIf omitted: The positional prefix is required.\nConditions: Use a visible basename in the job directory for CWL collection. An existing output with this name is overwritten when the converter emits a tour.\nExample: ordered"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "This converter writes its data to named files. The tested successful runs have empty standard output.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics",
          "doc": "Read standard error and the exit status.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "tour",
          "type": "File",
          "label": "Oriented tour",
          "doc": "The converter writes a single tour even when no W rows are present. The first line is >INIT and the next line lists oriented IDs.",
          "outputBinding": {
            "glob": "*.tour"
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
          "doc": "This converter writes its data to named files. The tested successful runs have empty standard output."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read captured diagnostics together with the process exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "This form collects a simple, visible prefix in the job directory. A prefix containing a directory needs a matching collection path."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Checked the pinned R2 launcher, native help or source attached to this form."
          ],
          "evidence": "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/simulation/convert_agp_to_tour.py"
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
                "input": "agp"
              },
              {
                "input": "prefix"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "order",
            "label": "Flatten AGP component orientations into a tour",
            "doc": "Read ordered.tour. In the supplied AGP, a and c occur twice and retain the orientation of each occurrence.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "agp"
              },
              {
                "input": "prefix"
              }
            ],
            "common": [
              {
                "input": "agp"
              },
              {
                "input": "prefix"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read ordered.tour. In the supplied AGP, a and c occur twice and retain the orientation of each occurrence.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "agp"
                    },
                    "value": {
                      "class": "File",
                      "location": "header.agp"
                    }
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "ordered"
                  }
                ]
              },
              {
                "key": "empty",
                "doc": "An empty AGP creates empty.tour with a header and blank ordering.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "agp"
                    },
                    "value": {
                      "class": "File",
                      "location": "empty.agp"
                    }
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "empty"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-order",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "agp"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "prefix"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/simulation/convert_agp_to_tour.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/research/convert_agp_to_tour/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/conversion-cases-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "tour"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/simulation/convert_agp_to_tour.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/research/convert_agp_to_tour/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/conversion-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "This converter writes its data to named files. The tested successful runs have empty standard output.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/simulation/convert_agp_to_tour.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/research/convert_agp_to_tour/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/conversion-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read captured diagnostics together with the process exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/simulation/convert_agp_to_tour.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/research/convert_agp_to_tour/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/conversion-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "tour",
            "label": "Oriented tour",
            "doc": "The converter writes a single tour even when no W rows are present. The first line is >INIT and the next line lists oriented IDs.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/simulation/convert_agp_to_tour.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/research/convert_agp_to_tour/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/conversion-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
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
      "id": "#assembly-groups",
      "class": "CommandLineTool",
      "label": "Extract group tables from a 3D-DNA assembly",
      "doc": "Read fragment definitions beginning with the literal >Chr, then write a group file for each membership line with at least two IDs. The count is evaluated before looking up fragment names. A group can contain one row or be empty.",
      "baseCommand": [
        "taf-haphic",
        "convert_assembly_to_groups.py"
      ],
      "inputs": [
        {
          "id": "assembly",
          "label": "Assembly definitions and groups",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read lengths and numeric fragment membership.\nValue: A 3D-DNA assembly text file with definitions before membership lines.\nIf omitted: This positional argument is required.\nConditions: The >Chr marker is case sensitive. Unknown IDs and definitions with another prefix are skipped. Negative IDs use the same length.\nExample: groups.assembly"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "This converter writes its data to named files. The tested successful runs have empty standard output.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics",
          "doc": "Read standard error and the exit status.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "groups",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Numbered group tables",
          "doc": "Output IDs retain the literal leading > from each recognized definition. Single-number membership lines are skipped. Each row contains an ID, NA and a length in bases. Read group1.txt, group2.txt and so on in the job directory. A fresh directory avoids mixing files from different runs.",
          "outputBinding": {
            "glob": "group*.txt"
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
          "doc": "This converter writes its data to named files. The tested successful runs have empty standard output."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read captured diagnostics together with the process exit status."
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
            "Checked the pinned R2 launcher, native help or source attached to this form."
          ],
          "evidence": "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/simulation/convert_assembly_to_groups.py"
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
                "input": "assembly"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "group",
            "label": "Extract numbered groups",
            "doc": "Read both group files. The second has one recognized row because the other definition starts with >alt.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "assembly"
              }
            ],
            "common": [
              {
                "input": "assembly"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read both group files. The second has one recognized row because the other definition starts with >alt.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "assembly"
                    },
                    "value": {
                      "class": "File",
                      "location": "groups.assembly"
                    }
                  }
                ]
              },
              {
                "key": "unknown",
                "doc": "A two-ID line with one unknown ID yields one known row.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "assembly"
                    },
                    "value": {
                      "class": "File",
                      "location": "unknown.assembly"
                    }
                  }
                ]
              },
              {
                "key": "empty-file",
                "doc": "A two-ID line with no recognized definitions creates a zero-byte group1.txt.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "assembly"
                    },
                    "value": {
                      "class": "File",
                      "location": "unrecognized.assembly"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-group",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "assembly"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/simulation/convert_assembly_to_groups.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/research/convert_assembly_to_groups/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/conversion-cases-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "groups"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/simulation/convert_assembly_to_groups.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/research/convert_assembly_to_groups/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/conversion-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "This converter writes its data to named files. The tested successful runs have empty standard output.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/simulation/convert_assembly_to_groups.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/research/convert_assembly_to_groups/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/conversion-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read captured diagnostics together with the process exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/simulation/convert_assembly_to_groups.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/research/convert_assembly_to_groups/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/conversion-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "groups",
            "label": "Numbered group tables",
            "doc": "Output IDs retain the literal leading > from each recognized definition. Single-number membership lines are skipped. Each row contains an ID, NA and a length in bases. Read group1.txt, group2.txt and so on in the job directory. A fresh directory avoids mixing files from different runs.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/simulation/convert_assembly_to_groups.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/research/convert_assembly_to_groups/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/conversion-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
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
      "id": "#assembly-tour",
      "class": "CommandLineTool",
      "label": "Write one oriented tour from a 3D-DNA assembly",
      "doc": "Resolve signed fragment numbers against all preceding > definitions. Flatten the membership lines in their original order, including singletons.",
      "baseCommand": [
        "taf-haphic",
        "convert_assembly_to_tour.py"
      ],
      "inputs": [
        {
          "id": "assembly",
          "label": "Assembly definitions and order",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Map each signed numeric ID to its named fragment.\nValue: A 3D-DNA assembly file with a fragment name and numeric ID in the first two definition fields.\nIf omitted: This positional argument is required.\nConditions: Positive IDs are forward and negative IDs are reverse. Every referenced number needs a preceding definition or the run fails.\nExample: groups.assembly"
        },
        {
          "id": "prefix",
          "label": "Tour filename prefix",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 2,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Name the tour produced by this conversion.\nValue: A filename prefix such as ordered. The program appends .tour.\nIf omitted: The positional prefix is required.\nConditions: Use a visible basename in the job directory for CWL collection. An existing output with this name is overwritten when the converter emits a tour.\nExample: ordered"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "This converter writes its data to named files. The tested successful runs have empty standard output.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics",
          "doc": "Read standard error and the exit status.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "tour",
          "type": "File",
          "label": "Oriented tour",
          "doc": "The tour retains repeated fragment names and includes names with any definition prefix. The first line is >INIT and the next line lists oriented IDs.",
          "outputBinding": {
            "glob": "*.tour"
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
          "doc": "This converter writes its data to named files. The tested successful runs have empty standard output."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read captured diagnostics together with the process exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "This form collects a simple, visible prefix in the job directory. A prefix containing a directory needs a matching collection path."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Checked the pinned R2 launcher, native help or source attached to this form."
          ],
          "evidence": "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/simulation/convert_assembly_to_tour.py"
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
                "input": "assembly"
              },
              {
                "input": "prefix"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "order",
            "label": "Convert signed fragment membership into a tour",
            "doc": "Read all.tour. The singleton ChrC and the reverse fragment altD appear in the combined ordering.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "assembly"
              },
              {
                "input": "prefix"
              }
            ],
            "common": [
              {
                "input": "assembly"
              },
              {
                "input": "prefix"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read all.tour. The singleton ChrC and the reverse fragment altD appear in the combined ordering.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "assembly"
                    },
                    "value": {
                      "class": "File",
                      "location": "groups.assembly"
                    }
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "all"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-order",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "assembly"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "prefix"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/simulation/convert_assembly_to_tour.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/research/convert_assembly_to_tour/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/conversion-cases-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "tour"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/simulation/convert_assembly_to_tour.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/research/convert_assembly_to_tour/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/conversion-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "This converter writes its data to named files. The tested successful runs have empty standard output.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/simulation/convert_assembly_to_tour.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/research/convert_assembly_to_tour/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/conversion-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read captured diagnostics together with the process exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/simulation/convert_assembly_to_tour.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/research/convert_assembly_to_tour/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/conversion-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "tour",
            "label": "Oriented tour",
            "doc": "The tour retains repeated fragment names and includes names with any definition prefix. The first line is >INIT and the next line lists oriented IDs.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/simulation/convert_assembly_to_tour.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/research/convert_assembly_to_tour/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/conversion-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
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
      "id": "#ordering-tour",
      "class": "CommandLineTool",
      "label": "Write a tour from LACHESIS ordering files",
      "doc": "Read one or more ordering files, sort their basenames by numeric group number and keep rows whose contig IDs appear in the FASTA. A tour is created only when at least two rows survive across the selected files.",
      "baseCommand": [
        "taf-haphic",
        "convert_lachesis_ordering_to_tour.py"
      ],
      "inputs": [
        {
          "id": "fasta",
          "label": "FASTA selecting contigs",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Limit the tour to the contigs in this FASTA.\nValue: An uncompressed FASTA. The first word of each header supplies a contig ID.\nIf omitted: This positional argument is required.\nConditions: Ordering rows with other contig IDs are skipped. Contigs absent from the ordering are omitted.\nExample: contigs.fa"
        },
        {
          "id": "prefix",
          "label": "Tour filename prefix",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 2,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Name the tour produced by this conversion.\nValue: A filename prefix such as ordered. The program appends .tour.\nIf omitted: The positional prefix is required.\nConditions: Use a visible basename in the job directory for CWL collection. An existing output with this name is overwritten when the converter emits a tour.\nExample: ordered"
        },
        {
          "id": "ordering_files",
          "label": "Ordering files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Read contig names and directions from columns two and three.\nValue: One or more files such as group2.ordering and group10.ordering, passed as separate arguments.\nIf omitted: This positional argument is required.\nConditions: Before the first dot, removing group must leave an integer. Files are sorted by this number. Orientation 0 is forward and other values are reverse. Blank lines and lines beginning with # are skipped.\nExample: group2.ordering, group10.ordering"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "This converter writes its data to named files. The tested successful runs have empty standard output.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics",
          "doc": "Read standard error and the exit status.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "tour",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Oriented tour",
          "doc": "A successful run with fewer than two matching rows leaves the tour absent. The first line is >INIT and the next line lists oriented IDs.",
          "outputBinding": {
            "glob": "*.tour"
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
          "doc": "This converter writes its data to named files. The tested successful runs have empty standard output."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read captured diagnostics together with the process exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "This form collects a simple, visible prefix in the job directory. A prefix containing a directory needs a matching collection path."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Checked the pinned R2 launcher, native help or source attached to this form."
          ],
          "evidence": "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/simulation/convert_lachesis_ordering_to_tour.py"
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
                "input": "fasta"
              },
              {
                "input": "prefix"
              },
              {
                "input": "ordering_files"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "nonempty-ordering_files",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "ordering_files"
              },
              "min": 1
            },
            "doc": "Supply at least one file in native argument order.",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/simulation/convert_lachesis_ordering_to_tour.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/research/convert_lachesis_ordering_to_tour/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/conversion-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "one",
            "label": "Convert a single ordering file",
            "doc": "The two FASTA members in group2.ordering produce first.tour.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              },
              {
                "input": "prefix"
              },
              {
                "input": "ordering_files"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "prefix"
              },
              {
                "input": "ordering_files"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The two FASTA members in group2.ordering produce first.tour.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "contigs.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "first"
                  },
                  {
                    "ref": {
                      "input": "ordering_files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "group2.ordering"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "singleton",
                "doc": "One matching row leaves the output directory without a tour.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "contigs.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "solo"
                  },
                  {
                    "ref": {
                      "input": "ordering_files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "group1.one"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-one",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "prefix"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ordering_files"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "ordering_files"
                      },
                      "min": 1,
                      "max": 1
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/simulation/convert_lachesis_ordering_to_tour.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/research/convert_lachesis_ordering_to_tour/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/conversion-cases-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "tour"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/simulation/convert_lachesis_ordering_to_tour.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/research/convert_lachesis_ordering_to_tour/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/conversion-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "several",
            "label": "Combine multiple ordered groups",
            "doc": "Supply group10 before group2. The numeric sort puts group2 first, followed by the FASTA members of group10.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              },
              {
                "input": "prefix"
              },
              {
                "input": "ordering_files"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "prefix"
              },
              {
                "input": "ordering_files"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply group10 before group2. The numeric sort puts group2 first, followed by the FASTA members of group10.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "contigs.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "linked"
                  },
                  {
                    "ref": {
                      "input": "ordering_files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "group10.ordering"
                      },
                      {
                        "class": "File",
                        "location": "group2.ordering"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-several",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "prefix"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ordering_files"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "ordering_files"
                      },
                      "min": 2
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/simulation/convert_lachesis_ordering_to_tour.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/research/convert_lachesis_ordering_to_tour/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/conversion-cases-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "tour"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/simulation/convert_lachesis_ordering_to_tour.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/research/convert_lachesis_ordering_to_tour/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/conversion-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "This converter writes its data to named files. The tested successful runs have empty standard output.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/simulation/convert_lachesis_ordering_to_tour.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/research/convert_lachesis_ordering_to_tour/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/conversion-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read captured diagnostics together with the process exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/simulation/convert_lachesis_ordering_to_tour.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/research/convert_lachesis_ordering_to_tour/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/conversion-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "tour",
            "label": "Oriented tour",
            "doc": "A successful run with fewer than two matching rows leaves the tour absent. The first line is >INIT and the next line lists oriented IDs.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/simulation/convert_lachesis_ordering_to_tour.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/research/convert_lachesis_ordering_to_tour/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/conversion-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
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
      "id": "#clusters-groups",
      "class": "CommandLineTool",
      "label": "Write length-annotated groups from a LACHESIS cluster list",
      "doc": "Read each cluster as one line of contig names and look up lengths in the draft FASTA. Blank lines, # comments and singleton clusters are skipped.",
      "baseCommand": [
        "taf-haphic",
        "convert_lachesis_result_to_groups.py"
      ],
      "inputs": [
        {
          "id": "clusters",
          "label": "Cluster membership by contig name",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read space- or tab-separated names in cluster order.\nValue: A clusters.by_name.txt file, with one group per line.\nIf omitted: This positional argument is required.\nConditions: Each name in a group of two or more must exist in the FASTA. A missing name raises an error and can leave a partial group file.\nExample: clusters.by_name.txt"
        },
        {
          "id": "fasta",
          "label": "Draft contig FASTA",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Compute the sequence length associated with each cluster member.\nValue: An uncompressed FASTA. The first word of each header is the matching ID.\nIf omitted: This positional argument is required.\nConditions: Multiline sequences are measured across all their sequence lines. Use the assembly that supplied the cluster IDs.\nExample: contigs.fa"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "This converter writes its data to named files. The tested successful runs have empty standard output.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics",
          "doc": "Read standard error and the exit status.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "groups",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Numbered group tables",
          "doc": "The rows preserve membership order and use full FASTA contig lengths. Skipped singleton clusters do not consume a group number. Each row contains an ID, NA and a length in bases. Read group1.txt, group2.txt and so on in the job directory. A fresh directory avoids mixing files from different runs.",
          "outputBinding": {
            "glob": "group*.txt"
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
          "doc": "This converter writes its data to named files. The tested successful runs have empty standard output."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read captured diagnostics together with the process exit status."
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
            "Checked the pinned R2 launcher, native help or source attached to this form."
          ],
          "evidence": "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/simulation/convert_lachesis_result_to_groups.py"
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
                "input": "clusters"
              },
              {
                "input": "fasta"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "group",
            "label": "Annotate cluster membership with contig lengths",
            "doc": "Read two group tables containing four named contigs.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "clusters"
              },
              {
                "input": "fasta"
              }
            ],
            "common": [
              {
                "input": "clusters"
              },
              {
                "input": "fasta"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read two group tables containing four named contigs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "clusters"
                    },
                    "value": {
                      "class": "File",
                      "location": "clusters.by_name.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "contigs.fa"
                    }
                  }
                ]
              },
              {
                "key": "singletons",
                "doc": "Two singleton clusters succeed with no group files.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "clusters"
                    },
                    "value": {
                      "class": "File",
                      "location": "single.by_name.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "contigs.fa"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-group",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "clusters"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/simulation/convert_lachesis_result_to_groups.py",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/research/convert_lachesis_result_to_groups/stdout",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/conversion-cases-01/result.json",
                  "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "groups"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/simulation/convert_lachesis_result_to_groups.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/research/convert_lachesis_result_to_groups/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/conversion-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "This converter writes its data to named files. The tested successful runs have empty standard output.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/simulation/convert_lachesis_result_to_groups.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/research/convert_lachesis_result_to_groups/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/conversion-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read captured diagnostics together with the process exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/simulation/convert_lachesis_result_to_groups.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/research/convert_lachesis_result_to_groups/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/conversion-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
            ]
          },
          {
            "key": "groups",
            "label": "Numbered group tables",
            "doc": "The rows preserve membership order and use full FASTA contig lengths. Skipped singleton clusters do not consume a group number. Each row contains an ID, NA and a length in bases. Read group1.txt, group2.txt and so on in the job directory. A fresh directory avoids mixing files from different runs.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/verified-source/simulation/convert_lachesis_result_to_groups.py",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/research/convert_lachesis_result_to_groups/stdout",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r1/rev-1/conversion-cases-01/result.json",
              "../../../../../../logs/bio/tools/haphic/1.0.7-r2/rev-1/release-comparison-01/result.json"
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
