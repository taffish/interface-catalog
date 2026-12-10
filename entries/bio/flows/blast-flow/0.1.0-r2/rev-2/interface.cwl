{
  "cwlVersion": "v1.2",
  "$namespaces": {
    "taffish": "https://taffish.com/ns/cwl#"
  },
  "taffish:profile": "help-v1-draft5",
  "taffish:app": {
    "name": "blast-flow",
    "command": "taf-blast-flow",
    "version": "0.1.0-r2",
    "repository": "https://github.com/taffish/blast-flow"
  },
  "taffish:revision": 2,
  "taffish:status": "ready",
  "taffish:entryCoverage": "complete",
  "taffish:entryBasis": "The fixed package provides one public Flow launcher. Five search programs are values of its --program option. The launcher also has leading control options.",
  "taffish:baseLanguage": "en",
  "class": "CommandLineTool",
  "id": "#main",
  "baseCommand": [
    "taf-blast-flow"
  ],
  "label": "Compare local FASTA records with a freshly built BLAST database",
  "doc": "Supply two local FASTA files in distinct roles: subject records for database construction and query records to compare. Choose a usage by query and subject molecule types, and whether translation is needed. Both steps call taf-blast-v2.17.0-r1. Use a fresh working directory or fresh output names to preserve earlier work. The native launcher accepts leading --help (-h) and --version (-v) with no input files, --compile followed by analysis arguments to print the shell, and -- before analysis arguments to stop parsing launcher controls.\n\nTo pass extra arguments on the native Flow command line, add @NAME: followed by the child arguments and close the block with @:. Use the matching package version and command below for option help. The Flow supplies its own inputs, outputs and step settings. These slots are manual and have no typed CWL input. When a block is omitted, makeblastdb-step uses --makeblastdb-extra and blast-step uses --blast-extra, each empty by default. An explicit block replaces the corresponding legacy value for that step; the other step keeps its own default.\n@makeblastdb-step: → blast 2.17.0-r1 / makeblastdb\n@blast-step: → blast 2.17.0-r1 / --program selection (blastn, blastp, blastx, tblastn or tblastx)",
  "inputs": [
    {
      "id": "db_fasta",
      "type": "File",
      "label": "Subject FASTA",
      "doc": "Purpose: Build the local database from the subject sequences you want to search.\nValue: Supply one readable FASTA file containing records of the molecule type required by the chosen program. This is the source FASTA, not an existing database prefix.\nIf omitted: An analysis invocation requires a subject FASTA.\nConditions: Use nucleotide subjects for blastn, tblastn and tblastx. Use protein subjects for blastp and blastx. The auto database setting follows the program and does not inspect the letters in the file.\nExample: fixtures/subject-nucleotide.fa supplies the nucleotide records in the default example.",
      "inputBinding": {
        "prefix": "--db-fasta",
        "position": 1
      },
      "taffish:cli": {
        "long": "--db-fasta",
        "origin": "local",
        "short": "-d"
      },
      "taffish:inputRole": "input-path"
    },
    {
      "id": "query",
      "type": "File",
      "label": "Query FASTA",
      "doc": "Purpose: Select the sequences to compare with the database built from the subject FASTA.\nValue: Supply one readable FASTA file with query records. The file may contain several records.\nIf omitted: An analysis invocation requires a query FASTA.\nConditions: Use nucleotide queries for blastn, blastx and tblastx. Use protein queries for blastp and tblastn. This Flow reads both FASTA inputs from files.\nExample: fixtures/query-protein.fa supplies the protein queries in protein-against-protein.",
      "inputBinding": {
        "prefix": "--query",
        "position": 2
      },
      "taffish:cli": {
        "long": "--query",
        "origin": "local",
        "short": "-q"
      },
      "taffish:inputRole": "input-path"
    },
    {
      "id": "program",
      "type": [
        "null",
        {
          "type": "enum",
          "symbols": [
            "blastn",
            "blastp",
            "blastx",
            "tblastn",
            "tblastx"
          ]
        }
      ],
      "label": "Sequence comparison",
      "doc": "Purpose: Choose how the query and subject records are compared.\nValue: blastn compares nucleotides, blastp compares proteins, blastx translates the nucleotide query, tblastn translates nucleotide subjects for a protein query, and tblastx compares translated nucleotide queries with translated nucleotide subjects.\nIf omitted: Use blastn.\nConditions: The selected program determines the required molecule types. An explicit database type must agree with this program.\nExample: blastp selects a protein query and protein subjects.",
      "inputBinding": {
        "prefix": "--program",
        "position": 3
      },
      "taffish:cli": {
        "long": "--program",
        "origin": "local",
        "short": "-p"
      },
      "taffish:nativeDefault": {
        "doc": "If omitted, the Flow uses blastn."
      }
    },
    {
      "id": "dbtype",
      "type": [
        "null",
        {
          "type": "enum",
          "symbols": [
            "auto",
            "nucl",
            "prot"
          ]
        }
      ],
      "label": "Database molecule type",
      "doc": "Purpose: Choose the molecule type used when building the local database.\nValue: auto follows the program, nucl specifies nucleotide subjects and prot specifies protein subjects.\nIf omitted: The Flow uses auto.\nConditions: blastn, tblastn and tblastx accept nucl or auto. blastp and blastx accept prot or auto. An incompatible explicit type stops the Flow before database construction.\nExample: prot explicitly selects the protein database used by blastp.",
      "inputBinding": {
        "prefix": "--dbtype",
        "position": 4
      },
      "taffish:cli": {
        "long": "--dbtype",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "If omitted, the Flow maps the selected program to the database type."
      }
    },
    {
      "id": "db_prefix",
      "type": "string?",
      "label": "Database file prefix",
      "doc": "Purpose: Choose where the rebuilt local database files will be written and kept.\nValue: Give one output prefix including a basename, for example a directory and a shared filename stem. The database consists of several files.\nIf omitted: Use blast-flow-db/blastdb in the working directory.\nConditions: The Flow creates parent directories as needed and rebuilds at the prefix each run. Choose a fresh prefix to preserve earlier files. The tagged help advises paths without whitespace.\nExample: study-db/proteins places the database files under study-db/ with stem proteins.",
      "inputBinding": {
        "prefix": "--db-prefix",
        "position": 5
      },
      "taffish:cli": {
        "long": "--db-prefix",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "The native prefix is blast-flow-db/blastdb."
      },
      "taffish:inputRole": "output-path"
    },
    {
      "id": "out",
      "type": "string?",
      "label": "Search result file",
      "doc": "Purpose: Write the selected search format to a named result file.\nValue: Give one destination filename, relative to the native working directory or absolute where writable.\nIf omitted: Write blast-flow.out.tsv in the working directory.\nConditions: The Flow creates parent directories and has no existing-output guard. Use a fresh path to preserve previous results. Choose a name appropriate for the requested output format.\nExample: results/protein-hits.tsv selects a tabular result for the protein example.",
      "inputBinding": {
        "prefix": "--out",
        "position": 6
      },
      "taffish:cli": {
        "long": "--out",
        "origin": "local",
        "short": "-o"
      },
      "taffish:nativeDefault": {
        "doc": "The native result filename is blast-flow.out.tsv."
      },
      "taffish:inputRole": "output-path"
    },
    {
      "id": "outfmt",
      "type": "string?",
      "label": "BLAST result format",
      "doc": "Purpose: Choose the output representation and, in tabular mode, the result columns.\nValue: Give a single BLAST+ format string. With format 6, add space-separated column names in the desired order. Keep the whole value together.\nIf omitted: The Flow passes 6 for BLAST tabular output.\nConditions: The Flow passes the string to its BLAST+ dependency. Available format codes and column names depend on that tool. A filename extension does not select the format.\nExample: 6 qseqid sseqid pident length writes query ID, subject ID, percent identity and alignment length as ordered columns.",
      "inputBinding": {
        "prefix": "--outfmt",
        "position": 7
      },
      "taffish:cli": {
        "long": "--outfmt",
        "origin": "local",
        "short": "-f"
      },
      "taffish:nativeDefault": {
        "doc": "The native format string is 6."
      }
    },
    {
      "id": "threads",
      "type": "int?",
      "label": "Search threads",
      "doc": "Purpose: Set the number of threads requested for the search step.\nValue: Give a positive integer thread count.\nIf omitted: Use one search thread.\nConditions: The Flow rejects nonpositive counts and passes this value only to the search command as -num_threads.\nExample: 2 requests two search threads.",
      "inputBinding": {
        "prefix": "--threads",
        "position": 8
      },
      "taffish:cli": {
        "long": "--threads",
        "origin": "local",
        "short": "-t"
      },
      "taffish:nativeDefault": {
        "doc": "The native search thread count is 1."
      }
    },
    {
      "id": "makeblastdb_extra",
      "type": "string?",
      "label": "Additional database builder arguments",
      "doc": "Purpose: Append options to the database construction step.\nValue: Give one argument string using syntax understood by the pinned makeblastdb. The native launcher receives the complete string with the equals form.\nIf omitted: Pass no additional builder arguments.\nConditions: This is native command argument text. Internal options and quoting are handled in downstream compilation. Use distinct option names that do not override the Flow settings. Generic form execution for arbitrary text has not been verified.\nExample: -parse_seqids requests parsing of FASTA record identifiers when building the example database.",
      "inputBinding": {
        "prefix": "--makeblastdb-extra=",
        "position": 9,
        "separate": false
      },
      "taffish:cli": {
        "long": "--makeblastdb-extra",
        "origin": "local"
      }
    },
    {
      "id": "blast_extra",
      "type": "string?",
      "label": "Additional search arguments",
      "doc": "Purpose: Append options to the chosen BLAST search command.\nValue: Give one native argument string. When it starts with a dash, join the option name and value with an equals sign.\nIf omitted: Pass no additional search arguments.\nConditions: The value is interpreted as native argument text for the chosen search program. Review the selected program’s own option syntax. The few compiled examples do not establish arbitrary quoting behavior.\nExample: -task blastn-short selects a short-query task in the custom tabular example.",
      "inputBinding": {
        "prefix": "--blast-extra=",
        "position": 10,
        "separate": false
      },
      "taffish:cli": {
        "long": "--blast-extra",
        "origin": "local"
      }
    }
  ],
  "outputs": [],
  "taffish:streams": {
    "stdout": {
      "role": "diagnostic",
      "doc": "Dependency tool messages can go to stdout; hits are written to the result path."
    },
    "stderr": {
      "role": "diagnostic",
      "doc": "The Flow and its tools can report errors and diagnostics here."
    }
  },
  "taffish:coverage": {
    "inputs": "partial",
    "outputs": "partial",
    "missingInputs": [
      "Leading launcher --help (-h), --version (-v), --compile and -- are documented for manual use.",
      "Native @makeblastdb-step: ... @: and @blast-step: ... @: argument blocks have no separate form binding."
    ],
    "missingOutputs": [
      "Result file and database file family have no CWL collection ports."
    ],
    "basis": "All ten named analysis options are described. --out and --db-prefix are optional native overrides. The draft5 glob subset cannot express the fallback from an omitted override to a default file or the dynamic family of files. The result descriptions give the native paths."
  },
  "taffish:verification": [
    {
      "kind": "documentation",
      "result": "pass",
      "scope": [
        "Compared public launcher, analysis options, molecule-type mapping, native defaults and outputs with the fixed release."
      ],
      "evidence": "https://github.com/taffish/blast-flow/blob/f0f296461274a139e066de4948f8d7a3d2e76d8f/docs/help.md",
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
        "key": "positive-threads",
        "assert": {
          "op": "ge",
          "ref": {
            "input": "threads"
          },
          "value": 1
        },
        "doc": "Use at least one search thread.",
        "severity": "error",
        "evidence": [
          "https://github.com/taffish/blast-flow/blob/f0f296461274a139e066de4948f8d7a3d2e76d8f/src/main.taf#L60-L70"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "threads"
          }
        }
      },
      {
        "key": "nucleotide-database-program",
        "assert": {
          "op": "any",
          "args": [
            {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "program"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "program"
                  },
                  "value": "blastn"
                }
              ]
            },
            {
              "op": "eq",
              "ref": {
                "input": "program"
              },
              "value": "tblastn"
            },
            {
              "op": "eq",
              "ref": {
                "input": "program"
              },
              "value": "tblastx"
            }
          ]
        },
        "doc": "An explicitly nucleotide database requires blastn, tblastn or tblastx.",
        "severity": "error",
        "evidence": [
          "https://github.com/taffish/blast-flow/blob/f0f296461274a139e066de4948f8d7a3d2e76d8f/src/main.taf#L27-L58"
        ],
        "when": {
          "op": "eq",
          "ref": {
            "input": "dbtype"
          },
          "value": "nucl"
        }
      },
      {
        "key": "protein-database-program",
        "assert": {
          "op": "any",
          "args": [
            {
              "op": "eq",
              "ref": {
                "input": "program"
              },
              "value": "blastp"
            },
            {
              "op": "eq",
              "ref": {
                "input": "program"
              },
              "value": "blastx"
            }
          ]
        },
        "doc": "An explicitly protein database requires blastp or blastx.",
        "severity": "error",
        "evidence": [
          "https://github.com/taffish/blast-flow/blob/f0f296461274a139e066de4948f8d7a3d2e76d8f/src/main.taf#L27-L58"
        ],
        "when": {
          "op": "eq",
          "ref": {
            "input": "dbtype"
          },
          "value": "prot"
        }
      }
    ],
    "scenarios": [
      {
        "key": "nucleotide-against-nucleotide",
        "level": "basic",
        "kind": "analysis",
        "label": "Compare nucleotide queries with nucleotide subjects",
        "doc": "Select blastn for nucleotide query records and nucleotide subject records. The Flow builds the local database from the subject records before searching it. If the program is omitted the Flow uses blastn.",
        "context": {
          "stdin": "unused",
          "doc": "Supply both FASTA files by path. No sequence data are read from stdin."
        },
        "inputs": [
          {
            "input": "db_fasta"
          },
          {
            "input": "query"
          },
          {
            "input": "program"
          },
          {
            "input": "dbtype"
          },
          {
            "input": "db_prefix"
          },
          {
            "input": "out"
          },
          {
            "input": "outfmt"
          },
          {
            "input": "threads"
          },
          {
            "input": "makeblastdb_extra"
          },
          {
            "input": "blast_extra"
          }
        ],
        "common": [
          {
            "input": "db_fasta"
          },
          {
            "input": "query"
          }
        ],
        "rules": [
          {
            "key": "select-blastn",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "program"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "program"
                  },
                  "value": "blastn"
                }
              ]
            },
            "doc": "Use the program described by this scenario.",
            "severity": "error",
            "evidence": [
              "https://github.com/taffish/blast-flow/blob/f0f296461274a139e066de4948f8d7a3d2e76d8f/src/main.taf#L2-L7"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Prepare one local nucleotide query FASTA and one local nucleotide subject FASTA at the example paths. Work in a fresh directory so the default database and result names are available.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "db_fasta"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/subject-nucleotide.fa"
                }
              },
              {
                "ref": {
                  "input": "query"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/query-nucleotide.fa"
                }
              }
            ]
          },
          {
            "key": "custom-table",
            "doc": "Use a short nucleotide query and nucleotide subjects with simple unique record identifiers. Select explicit destination names and four output columns. The two extra arguments apply to separate steps.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "db_fasta"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/subject-nucleotide.fa"
                }
              },
              {
                "ref": {
                  "input": "query"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/query-nucleotide.fa"
                }
              },
              {
                "ref": {
                  "input": "program"
                },
                "value": "blastn"
              },
              {
                "ref": {
                  "input": "dbtype"
                },
                "value": "auto"
              },
              {
                "ref": {
                  "input": "db_prefix"
                },
                "value": "study-db/nucleotides"
              },
              {
                "ref": {
                  "input": "out"
                },
                "value": "results/nucleotide-hits.tsv"
              },
              {
                "ref": {
                  "input": "outfmt"
                },
                "value": "6 qseqid sseqid pident length"
              },
              {
                "ref": {
                  "input": "threads"
                },
                "value": 2
              },
              {
                "ref": {
                  "input": "makeblastdb_extra"
                },
                "value": "-parse_seqids"
              },
              {
                "ref": {
                  "input": "blast_extra"
                },
                "value": "-task blastn-short"
              }
            ]
          }
        ],
        "results": [
          "hits",
          "database",
          "directories",
          "progress",
          "errors"
        ],
        "evidence": [
          "https://github.com/taffish/blast-flow/blob/f0f296461274a139e066de4948f8d7a3d2e76d8f/docs/help.md#L18-L45",
          "https://github.com/taffish/blast-flow/blob/f0f296461274a139e066de4948f8d7a3d2e76d8f/README.md",
          "https://github.com/taffish/blast-flow/blob/f0f296461274a139e066de4948f8d7a3d2e76d8f/src/main.taf#L27-L58"
        ]
      },
      {
        "key": "protein-against-protein",
        "level": "basic",
        "kind": "analysis",
        "label": "Compare protein queries with protein subjects",
        "doc": "Select blastp for protein query records and protein subject records. The Flow builds the local database from the subject records before searching it. Set --program to blastp.",
        "context": {
          "stdin": "unused",
          "doc": "Supply both FASTA files by path. No sequence data are read from stdin."
        },
        "inputs": [
          {
            "input": "db_fasta"
          },
          {
            "input": "query"
          },
          {
            "input": "program"
          },
          {
            "input": "dbtype"
          },
          {
            "input": "db_prefix"
          },
          {
            "input": "out"
          },
          {
            "input": "outfmt"
          },
          {
            "input": "threads"
          },
          {
            "input": "makeblastdb_extra"
          },
          {
            "input": "blast_extra"
          }
        ],
        "common": [
          {
            "input": "db_fasta"
          },
          {
            "input": "query"
          },
          {
            "input": "program"
          }
        ],
        "rules": [
          {
            "key": "select-blastp",
            "assert": {
              "op": "eq",
              "ref": {
                "input": "program"
              },
              "value": "blastp"
            },
            "doc": "Use the program described by this scenario.",
            "severity": "error",
            "evidence": [
              "https://github.com/taffish/blast-flow/blob/f0f296461274a139e066de4948f8d7a3d2e76d8f/src/main.taf#L2-L7"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Prepare one local protein query FASTA and one local protein subject FASTA at the example paths. Work in a fresh directory so the default database and result names are available.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "db_fasta"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/subject-protein.fa"
                }
              },
              {
                "ref": {
                  "input": "query"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/query-protein.fa"
                }
              },
              {
                "ref": {
                  "input": "program"
                },
                "value": "blastp"
              }
            ]
          },
          {
            "key": "named-protein-output",
            "doc": "Use the two protein FASTA files, explicitly select protein subjects and start with an unused prefix and result filename.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "db_fasta"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/subject-protein.fa"
                }
              },
              {
                "ref": {
                  "input": "query"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/query-protein.fa"
                }
              },
              {
                "ref": {
                  "input": "program"
                },
                "value": "blastp"
              },
              {
                "ref": {
                  "input": "dbtype"
                },
                "value": "prot"
              },
              {
                "ref": {
                  "input": "db_prefix"
                },
                "value": "study-db/proteins"
              },
              {
                "ref": {
                  "input": "out"
                },
                "value": "results/protein-hits.tsv"
              }
            ]
          }
        ],
        "results": [
          "hits",
          "database",
          "directories",
          "progress",
          "errors"
        ],
        "evidence": [
          "https://github.com/taffish/blast-flow/blob/f0f296461274a139e066de4948f8d7a3d2e76d8f/docs/help.md#L18-L45",
          "https://github.com/taffish/blast-flow/blob/f0f296461274a139e066de4948f8d7a3d2e76d8f/README.md",
          "https://github.com/taffish/blast-flow/blob/f0f296461274a139e066de4948f8d7a3d2e76d8f/src/main.taf#L27-L58"
        ]
      },
      {
        "key": "translated-query-against-protein",
        "level": "basic",
        "kind": "analysis",
        "label": "Compare translated nucleotide queries with protein subjects",
        "doc": "Select blastx for nucleotide query records and protein subject records. The Flow builds the local database from the subject records before searching it. Set --program to blastx.",
        "context": {
          "stdin": "unused",
          "doc": "Supply both FASTA files by path. No sequence data are read from stdin."
        },
        "inputs": [
          {
            "input": "db_fasta"
          },
          {
            "input": "query"
          },
          {
            "input": "program"
          },
          {
            "input": "dbtype"
          },
          {
            "input": "db_prefix"
          },
          {
            "input": "out"
          },
          {
            "input": "outfmt"
          },
          {
            "input": "threads"
          },
          {
            "input": "makeblastdb_extra"
          },
          {
            "input": "blast_extra"
          }
        ],
        "common": [
          {
            "input": "db_fasta"
          },
          {
            "input": "query"
          },
          {
            "input": "program"
          }
        ],
        "rules": [
          {
            "key": "select-blastx",
            "assert": {
              "op": "eq",
              "ref": {
                "input": "program"
              },
              "value": "blastx"
            },
            "doc": "Use the program described by this scenario.",
            "severity": "error",
            "evidence": [
              "https://github.com/taffish/blast-flow/blob/f0f296461274a139e066de4948f8d7a3d2e76d8f/src/main.taf#L2-L7"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Prepare one local nucleotide query FASTA and one local protein subject FASTA at the example paths. Work in a fresh directory so the default database and result names are available.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "db_fasta"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/subject-protein.fa"
                }
              },
              {
                "ref": {
                  "input": "query"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/query-nucleotide.fa"
                }
              },
              {
                "ref": {
                  "input": "program"
                },
                "value": "blastx"
              }
            ]
          }
        ],
        "results": [
          "hits",
          "database",
          "directories",
          "progress",
          "errors"
        ],
        "evidence": [
          "https://github.com/taffish/blast-flow/blob/f0f296461274a139e066de4948f8d7a3d2e76d8f/docs/help.md#L18-L45",
          "https://github.com/taffish/blast-flow/blob/f0f296461274a139e066de4948f8d7a3d2e76d8f/README.md",
          "https://github.com/taffish/blast-flow/blob/f0f296461274a139e066de4948f8d7a3d2e76d8f/src/main.taf#L27-L58"
        ]
      },
      {
        "key": "protein-against-translated-subject",
        "level": "basic",
        "kind": "analysis",
        "label": "Compare protein queries with translated nucleotide subjects",
        "doc": "Select tblastn for protein query records and nucleotide subject records. The Flow builds the local database from the subject records before searching it. Set --program to tblastn.",
        "context": {
          "stdin": "unused",
          "doc": "Supply both FASTA files by path. No sequence data are read from stdin."
        },
        "inputs": [
          {
            "input": "db_fasta"
          },
          {
            "input": "query"
          },
          {
            "input": "program"
          },
          {
            "input": "dbtype"
          },
          {
            "input": "db_prefix"
          },
          {
            "input": "out"
          },
          {
            "input": "outfmt"
          },
          {
            "input": "threads"
          },
          {
            "input": "makeblastdb_extra"
          },
          {
            "input": "blast_extra"
          }
        ],
        "common": [
          {
            "input": "db_fasta"
          },
          {
            "input": "query"
          },
          {
            "input": "program"
          }
        ],
        "rules": [
          {
            "key": "select-tblastn",
            "assert": {
              "op": "eq",
              "ref": {
                "input": "program"
              },
              "value": "tblastn"
            },
            "doc": "Use the program described by this scenario.",
            "severity": "error",
            "evidence": [
              "https://github.com/taffish/blast-flow/blob/f0f296461274a139e066de4948f8d7a3d2e76d8f/src/main.taf#L2-L7"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Prepare one local protein query FASTA and one local nucleotide subject FASTA at the example paths. Work in a fresh directory so the default database and result names are available.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "db_fasta"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/subject-nucleotide.fa"
                }
              },
              {
                "ref": {
                  "input": "query"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/query-protein.fa"
                }
              },
              {
                "ref": {
                  "input": "program"
                },
                "value": "tblastn"
              }
            ]
          }
        ],
        "results": [
          "hits",
          "database",
          "directories",
          "progress",
          "errors"
        ],
        "evidence": [
          "https://github.com/taffish/blast-flow/blob/f0f296461274a139e066de4948f8d7a3d2e76d8f/docs/help.md#L18-L45",
          "https://github.com/taffish/blast-flow/blob/f0f296461274a139e066de4948f8d7a3d2e76d8f/README.md",
          "https://github.com/taffish/blast-flow/blob/f0f296461274a139e066de4948f8d7a3d2e76d8f/src/main.taf#L27-L58"
        ]
      },
      {
        "key": "translated-query-against-translated-subject",
        "level": "basic",
        "kind": "analysis",
        "label": "Compare translated nucleotide queries with translated nucleotide subjects",
        "doc": "Select tblastx for nucleotide query records and nucleotide subject records. The Flow builds the local database from the subject records before searching it. Set --program to tblastx.",
        "context": {
          "stdin": "unused",
          "doc": "Supply both FASTA files by path. No sequence data are read from stdin."
        },
        "inputs": [
          {
            "input": "db_fasta"
          },
          {
            "input": "query"
          },
          {
            "input": "program"
          },
          {
            "input": "dbtype"
          },
          {
            "input": "db_prefix"
          },
          {
            "input": "out"
          },
          {
            "input": "outfmt"
          },
          {
            "input": "threads"
          },
          {
            "input": "makeblastdb_extra"
          },
          {
            "input": "blast_extra"
          }
        ],
        "common": [
          {
            "input": "db_fasta"
          },
          {
            "input": "query"
          },
          {
            "input": "program"
          }
        ],
        "rules": [
          {
            "key": "select-tblastx",
            "assert": {
              "op": "eq",
              "ref": {
                "input": "program"
              },
              "value": "tblastx"
            },
            "doc": "Use the program described by this scenario.",
            "severity": "error",
            "evidence": [
              "https://github.com/taffish/blast-flow/blob/f0f296461274a139e066de4948f8d7a3d2e76d8f/src/main.taf#L2-L7"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Prepare one local nucleotide query FASTA and one local nucleotide subject FASTA at the example paths. Work in a fresh directory so the default database and result names are available.",
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            },
            "values": [
              {
                "ref": {
                  "input": "db_fasta"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/subject-nucleotide.fa"
                }
              },
              {
                "ref": {
                  "input": "query"
                },
                "value": {
                  "class": "File",
                  "location": "fixtures/query-nucleotide.fa"
                }
              },
              {
                "ref": {
                  "input": "program"
                },
                "value": "tblastx"
              }
            ]
          }
        ],
        "results": [
          "hits",
          "database",
          "directories",
          "progress",
          "errors"
        ],
        "evidence": [
          "https://github.com/taffish/blast-flow/blob/f0f296461274a139e066de4948f8d7a3d2e76d8f/docs/help.md#L18-L45",
          "https://github.com/taffish/blast-flow/blob/f0f296461274a139e066de4948f8d7a3d2e76d8f/README.md",
          "https://github.com/taffish/blast-flow/blob/f0f296461274a139e066de4948f8d7a3d2e76d8f/src/main.taf#L27-L58"
        ]
      }
    ],
    "results": [
      {
        "key": "hits",
        "label": "Read the search output",
        "doc": "The selected program writes one principal result file under --out, or blast-flow.out.tsv in the working directory. The default format 6 is tab-separated. Its rows describe alignments; a search need not produce any hit rows. Other formats change the layout.",
        "kind": "file",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/blast-flow/blob/f0f296461274a139e066de4948f8d7a3d2e76d8f/docs/help.md#L29-L34"
        ]
      },
      {
        "key": "database",
        "label": "Find the retained database files",
        "doc": "makeblastdb builds a family of files at --db-prefix, or blast-flow-db/blastdb by default. Files stay on disk after the search. The suffixes and count depend on database type, contents and builder options.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/blast-flow/blob/f0f296461274a139e066de4948f8d7a3d2e76d8f/docs/help.md#L71-L79"
        ]
      },
      {
        "key": "directories",
        "label": "Locate created parent directories",
        "doc": "The Flow calls mkdir -p for parent directories of the database prefix and result path. Existing paths are reused and the database is rebuilt every time.",
        "kind": "directory",
        "quantity": "zero-or-more",
        "evidence": [
          "https://github.com/taffish/blast-flow/blob/f0f296461274a139e066de4948f8d7a3d2e76d8f/src/main.taf#L72-L91"
        ]
      },
      {
        "key": "progress",
        "label": "Read tool messages",
        "doc": "The outer Flow does not send its named result file to stdout. Its two dependency steps inherit stdout and can write tool messages.",
        "kind": "stdout",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/blast-flow/blob/f0f296461274a139e066de4948f8d7a3d2e76d8f/src/main.taf#L85-L94"
        ]
      },
      {
        "key": "errors",
        "label": "Read diagnostics",
        "doc": "Flow checks for unsupported programs, invalid database types, program/type mismatches and invalid thread counts write diagnostics to stderr. Tool failures can also leave partial database or result files.",
        "kind": "stderr",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/blast-flow/blob/f0f296461274a139e066de4948f8d7a3d2e76d8f/src/main.taf#L25-L70"
        ]
      }
    ],
    "coverage": {
      "rules": "partial",
      "scenarios": "partial",
      "results": "partial",
      "bindings": "partial",
      "basis": "All five search programs have distinct basic use cases. Native database-type compatibility and positive threads have structured rules. The typed examples cover all ten named options. FASTA content, downstream option interpretation, launcher controls, arbitrary shell quoting and exact file collection are outside the structured checks."
    }
  }
}
