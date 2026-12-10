{
  "cwlVersion": "v1.2",
  "$namespaces": {
    "taffish": "https://taffish.com/ns/cwl#"
  },
  "taffish:profile": "help-v1-draft5",
  "taffish:app": {
    "name": "blast-flow",
    "command": "taf-blast-flow",
    "version": "0.3.0-r1",
    "repository": "https://github.com/taffish/blast-flow"
  },
  "taffish:revision": 1,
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
  "doc": "Supply two local FASTA files in distinct roles: subject records for database construction and query records to compare. Choose a usage by query and subject molecule types, and whether translation is needed. Choose a new dedicated output directory for the version check, database build, result, logs and provenance. The Flow calls taf-blast-v2.17.0-r1. The native launcher accepts leading --help (-h) and --version (-v) with no input files, --compile followed by analysis arguments to print the shell, and -- before analysis arguments to stop parsing launcher controls.\nFor additional native options the release documents two optional expert blocks on the CLI. Both are empty when omitted. Supply the opening marker, the native option words and a separate closing @:. Each block is appended only to its named stage, after that stage’s legacy extra string. For local FASTA files with unique record identifiers, @makeblastdb-step: -parse_seqids @: requests identifier parsing when building the database. For a short nucleotide query, @blast-step: -task blastn-short @: selects the native short-query task in the search stage. Keep Flow-managed paths, format and thread options consistent with the provenance record. The release excludes literal double quotes from both blocks. These two blocks are described for manual entry. The typed examples below use the supported legacy named options when showing optional passthrough.",
  "inputs": [
    {
      "id": "db_fasta",
      "type": "File",
      "label": "Subject FASTA",
      "doc": "Purpose: Build the local database from the subject sequences you want to search.\nValue: Supply one readable FASTA file containing records of the molecule type required by the chosen program. This is the source FASTA, not an existing database prefix.\nIf omitted: An analysis invocation requires a subject FASTA.\nConditions: Use nucleotide subjects for blastn, tblastn and tblastx. Use protein subjects for blastp and blastx. The auto database setting follows the program and does not inspect the letters in the file. The release excludes literal double-quote characters from this value.\nExample: fixtures/subject-nucleotide.fa supplies the nucleotide records in the default example.",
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
      "doc": "Purpose: Select the sequences to compare with the database built from the subject FASTA.\nValue: Supply one readable FASTA file with query records. The file may contain several records.\nIf omitted: An analysis invocation requires a query FASTA.\nConditions: Use nucleotide queries for blastn, blastx and tblastx. Use protein queries for blastp and tblastn. This Flow reads both FASTA inputs from files. The release excludes literal double-quote characters from this value.\nExample: fixtures/query-protein.fa supplies the protein queries in protein-against-protein.",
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
      "id": "outdir",
      "type": "string",
      "label": "Dedicated output directory",
      "doc": "Purpose: Place input records, logs, database files, hits and provenance under one directory.\nValue: Give one dedicated directory path, relative to the current directory or absolute on the native CLI.\nIf omitted: The launcher requires an output directory for every analysis mode.\nConditions: Use a new path by default. Empty text, a single dot, two dots and the filesystem root are refused. Existing directories require --force. A regular file cannot be reused. For CWL collection use a relative destination within the runner output directory. The release excludes literal double-quote characters from this value.\nExample: protein-out places the default result at protein-out/03_results/blast_hits.tsv.",
      "inputBinding": {
        "prefix": "--outdir",
        "position": 5
      },
      "taffish:cli": {
        "long": "--outdir",
        "origin": "local"
      },
      "taffish:inputRole": "output-path"
    },
    {
      "id": "db_name",
      "type": "string?",
      "label": "Database basename",
      "doc": "Purpose: Choose the shared stem of files in the retained local database.\nValue: Give one nonempty basename without a slash. The Flow supplies the parent directory 02_intermediate/blastdb/ under --outdir.\nIf omitted: Use the basename blastdb.\nConditions: The database is rebuilt each run. A prefix path or a directory is not a basename. The release excludes literal double-quote characters from this value.\nExample: protein_library creates the database family under 02_intermediate/blastdb/ with that stem.",
      "inputBinding": {
        "prefix": "--db-name",
        "position": 6
      },
      "taffish:cli": {
        "long": "--db-name",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "The native database basename is blastdb."
      },
      "taffish:inputRole": "output-path"
    },
    {
      "id": "result_name",
      "type": "string?",
      "label": "Search result basename",
      "doc": "Purpose: Choose the filename for the primary search result in 03_results/.\nValue: Give one nonempty filename without a slash. The enclosing run directory is supplied by --outdir.\nIf omitted: Use blast_hits.tsv under 03_results/.\nConditions: The selected BLAST format controls the contents. Choose an appropriate filename for custom formats. Use --outdir to choose the parent run directory. The release excludes literal double-quote characters from this value.\nExample: protein_hits.tsv labels a tabular search file under 03_results/.",
      "inputBinding": {
        "prefix": "--result-name",
        "position": 7
      },
      "taffish:cli": {
        "long": "--result-name",
        "origin": "local"
      },
      "taffish:nativeDefault": {
        "doc": "The native result filename is blast_hits.tsv."
      },
      "taffish:inputRole": "output-path"
    },
    {
      "id": "outfmt",
      "type": "string?",
      "label": "BLAST result format",
      "doc": "Purpose: Choose the output representation and, in tabular mode, the result columns.\nValue: Give a single BLAST+ format string. With format 6, add space-separated column names in the desired order. Keep the whole value together.\nIf omitted: The Flow passes 6 for BLAST tabular output.\nConditions: The Flow passes the string to its BLAST+ dependency. Available format codes and column names depend on that tool. A filename extension does not select the format. The release excludes literal double-quote characters from this value.\nExample: 6 qseqid sseqid pident length writes query ID, subject ID, percent identity and alignment length as ordered columns.",
      "inputBinding": {
        "prefix": "--outfmt",
        "position": 8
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
        "position": 9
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
      "id": "force",
      "type": "boolean?",
      "label": "Replace a previous run’s standard outputs",
      "doc": "Purpose: Allow a run to reuse an existing dedicated output directory.\nValue: This is a switch with no argument.\nIf omitted: When the output path already exists, the Flow stops. A new path does not require this switch.\nConditions: On reuse, the Flow removes 00_inputs/, 01_logs/, 02_intermediate/, 03_results/, 04_reports/ and run.manifest.json before recreating its outputs. Any files added inside those subdirectories are removed too. Use only a directory whose standard outputs may be discarded.\nExample: Enable --force in replace-disposable-run only when the standard files in example-repeat-out may be replaced.",
      "inputBinding": {
        "prefix": "--force",
        "position": 10
      },
      "taffish:cli": {
        "long": "--force",
        "origin": "local"
      }
    },
    {
      "id": "makeblastdb_extra",
      "type": "string?",
      "label": "Legacy database builder arguments",
      "doc": "Purpose: Add compatibility arguments to the database builder before any values in the @makeblastdb-step: block.\nValue: Give one argument string using syntax understood by the pinned makeblastdb. The native launcher receives the complete string with the equals form.\nIf omitted: Pass no additional builder arguments.\nConditions: This is native command argument text. Internal options and quoting are handled in downstream compilation. Use distinct option names that do not override the Flow settings. Generic form execution for arbitrary text has not been verified. The release excludes literal double-quote characters from this value.\nExample: -parse_seqids requests parsing of FASTA record identifiers when building the example database.",
      "inputBinding": {
        "prefix": "--makeblastdb-extra=",
        "position": 11,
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
      "label": "Legacy search arguments",
      "doc": "Purpose: Add compatibility arguments to the search before any values in the @blast-step: block.\nValue: Give one native argument string. When it starts with a dash, join the option name and value with an equals sign.\nIf omitted: Pass no additional search arguments.\nConditions: The value is interpreted as native argument text for the chosen search program. Review the selected program’s own option syntax. The few compiled examples do not establish arbitrary quoting behavior. The release excludes literal double-quote characters from this value.\nExample: -task blastn-short selects a short-query task in the custom tabular example.",
      "inputBinding": {
        "prefix": "--blast-extra=",
        "position": 12,
        "separate": false
      },
      "taffish:cli": {
        "long": "--blast-extra",
        "origin": "local"
      }
    }
  ],
  "outputs": [
    {
      "id": "run_directory",
      "type": "Directory",
      "label": "Run output directory",
      "doc": "The completed standard run tree named by --outdir.",
      "outputBinding": {
        "glob": "$(inputs.outdir)"
      }
    }
  ],
  "taffish:streams": {
    "stdout": {
      "role": "diagnostic",
      "doc": "Two completion messages identify the result file and report directory. Tool output goes to the step logs."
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
      "Native @makeblastdb-step: ... @: builder block (manual).",
      "Native @blast-step: ... @: search block (manual)."
    ],
    "missingOutputs": [
      "Individual result, database, report and log files are documented within the collected run directory."
    ],
    "basis": "All twelve named analysis options are described. A required --outdir supplies the Directory collection glob. The native launcher controls are available manually. Both expert blocks need a variable number of native words and a separate closing token. The draft5 bindings used here have no paired-marker encoder."
  },
  "taffish:verification": [
    {
      "kind": "documentation",
      "result": "pass",
      "scope": [
        "Compared public launcher, analysis options, molecule-type mapping, native defaults and outputs with the fixed release.",
        "Checked the two new native step blocks, legacy-before-block order and provenance against the release source."
      ],
      "evidence": "https://github.com/taffish/blast-flow/blob/d947d850f05f0127f75be0b7f4693a4462e97a64/docs/help.md",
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
          "https://github.com/taffish/blast-flow/blob/d947d850f05f0127f75be0b7f4693a4462e97a64/src/main.taf#L89-L97"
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
          "https://github.com/taffish/blast-flow/blob/d947d850f05f0127f75be0b7f4693a4462e97a64/src/main.taf#L61-L87"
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
          "https://github.com/taffish/blast-flow/blob/d947d850f05f0127f75be0b7f4693a4462e97a64/src/main.taf#L61-L87"
        ],
        "when": {
          "op": "eq",
          "ref": {
            "input": "dbtype"
          },
          "value": "prot"
        }
      },
      {
        "key": "dedicated-outdir",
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
        "doc": "Choose a dedicated output directory.",
        "severity": "error",
        "evidence": [
          "https://github.com/taffish/blast-flow/blob/d947d850f05f0127f75be0b7f4693a4462e97a64/src/main.taf#L108-L112"
        ]
      },
      {
        "key": "nonempty-db-name",
        "assert": {
          "op": "ne",
          "ref": {
            "input": "db_name"
          },
          "value": ""
        },
        "doc": "Choose a nonempty database basename.",
        "severity": "error",
        "evidence": [
          "https://github.com/taffish/blast-flow/blob/d947d850f05f0127f75be0b7f4693a4462e97a64/src/main.taf#L114-L118"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "db_name"
          }
        }
      },
      {
        "key": "nonempty-result-name",
        "assert": {
          "op": "ne",
          "ref": {
            "input": "result_name"
          },
          "value": ""
        },
        "doc": "Choose a nonempty result basename.",
        "severity": "error",
        "evidence": [
          "https://github.com/taffish/blast-flow/blob/d947d850f05f0127f75be0b7f4693a4462e97a64/src/main.taf#L120-L124"
        ],
        "when": {
          "op": "defined",
          "ref": {
            "input": "result_name"
          }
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
            "input": "outdir"
          },
          {
            "input": "db_name"
          },
          {
            "input": "result_name"
          },
          {
            "input": "outfmt"
          },
          {
            "input": "threads"
          },
          {
            "input": "force"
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
            "input": "outdir"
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
              "https://github.com/taffish/blast-flow/blob/d947d850f05f0127f75be0b7f4693a4462e97a64/src/main.taf#L2-L8"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Prepare one local nucleotide query FASTA and one local nucleotide subject FASTA at the example paths. Use a new run directory. The Flow creates its standard output tree.",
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
                  "input": "outdir"
                },
                "value": "blastn-out"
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
                  "input": "outdir"
                },
                "value": "short-out"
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
                  "input": "db_name"
                },
                "value": "nucleotide_library"
              },
              {
                "ref": {
                  "input": "result_name"
                },
                "value": "nucleotide_hits.tsv"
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
          },
          {
            "key": "replace-disposable-run",
            "doc": "Use only a dedicated example-repeat-out whose standard outputs may be discarded. This explicitly enables replacement; omit the switch for normal new runs.",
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
                  "input": "outdir"
                },
                "value": "example-repeat-out"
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
          "run-tree",
          "hits",
          "database",
          "summary",
          "provenance",
          "logs",
          "replaced",
          "completion",
          "errors"
        ],
        "evidence": [
          "https://github.com/taffish/blast-flow/blob/d947d850f05f0127f75be0b7f4693a4462e97a64/docs/help.md#L18-L48",
          "https://github.com/taffish/blast-flow/blob/d947d850f05f0127f75be0b7f4693a4462e97a64/README.md",
          "https://github.com/taffish/blast-flow/blob/d947d850f05f0127f75be0b7f4693a4462e97a64/src/main.taf#L61-L87"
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
            "input": "outdir"
          },
          {
            "input": "db_name"
          },
          {
            "input": "result_name"
          },
          {
            "input": "outfmt"
          },
          {
            "input": "threads"
          },
          {
            "input": "force"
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
            "input": "outdir"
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
              "https://github.com/taffish/blast-flow/blob/d947d850f05f0127f75be0b7f4693a4462e97a64/src/main.taf#L2-L8"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Prepare one local protein query FASTA and one local protein subject FASTA at the example paths. Use a new run directory. The Flow creates its standard output tree.",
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
                  "input": "outdir"
                },
                "value": "blastp-out"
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
            "doc": "Use the two protein FASTA files, explicitly select protein subjects and use a new run directory with the example result and database basenames.",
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
                  "input": "outdir"
                },
                "value": "protein-out"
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
                  "input": "db_name"
                },
                "value": "protein_library"
              },
              {
                "ref": {
                  "input": "result_name"
                },
                "value": "protein_hits.tsv"
              }
            ]
          }
        ],
        "results": [
          "run-tree",
          "hits",
          "database",
          "summary",
          "provenance",
          "logs",
          "replaced",
          "completion",
          "errors"
        ],
        "evidence": [
          "https://github.com/taffish/blast-flow/blob/d947d850f05f0127f75be0b7f4693a4462e97a64/docs/help.md#L18-L48",
          "https://github.com/taffish/blast-flow/blob/d947d850f05f0127f75be0b7f4693a4462e97a64/README.md",
          "https://github.com/taffish/blast-flow/blob/d947d850f05f0127f75be0b7f4693a4462e97a64/src/main.taf#L61-L87"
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
            "input": "outdir"
          },
          {
            "input": "db_name"
          },
          {
            "input": "result_name"
          },
          {
            "input": "outfmt"
          },
          {
            "input": "threads"
          },
          {
            "input": "force"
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
            "input": "outdir"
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
              "https://github.com/taffish/blast-flow/blob/d947d850f05f0127f75be0b7f4693a4462e97a64/src/main.taf#L2-L8"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Prepare one local nucleotide query FASTA and one local protein subject FASTA at the example paths. Use a new run directory. The Flow creates its standard output tree.",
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
                  "input": "outdir"
                },
                "value": "blastx-out"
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
          "run-tree",
          "hits",
          "database",
          "summary",
          "provenance",
          "logs",
          "replaced",
          "completion",
          "errors"
        ],
        "evidence": [
          "https://github.com/taffish/blast-flow/blob/d947d850f05f0127f75be0b7f4693a4462e97a64/docs/help.md#L18-L48",
          "https://github.com/taffish/blast-flow/blob/d947d850f05f0127f75be0b7f4693a4462e97a64/README.md",
          "https://github.com/taffish/blast-flow/blob/d947d850f05f0127f75be0b7f4693a4462e97a64/src/main.taf#L61-L87"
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
            "input": "outdir"
          },
          {
            "input": "db_name"
          },
          {
            "input": "result_name"
          },
          {
            "input": "outfmt"
          },
          {
            "input": "threads"
          },
          {
            "input": "force"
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
            "input": "outdir"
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
              "https://github.com/taffish/blast-flow/blob/d947d850f05f0127f75be0b7f4693a4462e97a64/src/main.taf#L2-L8"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Prepare one local protein query FASTA and one local nucleotide subject FASTA at the example paths. Use a new run directory. The Flow creates its standard output tree.",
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
                  "input": "outdir"
                },
                "value": "tblastn-out"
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
          "run-tree",
          "hits",
          "database",
          "summary",
          "provenance",
          "logs",
          "replaced",
          "completion",
          "errors"
        ],
        "evidence": [
          "https://github.com/taffish/blast-flow/blob/d947d850f05f0127f75be0b7f4693a4462e97a64/docs/help.md#L18-L48",
          "https://github.com/taffish/blast-flow/blob/d947d850f05f0127f75be0b7f4693a4462e97a64/README.md",
          "https://github.com/taffish/blast-flow/blob/d947d850f05f0127f75be0b7f4693a4462e97a64/src/main.taf#L61-L87"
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
            "input": "outdir"
          },
          {
            "input": "db_name"
          },
          {
            "input": "result_name"
          },
          {
            "input": "outfmt"
          },
          {
            "input": "threads"
          },
          {
            "input": "force"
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
            "input": "outdir"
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
              "https://github.com/taffish/blast-flow/blob/d947d850f05f0127f75be0b7f4693a4462e97a64/src/main.taf#L2-L8"
            ]
          }
        ],
        "suggestions": [],
        "examples": [
          {
            "key": "minimal",
            "doc": "Prepare one local nucleotide query FASTA and one local nucleotide subject FASTA at the example paths. Use a new run directory. The Flow creates its standard output tree.",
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
                  "input": "outdir"
                },
                "value": "tblastx-out"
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
          "run-tree",
          "hits",
          "database",
          "summary",
          "provenance",
          "logs",
          "replaced",
          "completion",
          "errors"
        ],
        "evidence": [
          "https://github.com/taffish/blast-flow/blob/d947d850f05f0127f75be0b7f4693a4462e97a64/docs/help.md#L18-L48",
          "https://github.com/taffish/blast-flow/blob/d947d850f05f0127f75be0b7f4693a4462e97a64/README.md",
          "https://github.com/taffish/blast-flow/blob/d947d850f05f0127f75be0b7f4693a4462e97a64/src/main.taf#L61-L87"
        ]
      }
    ],
    "results": [
      {
        "key": "run-tree",
        "label": "Open the run directory",
        "doc": "The directory named by --outdir groups all standard outputs. 00_inputs/input_files.tsv lists the two input paths. A failed run can leave a partial tree.",
        "kind": "directory",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/blast-flow/blob/d947d850f05f0127f75be0b7f4693a4462e97a64/src/main.taf#L126-L161"
        ],
        "output": "run_directory"
      },
      {
        "key": "hits",
        "label": "Read the search result",
        "doc": "Read 03_results/<result-name> under --outdir. The default is 03_results/blast_hits.tsv. Format 6 is tabular; other formats can have a different structure. A successful search can produce a file with no matching rows.",
        "kind": "file",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/blast-flow/blob/d947d850f05f0127f75be0b7f4693a4462e97a64/src/main.taf#L221-L235"
        ]
      },
      {
        "key": "database",
        "label": "Find the retained database files",
        "doc": "02_intermediate/blastdb/<db-name> is the prefix used for a family of database files. Its native basename is blastdb. The number and suffixes depend on molecule type, data and builder options.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/blast-flow/blob/d947d850f05f0127f75be0b7f4693a4462e97a64/src/main.taf#L140-L157"
        ]
      },
      {
        "key": "summary",
        "label": "Read the flow summary",
        "doc": "04_reports/flow_summary.tsv records program, database type, relative result path and hit_rows. The Flow counts physical lines in the result file. For custom formats this value is not necessarily the number of alignments or of distinct matching subjects.",
        "kind": "file",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/blast-flow/blob/d947d850f05f0127f75be0b7f4693a4462e97a64/src/main.taf#L230-L245"
        ]
      },
      {
        "key": "provenance",
        "label": "Trace the run",
        "doc": "Read 04_reports/commands.sh for the two analysis commands, versions.tsv for the Flow, wrapper and observed BLAST+ version, and methods.txt for the run description. The root run.manifest.json records inputs, parameters, dependencies and output locations. The manifest stores makeblastdb_step_args and blast_step_args separately from the two compatibility strings.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/blast-flow/blob/d947d850f05f0127f75be0b7f4693a4462e97a64/src/main.taf#L247-L288"
        ]
      },
      {
        "key": "logs",
        "label": "Inspect stage logs",
        "doc": "01_logs/flow.log records progress. The files 01_logs/steps/00_versions.log, 01_makeblastdb.log and 02_blast.log under the same steps directory hold output and diagnostics from the version check, database build and search.",
        "kind": "file",
        "quantity": "one-or-more",
        "evidence": [
          "https://github.com/taffish/blast-flow/blob/d947d850f05f0127f75be0b7f4693a4462e97a64/docs/help.md#L50-L62"
        ]
      },
      {
        "key": "replaced",
        "label": "Account for replaced outputs",
        "doc": "With --force and an existing run directory, the standard subdirectories 00_inputs through 04_reports and run.manifest.json are removed. The Flow rebuilds its database. Other top-level entries are outside that cleanup list.",
        "kind": "side-effect",
        "quantity": "unknown",
        "evidence": [
          "https://github.com/taffish/blast-flow/blob/d947d850f05f0127f75be0b7f4693a4462e97a64/src/main.taf#L126-L138"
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
        "key": "completion",
        "label": "Locate the finished results",
        "doc": "On success stdout prints two lines identifying the search result path and the 04_reports directory.",
        "kind": "stdout",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/blast-flow/blob/d947d850f05f0127f75be0b7f4693a4462e97a64/src/main.taf#L290-L292"
        ]
      },
      {
        "key": "errors",
        "label": "Find diagnostics",
        "doc": "Input and parameter errors appear on stderr. Failed dependency steps report which log to read in 01_logs/steps/.",
        "kind": "stderr",
        "quantity": "one",
        "evidence": [
          "https://github.com/taffish/blast-flow/blob/d947d850f05f0127f75be0b7f4693a4462e97a64/src/main.taf#L187-L227"
        ]
      }
    ],
    "coverage": {
      "rules": "partial",
      "scenarios": "partial",
      "results": "partial",
      "bindings": "partial",
      "basis": "All five search programs have distinct basic use cases. Structured rules cover database-type compatibility, positive threads, the four excluded literal output directory values and nonempty basenames. The examples cover all twelve named options. Embedded slashes in basenames, literal double quotes in the ten checked values, filesystem state, FASTA contents and handling of arbitrary extra arguments require separate checks. Native step blocks are human-readable only."
    }
  }
}
