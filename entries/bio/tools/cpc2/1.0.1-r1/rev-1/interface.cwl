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
  "taffish:entryBasis": "The native CPC2.py classifier has no subcommands. Its installed parser exposes four analysis options, help and version. The exact tagged launcher provides package help, package identity and compile-only output. The forms cover these CPC2 and launcher functions.",
  "taffish:app": {
    "repository": "https://github.com/taffish/cpc2",
    "name": "cpc2",
    "version": "1.0.1-r1",
    "command": "taf-cpc2"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Classify transcript coding potential",
      "doc": "Choose a strand search and decide whether to include the ORF start column. Use one named plain-text FASTA. The option-leading launcher runs CPC2.py; explicit taf-cpc2 CPC2.py -i and taf-cpc2 -- -i reach the same classifier. A bare positional filename selects command mode. The native and packaging help and version queries have their own forms.",
      "baseCommand": [
        "taf-cpc2"
      ],
      "inputs": [
        {
          "id": "fasta",
          "label": "Transcript FASTA",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "-i",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read one transcript per FASTA record, in input order.\nValue: A readable uncompressed FASTA file. Uppercase and lowercase DNA or RNA are normalized, including U to T. The first whitespace-delimited header word becomes the row ID.\nIf omitted: The native binary prints help and exits 255 when no input is provided.\nConditions: Use a named regular file. A dash is treated as a filename. This release opens names ending in gz as binary and its FASTA reader rejects that stream. Use distinct header IDs when downstream rows must be identifiable. Empty input produces a header-only table.\nExample: Use transcripts.fa, the six-record artificial FASTA in the forward example.",
          "taffish:cli": {
            "origin": "local",
            "short": "-i"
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
            "position": 2,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the temporary working prefix and the final TSV name.\nValue: A writable relative prefix in the job. Use a simple filename such as forward. CPC2 appends .txt even when the prefix already ends with .txt.\nIf omitted: The native prefix is cpc2output.txt, so the final report is cpc2output.txt.txt.\nConditions: The parent directory must already exist. Keep this prefix and its .feat, .tmp.1, .tmp.2, .tmp.out and .txt names free of other data. A successful run overwrites the report and removes its temporary prefix file and sidecars. Failed runs can leave partial files. Use a simple path for the upstream helper commands.\nExample: Use named.txt to produce named.txt.txt, or forward to produce forward.txt.",
          "taffish:cli": {
            "origin": "local",
            "short": "-o"
          }
        },
        {
          "id": "reverse",
          "label": "Search both orientations",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "-r"
          },
          "doc": "Purpose: Compare the longest candidate ORF on the input and reverse-complement orientations.\nValue: A switch taking no value.\nIf omitted: Search the three reading frames of the supplied orientation.\nConditions: The longer candidate can change peptide length, integrity, pI, probability and label. Fickett_score still uses the supplied full transcript. After U normalization this reverse-complement implementation accepts A, C, G, T, N and X; other symbols can stop the run.\nExample: Enable -r for the both-orientations example.",
          "taffish:cli": {
            "origin": "local",
            "short": "-r"
          }
        },
        {
          "id": "orf_start",
          "label": "Include ORF start coordinate",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--ORF"
          },
          "doc": "Purpose: Add ORF_Start between ORF_integrity and coding_probability.\nValue: A case-sensitive switch taking no value. Positive positions are one-based in the selected orientation. A record without an ORF has start 0.\nIf omitted: Write the eight ordinary columns without the coordinate.\nConditions: With -r a winning reverse ORF is measured from the start of the reverse-complement sequence. The result has no separate strand column. The flag controls reporting and does not enable reverse search.\nExample: Enable --ORF to see start 4 for the fixture's plus record.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ORF"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Successful classification leaves stdout empty. Read the named tab-delimited report.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "report_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "CPC2 result tables",
          "doc": "Read one tab-delimited row per FASTA record under #ID. transcript_length counts all sequence bases; peptide_length counts translated codons, including a terminal stop when present. Fickett_score uses the full normalized transcript, and pI is calculated for the putative peptide after removing terminal stop symbols and excluded ambiguous residues. ORF_integrity is 1 for a complete start-to-stop ORF and -1 for an incomplete or absent ORF; peptide_length and pI are zero when none was found. Optional ORF_Start is one-based in the selected orientation or zero if absent. coding_probability is the fixed model's probability for class 1, and label is its predicted coding or noncoding class. Both are model outputs. The file port collects .txt files in the job root or one immediate subdirectory. Identify the report by the chosen prefix plus .txt.",
          "outputBinding": {
            "glob": [
              "*.txt",
              "*/*.txt"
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
          "doc": "Successful classification leaves stdout empty. Read the named tab-delimited report."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress, elapsed time, file diagnostics and input-format errors go to stderr. Read the output rows as well as the exit status: an empty FASTA produces a successful header-only table."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "The native report path is always the prefix plus .txt. The CWL port collects non-hidden .txt files in the job root or one level below. Inspect the requested path for deeper or external destinations. Diagnostics remain in the runner log; interrupted or failed runs can leave partial files."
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
          "evidence": "logs/bio/tools/cpc2/1.0.1-r1/rev-1/source/package/docs/help.md"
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
                "input": "reverse"
              },
              {
                "input": "orf_start"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "input-file",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "fasta"
              }
            },
            "doc": "Provide one named input FASTA for classification.",
            "evidence": [
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/image-01/help/stdout",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/image-01/source/bin/CPC2.py",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/metrics-01/result.json"
            ]
          },
          {
            "key": "nonempty-prefix",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "eq",
                "ref": {
                  "input": "prefix"
                },
                "value": ""
              }
            },
            "doc": "A supplied prefix must name a file.",
            "evidence": [
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/image-01/help/stdout",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/image-01/source/bin/CPC2.py",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/metrics-01/result.json"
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
            "key": "forward",
            "label": "Classify transcripts in their supplied orientation",
            "doc": "For oriented transcripts, search the supplied strand and read the eight-column TSV. A named FASTA is the only required input.",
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
                "input": "reverse"
              },
              {
                "input": "orf_start"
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
                "doc": "Classify six records and read cpc2output.txt.txt.",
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
                      "location": "transcripts.fa"
                    }
                  }
                ]
              },
              {
                "key": "forward",
                "doc": "Write the same rows to forward.txt.",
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
                      "location": "transcripts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "forward"
                  }
                ]
              },
              {
                "key": "already-txt",
                "doc": "Use named.txt as the prefix and inspect named.txt.txt.",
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
                      "location": "transcripts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "named.txt"
                  }
                ]
              },
              {
                "key": "empty",
                "doc": "An empty FASTA yields a header with zero predictions.",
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
                      "location": "empty.fa"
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
                "key": "select-forward",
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
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "reverse"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "reverse"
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
                              "input": "orf_start"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "orf_start"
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
                  "logs/bio/tools/cpc2/1.0.1-r1/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cpc2/1.0.1-r1/rev-1/image-01/help/stdout",
                  "logs/bio/tools/cpc2/1.0.1-r1/rev-1/image-01/source/bin/CPC2.py",
                  "logs/bio/tools/cpc2/1.0.1-r1/rev-1/metrics-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "report"
            ],
            "evidence": [
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/native-01/default/argv.json",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/native-01/forward/argv.json",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/native-01/already-txt/argv.json",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/native-01/empty/argv.json",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/metrics-01/result.json"
            ]
          },
          {
            "key": "both",
            "label": "Classify transcripts of uncertain orientation",
            "doc": "For transcripts of unknown orientation, compare candidate ORFs in both orientations. Read the ordinary eight-column TSV.",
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
                "input": "reverse"
              },
              {
                "input": "orf_start"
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
                "input": "reverse"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Classify the same six records from both orientations and read both.txt.",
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
                      "location": "transcripts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "both"
                  },
                  {
                    "ref": {
                      "input": "reverse"
                    },
                    "value": true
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
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "reverse"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "reverse"
                          },
                          "value": true
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "orf_start"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "orf_start"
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
                  "logs/bio/tools/cpc2/1.0.1-r1/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cpc2/1.0.1-r1/rev-1/image-01/help/stdout",
                  "logs/bio/tools/cpc2/1.0.1-r1/rev-1/image-01/source/bin/CPC2.py",
                  "logs/bio/tools/cpc2/1.0.1-r1/rev-1/metrics-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "report"
            ],
            "evidence": [
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/native-01/both/argv.json",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/metrics-01/result.json"
            ]
          },
          {
            "key": "starts",
            "label": "Locate the chosen ORF on the supplied strand",
            "doc": "When the transcript orientation is known, add the one-based ORF_Start to the table. Use zero as the absent-ORF sentinel.",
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
                "input": "orf_start"
              },
              {
                "input": "reverse"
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
                "input": "orf_start"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the nine-column table in starts.txt.",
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
                      "location": "transcripts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "starts"
                  },
                  {
                    "ref": {
                      "input": "orf_start"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "duplicate-ids",
                "doc": "Read both rows with the short ID same in input order.",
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
                      "location": "repeated.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "duplicate"
                  },
                  {
                    "ref": {
                      "input": "orf_start"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-starts",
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
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "reverse"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "reverse"
                            },
                            "value": true
                          }
                        ]
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "orf_start"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "orf_start"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cpc2/1.0.1-r1/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cpc2/1.0.1-r1/rev-1/image-01/help/stdout",
                  "logs/bio/tools/cpc2/1.0.1-r1/rev-1/image-01/source/bin/CPC2.py",
                  "logs/bio/tools/cpc2/1.0.1-r1/rev-1/metrics-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "report"
            ],
            "evidence": [
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/native-01/starts/argv.json",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/native-01/duplicate-ids/argv.json",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/metrics-01/result.json"
            ]
          },
          {
            "key": "both-starts",
            "label": "Report the ORF coordinate after a two-strand search",
            "doc": "Search both orientations and add ORF_Start. A reverse winner's start is expressed on its reverse complement.",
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
                "input": "reverse"
              },
              {
                "input": "orf_start"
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
                "input": "reverse"
              },
              {
                "input": "orf_start"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Compare the minus fixture's selected start 3 with 35 in the supplied-orientation table.",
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
                      "location": "transcripts.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "both-starts"
                  },
                  {
                    "ref": {
                      "input": "reverse"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "orf_start"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-both-starts",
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
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "reverse"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "reverse"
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
                            "input": "orf_start"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "orf_start"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cpc2/1.0.1-r1/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cpc2/1.0.1-r1/rev-1/image-01/help/stdout",
                  "logs/bio/tools/cpc2/1.0.1-r1/rev-1/image-01/source/bin/CPC2.py",
                  "logs/bio/tools/cpc2/1.0.1-r1/rev-1/metrics-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "report"
            ],
            "evidence": [
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/native-01/both-starts/argv.json",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/metrics-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Successful classification leaves stdout empty. Read the named tab-delimited report.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/image-01/help/stdout",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/image-01/source/bin/CPC2.py",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/metrics-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Progress, elapsed time, file diagnostics and input-format errors go to stderr. Read the output rows as well as the exit status: an empty FASTA produces a successful header-only table.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/image-01/help/stdout",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/image-01/source/bin/CPC2.py",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/metrics-01/result.json"
            ]
          },
          {
            "key": "report",
            "label": "Transcript coding-potential table",
            "doc": "Read one tab-delimited row per FASTA record under #ID. transcript_length counts all sequence bases; peptide_length counts translated codons, including a terminal stop when present. Fickett_score uses the full normalized transcript, and pI is calculated for the putative peptide after removing terminal stop symbols and excluded ambiguous residues. ORF_integrity is 1 for a complete start-to-stop ORF and -1 for an incomplete or absent ORF; peptide_length and pI are zero when none was found. Optional ORF_Start is one-based in the selected orientation or zero if absent. coding_probability is the fixed model's probability for class 1, and label is its predicted coding or noncoding class. Both are model outputs.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/image-01/help/stdout",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/image-01/source/bin/CPC2.py",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/metrics-01/result.json"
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
      "label": "Read package help",
      "doc": "Show the tagged TAFFISH launcher instructions and its common CPC2 examples.",
      "baseCommand": [
        "taf-cpc2"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read package help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Show the tagged TAFFISH launcher instructions and its common CPC2 examples.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Show the tagged TAFFISH launcher instructions and its common CPC2 examples. Read it on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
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
          "doc": "Show the tagged TAFFISH launcher instructions and its common CPC2 examples. Read it on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "A successful query has exit code zero. No transcript files are opened."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Standard error remains in the runner log. Inspect the declared result locations for other files."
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
          "evidence": "logs/bio/tools/cpc2/1.0.1-r1/rev-1/source/package/docs/help.md"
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
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read package help",
            "doc": "Show the tagged TAFFISH launcher instructions and its common CPC2 examples. Read the answer on stdout.",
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
                "doc": "Show the tagged TAFFISH launcher instructions and its common CPC2 examples. Read the answer on stdout.",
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
                  "op": "eq",
                  "ref": {
                    "input": "help"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cpc2/1.0.1-r1/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cpc2/1.0.1-r1/rev-1/image-01/help/stdout",
                  "logs/bio/tools/cpc2/1.0.1-r1/rev-1/image-01/source/bin/CPC2.py",
                  "logs/bio/tools/cpc2/1.0.1-r1/rev-1/metrics-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/host-01/help/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Show the tagged TAFFISH launcher instructions and its common CPC2 examples. Read it on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/image-01/help/stdout",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/image-01/source/bin/CPC2.py",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/metrics-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "A successful query has exit code zero. No transcript files are opened.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/image-01/help/stdout",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/image-01/source/bin/CPC2.py",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/metrics-01/result.json"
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
      }
    },
    {
      "id": "#package-version",
      "class": "CommandLineTool",
      "label": "Identify the packaged App",
      "doc": "Print the packaged identity cpc2 1.0.1-r1, kind and repository.",
      "baseCommand": [
        "taf-cpc2"
      ],
      "inputs": [
        {
          "id": "version",
          "label": "Identify the packaged App",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--version"
          },
          "doc": "Purpose: Print the packaged identity cpc2 1.0.1-r1, kind and repository.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --version.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version",
            "short": "-v"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Print the packaged identity cpc2 1.0.1-r1, kind and repository. Read it on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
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
          "doc": "Print the packaged identity cpc2 1.0.1-r1, kind and repository. Read it on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "A successful query has exit code zero. No transcript files are opened."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Standard error remains in the runner log. Inspect the declared result locations for other files."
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
          "evidence": "logs/bio/tools/cpc2/1.0.1-r1/rev-1/source/package/docs/help.md"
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
                "input": "version"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "version",
            "label": "Identify the packaged App",
            "doc": "Print the packaged identity cpc2 1.0.1-r1, kind and repository. Read the answer on stdout.",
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
                "doc": "Print the packaged identity cpc2 1.0.1-r1, kind and repository. Read the answer on stdout.",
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
                  "op": "eq",
                  "ref": {
                    "input": "version"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cpc2/1.0.1-r1/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cpc2/1.0.1-r1/rev-1/image-01/help/stdout",
                  "logs/bio/tools/cpc2/1.0.1-r1/rev-1/image-01/source/bin/CPC2.py",
                  "logs/bio/tools/cpc2/1.0.1-r1/rev-1/metrics-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/host-01/version/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Print the packaged identity cpc2 1.0.1-r1, kind and repository. Read it on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/image-01/help/stdout",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/image-01/source/bin/CPC2.py",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/metrics-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "A successful query has exit code zero. No transcript files are opened.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/image-01/help/stdout",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/image-01/source/bin/CPC2.py",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/metrics-01/result.json"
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
      }
    },
    {
      "id": "#native-help",
      "class": "CommandLineTool",
      "label": "Read native CPC2 help",
      "doc": "Print the installed classifier's accepted flags. The launcher spelling taf-cpc2 -- --help reaches the same help.",
      "baseCommand": [
        "taf-cpc2",
        "CPC2.py"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read native CPC2 help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Print the installed classifier's accepted flags. The launcher spelling taf-cpc2 -- --help reaches the same help.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Print the installed classifier's accepted flags. The launcher spelling taf-cpc2 -- --help reaches the same help. Read it on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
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
          "doc": "Print the installed classifier's accepted flags. The launcher spelling taf-cpc2 -- --help reaches the same help. Read it on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "A successful query has exit code zero. No transcript files are opened."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Standard error remains in the runner log. Inspect the declared result locations for other files."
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
          "evidence": "logs/bio/tools/cpc2/1.0.1-r1/rev-1/source/package/docs/help.md"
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
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read native CPC2 help",
            "doc": "Print the installed classifier's accepted flags. The launcher spelling taf-cpc2 -- --help reaches the same help. Read the answer on stdout.",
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
                "doc": "Print the installed classifier's accepted flags. The launcher spelling taf-cpc2 -- --help reaches the same help. Read the answer on stdout.",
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
                  "op": "eq",
                  "ref": {
                    "input": "help"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cpc2/1.0.1-r1/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cpc2/1.0.1-r1/rev-1/image-01/help/stdout",
                  "logs/bio/tools/cpc2/1.0.1-r1/rev-1/image-01/source/bin/CPC2.py",
                  "logs/bio/tools/cpc2/1.0.1-r1/rev-1/metrics-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/native-01/long-help/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Print the installed classifier's accepted flags. The launcher spelling taf-cpc2 -- --help reaches the same help. Read it on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/image-01/help/stdout",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/image-01/source/bin/CPC2.py",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/metrics-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "A successful query has exit code zero. No transcript files are opened.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/image-01/help/stdout",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/image-01/source/bin/CPC2.py",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/metrics-01/result.json"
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
      }
    },
    {
      "id": "#native-version",
      "class": "CommandLineTool",
      "label": "Read the native parser version",
      "doc": "Print CPC2.py 0.1 as reported by its parser. The standalone distribution version stored in the image is 1.0.1.",
      "baseCommand": [
        "taf-cpc2",
        "CPC2.py"
      ],
      "inputs": [
        {
          "id": "version",
          "label": "Read the native parser version",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--version"
          },
          "doc": "Purpose: Print CPC2.py 0.1 as reported by its parser. The standalone distribution version stored in the image is 1.0.1.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --version.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Print CPC2.py 0.1 as reported by its parser. The standalone distribution version stored in the image is 1.0.1. Read it on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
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
          "doc": "Print CPC2.py 0.1 as reported by its parser. The standalone distribution version stored in the image is 1.0.1. Read it on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "A successful query has exit code zero. No transcript files are opened."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Standard error remains in the runner log. Inspect the declared result locations for other files."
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
          "evidence": "logs/bio/tools/cpc2/1.0.1-r1/rev-1/source/package/docs/help.md"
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
                "input": "version"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "version",
            "label": "Read the native parser version",
            "doc": "Print CPC2.py 0.1 as reported by its parser. The standalone distribution version stored in the image is 1.0.1. Read the answer on stdout.",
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
                "doc": "Print CPC2.py 0.1 as reported by its parser. The standalone distribution version stored in the image is 1.0.1. Read the answer on stdout.",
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
                  "op": "eq",
                  "ref": {
                    "input": "version"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cpc2/1.0.1-r1/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cpc2/1.0.1-r1/rev-1/image-01/help/stdout",
                  "logs/bio/tools/cpc2/1.0.1-r1/rev-1/image-01/source/bin/CPC2.py",
                  "logs/bio/tools/cpc2/1.0.1-r1/rev-1/metrics-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/native-01/version/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Print CPC2.py 0.1 as reported by its parser. The standalone distribution version stored in the image is 1.0.1. Read it on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/image-01/help/stdout",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/image-01/source/bin/CPC2.py",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/metrics-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "A successful query has exit code zero. No transcript files are opened.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/image-01/help/stdout",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/image-01/source/bin/CPC2.py",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/metrics-01/result.json"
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
      }
    },
    {
      "id": "#package-compile",
      "class": "CommandLineTool",
      "label": "Preview the compiled launcher",
      "doc": "Inspect generated shell code for the default CPC2 command or a proposed invocation before running it. Compilation writes shell text on stdout and requires no input file to exist.",
      "baseCommand": [
        "taf-cpc2",
        "--compile"
      ],
      "inputs": [
        {
          "id": "fasta_path",
          "label": "Proposed FASTA path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "-i",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Place the proposed input path in the compiled CPC2 command.\nValue: A literal path string. The compiler does not open this file.\nIf omitted: Preview the default program or the other explicitly supplied words.\nConditions: This is a compile-only path. Classifying data requires an existing named FASTA.\nExample: Use transcripts.fa to preview the six-record analysis.",
          "taffish:cli": {
            "origin": "local",
            "short": "-i"
          }
        },
        {
          "id": "prefix",
          "label": "Proposed output prefix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Show the intended output prefix in the generated shell program.\nValue: A literal prefix string.\nIf omitted: Leave CPC2's output prefix unspecified in the generated command.\nConditions: No result is created during this preview.\nExample: Use preview to inspect a future preview.txt destination.",
          "taffish:cli": {
            "origin": "local",
            "short": "-o"
          }
        },
        {
          "id": "reverse",
          "label": "Preview the two-strand search",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "-r"
          },
          "doc": "Purpose: Show the switch that will request both orientations in the compiled command.\nValue: A switch taking no value.\nIf omitted: Leave this switch out of the generated command.\nConditions: Previewing the switch does not start CPC2.\nExample: Enable -r in the analysis preview.",
          "taffish:cli": {
            "origin": "local",
            "short": "-r"
          }
        },
        {
          "id": "orf_start",
          "label": "Preview coordinate reporting",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--ORF"
          },
          "doc": "Purpose: Show the switch that will request the extra ORF_Start column in the compiled command.\nValue: A switch taking no value.\nIf omitted: Leave this switch out of the generated command.\nConditions: Previewing the switch does not start CPC2.\nExample: Enable --ORF in the analysis preview.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ORF"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the generated shell program on stdout. The preview creates no CPC2 report.",
          "outputBinding": {
            "glob": "capture.stdout"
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
          "doc": "Read the generated shell program on stdout. The preview creates no CPC2 report."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read compiler diagnostics on stderr."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Standard error remains in the runner log. Inspect the declared result locations for other files."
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
          "evidence": "logs/bio/tools/cpc2/1.0.1-r1/rev-1/source/package/docs/help.md"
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
                "input": "fasta_path"
              },
              {
                "input": "prefix"
              },
              {
                "input": "reverse"
              },
              {
                "input": "orf_start"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "default",
            "label": "Preview the default launcher",
            "doc": "Print and inspect the generated command on stdout.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta_path"
              },
              {
                "input": "prefix"
              },
              {
                "input": "reverse"
              },
              {
                "input": "orf_start"
              }
            ],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print and inspect the generated command on stdout.",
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
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fasta_path"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "prefix"
                        }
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
                              "input": "reverse"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "reverse"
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
                              "input": "orf_start"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "orf_start"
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
                  "logs/bio/tools/cpc2/1.0.1-r1/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cpc2/1.0.1-r1/rev-1/image-01/help/stdout",
                  "logs/bio/tools/cpc2/1.0.1-r1/rev-1/image-01/source/bin/CPC2.py",
                  "logs/bio/tools/cpc2/1.0.1-r1/rev-1/metrics-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/host-01/compile/stdout"
            ]
          },
          {
            "key": "analysis",
            "label": "Preview a transcript classification",
            "doc": "Print and inspect the generated command on stdout.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta_path"
              },
              {
                "input": "prefix"
              },
              {
                "input": "reverse"
              },
              {
                "input": "orf_start"
              }
            ],
            "common": [
              {
                "input": "fasta_path"
              },
              {
                "input": "prefix"
              },
              {
                "input": "reverse"
              },
              {
                "input": "orf_start"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print and inspect the generated command on stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta_path"
                    },
                    "value": "transcripts.fa"
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "preview"
                  },
                  {
                    "ref": {
                      "input": "reverse"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "orf_start"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-analysis",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "fasta_path"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cpc2/1.0.1-r1/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cpc2/1.0.1-r1/rev-1/image-01/help/stdout",
                  "logs/bio/tools/cpc2/1.0.1-r1/rev-1/image-01/source/bin/CPC2.py",
                  "logs/bio/tools/cpc2/1.0.1-r1/rev-1/metrics-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/host-01/compile-analysis/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the generated shell program on stdout. The preview creates no CPC2 report.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/image-01/help/stdout",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/image-01/source/bin/CPC2.py",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/metrics-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read compiler diagnostics on stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/image-01/help/stdout",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/image-01/source/bin/CPC2.py",
              "logs/bio/tools/cpc2/1.0.1-r1/rev-1/metrics-01/result.json"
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
